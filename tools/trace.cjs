// Fix the host random stream used for floating soft switch values.
let seed = 1986
Math.random = () => {
  seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0
  return seed / 4294967296
}
const fs = require('node:fs')
const { worker, board, m, s, step, key } = require('./emulator.cjs')
const drives = worker('devices/drivestate')
const player = process.argv[3]
if (
  !drives.doSetEmuDriveNewData({
    index: 3,
    drive: 2,
    hardDrive: false,
    filename: player,
    diskData: new Uint8Array(fs.readFileSync(player)),
    isWriteProtected: false,
    motorRunning: false,
    diskHasChanges: false,
  })
)
  throw Error('player disk')
const diskData = new Uint8Array(fs.readFileSync(process.argv[2]))
if (
  !worker('devices/drivestate').doSetEmuDriveNewData({
    index: 2,
    hardDrive: false,
    drive: 1,
    filename: 'U1.DSK',
    status: '',
    motorRunning: false,
    diskHasChanges: false,
    isWriteProtected: false,
    diskData,
    lastAppleWriteTime: 0,
    cloudData: null,
    writableFileHandle: null,
    lastLocalFileWriteTime: 0,
  })
)
  throw Error('mount failed')
board.doBoot()
console.log(JSON.stringify(board.getSlotConfig()))
const mounted = Buffer.from(drives.getDriveDataByIndex(2))
const hex = (x) => x.toString(16)
const word = (p) => m[p] + 256 * m[p + 1]
const dump = (p, n) => Buffer.from(m.slice(p, p + n)).toString('hex')
const { SWITCHES, getSwitchState } = worker('softswitches')
const { onMouseVBL } = worker('devices/mouse')
// Observe stores to the Apple II bank switches and the loader's patched operands.
// Keep the CPU mapping intact. The driver only writes state for explicit probe events.
const memory = worker('memory')
const store = memory.memSet
// Physical IIe storage. Record each byte at most once per phase. Bank 2
// occupies physical $C000, bank 1 $D000, with common $E000-$FFFF.
const collectWrites = !!process.env.U1_WRITES
const writes = new Map()
let touched
function beginPhase(label) {
  if (!writes.has(label)) writes.set(label, new Uint8Array(131072))
  touched = writes.get(label)
}
beginPhase('boot')
function recordWrite(addr) {
  let aux = SWITCHES.AUXRAMWRITE.isSet
  if (addr < 0x200 || addr >= 0xd000) aux = SWITCHES.ALTZP.isSet
  else if (addr >= 0xc000) return
  else if (
    SWITCHES.STORE80.isSet &&
    ((addr >= 0x400 && addr < 0x800) ||
      (SWITCHES.HIRES.isSet && addr >= 0x2000 && addr < 0x4000))
  )
    aux = SWITCHES.PAGE2.isSet
  if (addr >= 0xd000) {
    if (!SWITCHES.BSR_WRITE.isSet) return
    if (addr < 0xe000 && SWITCHES.BSRBANK2.isSet) addr -= 0x1000
  }
  touched[addr + (aux ? 65536 : 0)] = 1
}
function ranges(bitmap) {
  const result = []
  for (let start = 0; start < bitmap.length; start++) {
    if (!bitmap[start]) continue
    let end = start + 1
    while (bitmap[end]) end++
    result.push([start, end])
    start = end - 1
  }
  return result
}
const patches = new Set([
  0x111, 0x112, 0xb94b, 0xb94c, 0xba0d, 0xba0e, 0x89dd, 0x89de, 0xa5e,
])
memory.memSet = (addr, value) => {
  if (
    s.PC < 0xc000 &&
    ((addr >= 0xc000 && addr <= 0xc00f) || patches.has(addr))
  ) {
    console.log(
      s.cycleCount,
      'STORE',
      hex(s.PC),
      hex(addr),
      hex(value),
      getSwitchState(),
    )
  }
  if (collectWrites) recordWrite(addr)
  store(addr, value)
}
// Track the executing overlay independently of later opens for maps and saves.
const display = new Set()
const readers = new Set([
  0x15b0, 0x804f, 0x8058, 0x8062, 0x8068, 0x80b1, 0x80b6, 0x80b8, 0x8115,
  0x8119, 0x8144, 0x8207, 0x820d, 0x83bf, 0x8837,
])
let overlay = ''
const visited = new Set()
const log = []
let phase = 'boot'
let next = 0
const snapshot = (name) =>
  fs.writeFileSync('' + name + '.ram', m.slice(0, 65536))
for (const event of process.argv.slice(4)) {
  const [duration, ch] = event.split(':')
  if (ch?.startsWith('@')) {
    s.Accum = Number(ch.slice(1))
    if (s.Accum === 12) m[0x7eed] = 13
    if (s.Accum === 16) m[0x7eed] = 0
    s.PC = 0x88fd
    visited.clear()
  } else if (ch === 'shuttle') {
    m[0x7e7c] = 6
    m[0x7ee9] = m[0x7eeb] = 255
  } else if (ch?.startsWith('xy')) {
    m[0] = parseInt(ch.slice(2, 4), 16)
    m[1] = parseInt(ch.slice(4), 16)
  } else if (ch?.startsWith('!')) {
    s.PC = parseInt(ch.slice(1), 16)
    visited.clear()
  } else if (ch) key(parseInt(ch, 16))
  next += Number(duration) * 1e6
  while (s.cycleCount < next) {
    const pc = s.PC
    if (pc === 0xbf00) {
      const ret = word(0x101 + s.StackPtr)
      const cmd = m[ret + 1],
        p = word(ret + 2),
        f = word(p + 1)
      const name = [0xc0, 0xc1, 0xc4, 0xc6, 0xc8].includes(cmd)
        ? String.fromCharCode(...m.slice(f + 1, f + 1 + m[f]))
        : ''
      console.log(
        s.cycleCount,
        'MLI',
        hex(ret - 2),
        hex(cmd),
        hex(p),
        dump(p, 10),
        name,
      )
      if (cmd === 0xc8) {
        phase = name
        beginPhase('open:' + name)
      }
      if (cmd === 0xcb) beginPhase('write:' + phase)
    }
    if (
      pc === 0x8956 &&
      /^(GEN|OUT|TWN|CAS|DNG|SPA|TM)$/.test(phase.split('/').pop())
    ) {
      overlay = phase.split('/').pop()
      beginPhase('play:' + overlay)
    }
    if (
      overlay &&
      pc >= 0x7000 &&
      pc < 0xb700 &&
      (m[pc] === 0x20 || m[pc] === 0x4c)
    ) {
      const target = word(pc + 1)
      if (readers.has(target)) {
        const indexed =
          [0x80b1, 0x80b6, 0x80b8].includes(target) && m[pc] === 0x20
        display.add(
          JSON.stringify({
            module: pc < 0x8956 ? 'MI.U1' : overlay,
            pc,
            target,
            mode: SWITCHES.TEXT.isSet
              ? 'TEXT'
              : SWITCHES.MIXED.isSet
                ? 'mixed'
                : SWITCHES.HIRES.isSet
                  ? 'HGR'
                  : 'lores',
            window: Array.from(m.slice(0x20, 0x24)),
            pointer: indexed ? word(pc + 3) : undefined,
            index: indexed ? (target === 0x80b6 ? 0 : s.XReg) : undefined,
          }),
        )
      }
    }
    if (pc < 0xc000) {
      const id = pc + 65536 * m[pc] + 16777216 * m[pc + 1]
      if (!visited.has(id)) {
        visited.add(id)
        log.push([s.cycleCount, phase, hex(pc), dump(pc, 3), getSwitchState()])
      }
    }
    if (step() <= 0) throw Error('CPU stopped at ' + hex(pc))
    const visible = s.cycleCount % 17030 >= 4550
    if (!visible && SWITCHES.VBLINV.isSet) onMouseVBL()
    SWITCHES.VBLINV.isSet = visible
  }
  console.log(next, hex(s.PC), phase, dump(0, 2), dump(0x7e73, 2))
  snapshot(next)
  fs.writeFileSync(next + '.page', SWITCHES.PAGE2.isSet ? '2' : '1')
}
if (collectWrites) {
  const report = {}
  for (const [label, data] of writes)
    report[label] = {
      main: ranges(data.subarray(0, 65536)),
      aux: ranges(data.subarray(65536)),
    }
  fs.writeFileSync('writes.json', JSON.stringify(report))
}
fs.writeFileSync('display.json', '[' + Array.from(display).join(',') + ']')
fs.writeFileSync('trace.json', JSON.stringify(log))
if (!mounted.equals(drives.getDriveDataByIndex(2)))
  throw Error('game disk modified')
const saved = drives.getDriveDataByIndex(3)
saved.fill(0, 8, 12) // omit optional WOZ CRC after writes
fs.writeFileSync('saved.woz', saved)
process.exit()
