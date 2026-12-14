// Test linked readers against the host's approved cells, independently of
// the stream decoder. Both HGR pages and the complete ASCII font are checked.
module.exports = ({ run, load, m, s, worker, folder }) => {
  const assert = require('node:assert/strict')
  const fs = require('node:fs')
  const read = (name) => fs.readFileSync(folder + '/../' + name)
  const font = read('glyphs.bin')
  const { getSwitchState } = worker('softswitches')
  load('MI.U1', 0x7000)
  load('STUPH', 0x800)
  const ascii = m.slice(0x800, 0xc00)
  run(0x89bd, 0x88fd)
  const bank = getSwitchState()
  const cases = JSON.parse(read('consumers.json'))
  const find = (id) => cases.find((test) => test.id === id)
  const female = find('MI.U1.inline.8603')
  const male = find('MI.U1.inline.8609')
  cases.push({
    ...female,
    sex: 1,
    resume: male.resume,
    cells: [...female.cells, ...male.cells.slice(1)],
    end: male.end,
  })
  const price = find('TWN.inline.926f')
  cases.push({
    ...price,
    pc: 0x926c,
    a: 55,
    cells: price.cells.map(([x, y, c]) => [x, y, c === 48 ? 55 : c]),
  })
  const first = cases.find((test) => test.pc === 0x300 && !test.x)
  for (const entry of [0xb1, 0xb6]) {
    const call = [...first.call]
    call[1] = entry
    cases.push({ ...first, call, x: entry === 0xb6 ? 33 : 0 })
  }
  const seen = new Set()
  let current = ''
  for (const test of cases) {
    if (current !== test.m && test.m !== 'MI.U1') {
      load(test.m, 0x8956)
      current = test.m
    }
    m.fill(0x55, 0x2000, 0x6000)
    const expected = m.slice(0x2000, 0x6000)
    m.set([0, 40, 0, 24, 0, 0], 0x20)
    m.set([0, 0, 0x60], 0x7e)
    m[0x7eb7] = test.sex || 0
    m[0x7e37] = 0
    if (test.call) m.set(test.call, test.pc)
    try {
      const indexed = test.pc === 0x300
      run(test.pc, test.resume, test.a || 0, indexed ? test.x : 73)
      assert.equal(s.XReg, indexed ? 0 : 73)
      assert.equal(s.PStatus & 12, 4)
      if (!indexed) assert.equal(s.Accum, 0)
      assert.equal(s.StackPtr, 255)
      assert.equal(getSwitchState(), bank)
      assert.equal(m[0x24], test.end[0])
      assert.equal(m[0x25], test.end[1])
      for (const [x, y, c] of test.cells) {
        if (c >= 128) seen.add(c - 128)
        const index = c < 26 && x & 1 ? c + 1 : c
        for (let j = 0; j < 8; j++) {
          const value =
            c >= 128 ? font[(c - 128) * 8 + j] : ascii[index + j * 128]
          const p = (y & 7) * 128 + (y >> 3) * 40 + 1024 * j + x
          expected[p] = expected[p + 8192] = value
        }
      }
      const bad = expected.findIndex((b, i) => m[0x2000 + i] !== b)
      if (bad >= 0)
        throw Error(
          'HGR ' +
            (bad + 8192).toString(16) +
            ' expected ' +
            expected[bad] +
            ' got ' +
            m[bad + 8192],
        )
      assert.deepEqual(m.slice(0x800, 0xc00), ascii)
    } catch (e) {
      throw Error(test.id + ' ' + e.message)
    }
  }
  assert.equal(seen.size, font.length / 8)
  for (const [moduleName, pc] of [
    ['TWN', 0xa1e7],
    ['CAS', 0x9b6e],
  ]) {
    load(moduleName, 0x8956)
    load('MAPCHARS', 0xb000)
    const tiles = m.slice(0xb000, 0xb400)
    m.set([0x20, pc & 255, pc >> 8], 0x300)
    run(0x300, 0x303)
    assert.deepEqual(m.slice(0x800, 0xc00), tiles)
    run(0x300, 0x303)
    assert.deepEqual(m.slice(0x800, 0xc00), ascii)
    assert.deepEqual(m.slice(0xb000, 0xb400), tiles)
  }
  // Draw at the last column and just past it with an inverse mask.
  const before = m.slice(0x2000, 0x6000)
  m.set([0, 40, 0, 24, 39, 0], 0x20)
  m.set([127, 0, 0x60], 0x7e)
  m.set([32, 25, 129, 2, 128, 129], 0x300)
  run(0x300, 0x306)
  assert.equal(m[0x24], 41)
  for (let j = 0; j < 8; j++) {
    const pos = 39 + 1024 * j
    before[pos] = before[pos + 8192] = font[j] ^ 127
  }
  assert.deepEqual(m.slice(0x2000, 0x6000), before)
  assert.deepEqual(m.slice(0x800, 0xc00), ascii)
  assert.equal(getSwitchState(), bank)
  console.log(JSON.stringify({ cases: cases.length, glyphs: seen.size, bank }))
}
