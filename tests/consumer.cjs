// Isolated instruction tests. Seed registers and RAM, then run actual guest readers.
const fs = require('node:fs')
const { board, m, s, step } = require('../tools/emulator.cjs')
board.doBoot()
const output = {}
function load(name, address, skip = 0) {
  m.set(fs.readFileSync(process.argv[2] + '/' + name).subarray(skip), address)
}
function run(pc, stop, a = 0, x = 0, y = 0) {
  Object.assign(s, {
    PC: pc,
    StackPtr: 255,
    Accum: a,
    XReg: x,
    YReg: y,
    PStatus: 0x24,
  })
  for (let i = 0; i < 2000000; i++) {
    step()
    if (s.PC === stop) return
  }
  throw Error(
    'Failed to reach ' + stop.toString(16) + ' from ' + pc.toString(16),
  )
}
function word(p, v) {
  m[p] = v
  m[p + 1] = v >> 8
}
if (process.argv[3] === 'korean') {
  require('./korean.cjs')({
    run,
    load,
    m,
    s,
    worker: require('../tools/emulator.cjs').worker,
    folder: process.argv[2],
  })
  process.exit()
}
load('MAKE.INDATA', 0x1e00)
run(0x1f17, 0x1f3c)
output.title = m[0x2000 + 7 * 1024 + 7 * 128 + 80 + 39]
run(0x1f3c, 0x1f3f)
output.logo = m[0x9600]
load('U1.INTRO', 0x800)
run(0xdcf, 0xe20)
output.intro_frames = m[0x2000 + 5 * 128 + 9]
// Read the first sprite byte through the patched load.
word(0xa0d, 0x7a09)
run(0xa0c, 0xa0f)
output.intro_parts = s.Accum

load('STUPH', 0x800)
// Measure from the pulse train entry through the first speaker edge.
const start = s.cycleCount
run(0x1b32, 0x1b3d)
output.pulse_cycles = s.cycleCount - start
load('MI.U1', 0x7000)
run(0x1a58, 0x1a5b)
output.font = s.Accum
m[0x81] = 0
run(0x1ce8, 0x1ced)
output.terrain = s.Accum
word(0x88d1, 0x7002)
run(0x88c8, 0x88d3)
output.skull = s.Accum

// Print indexed string zero via a JSR with its inline table pointer.
for (const [name, addr] of Object.entries({
  vocabulary: 0x73af,
  creatures: 0x76d6,
  places: 0x7917,
  signs: 0x9ade,
  court: 0x9e3f,
  shops: 0xa50f,
  dungeon_words: 0xa538,
})) {
  const overlay = {
    signs: 'OUT',
    court: 'CAS',
    shops: 'TWN',
    dungeon_words: 'DNG',
  }[name]
  if (overlay) load(overlay, 0x8956)
  m.set([0x20, 0xb8, 0x80], 0x300)
  word(0x303, addr)
  run(0x300, 0x8068)
  output[name] = s.Accum
}
load('DNG', 0x8956)
m[0xa4f7] = 1
run(0xa449, 0xa484)
output.vectors = m[0xa4f2]
load('SPA', 0x8956)
m[0x9d9a] = 0
m[0x9d9b] = 255
run(0x9de1, 0x9e1d)
output.space = m[0xb112]
load('TM', 0x8956)
word(0xc1, 0xa480)
m[0xb0] = m[0xb1] = 0
m[0xb4] = 2
m[0xb5] = 16
run(0xa174, 0xa206)
output.time = m[0x2000]
load('NIF', 0x4000)
run(0x906f, 0x9079)
output.ending = m[0x6000]
load('GEN', 0x8956)
load('GEN', 0xa900, 0x9440 - 0x8956)
load('OUT', 0x8956)
m[0x7e6f] = 0
run(0x94c1, 0x9503)
output.world = m[0x6000]
load('TCMAPS', 0x4000)
load('MAPCHARS', 0xb000)
load('TWN', 0x8956)
run(0x89ba, 0x89de)
output.locations = m[0xb400]
run(0xa1e7, 0xa1f2)
output.town_tiles = m[0x800]
console.log(JSON.stringify(output))
process.exit()
