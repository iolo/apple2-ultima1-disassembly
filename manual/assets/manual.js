const toc = document.querySelector('nav')
const menu = document.querySelector('#menu')
const links = [...toc.querySelectorAll('a')]
const sections = [...document.querySelectorAll('section')]
const language = document.querySelector('#switch')
const alternate = language.getAttribute('href')
function showMenu(open) {
  toc.classList.toggle('open', open)
  menu.setAttribute('aria-expanded', open)
}
menu.onclick = () => showMenu(!toc.classList.contains('open'))
document.addEventListener('click', e => {
  if (!menu.contains(e.target)) showMenu(false)
})
document.addEventListener('keydown', e => {
  if (e.key === 'Escape') showMenu(false)
})
let current
function track() {
  const index = Math.max(0, sections.findLastIndex(s => s.getBoundingClientRect().top <= 130))
  if (current !== index) {
    links[current]?.removeAttribute('aria-current')
    links[index].setAttribute('aria-current','location')
    current = index
  }
  language.href = alternate + (scrollY < 80 ? '' : links[index].hash)
}
addEventListener('scroll', track, {passive:true})
addEventListener('resize', track)
track()

const dialog = document.querySelector('dialog')
const input = dialog.querySelector('input')
const results = dialog.querySelector('#results')
const entries = [...document.querySelectorAll('section h2, section h3, section > p, dl div, article, .gallery a')]
  .filter(el => !el.matches('article h3'))
entries.forEach((el,i) => el.id = 'entry-' + i)
function search() {
  const term = input.value.trim().toLowerCase()
  results.replaceChildren()
  const hits = term ? entries.filter(el => el.innerText.toLowerCase().includes(term)) : sections
  for (const item of hits) {
    const link = document.createElement('a')
    const section = item.closest('section')
    link.href = '#' + (item.matches('h2') ? section.id : item.id)
    link.textContent = section.querySelector('h2').textContent
    if (term && !item.matches('h2')) {
      const detail = document.createElement('small')
      const s = item.innerText.replace(/\s+/g,' ')
      const start = Math.max(0, s.toLowerCase().indexOf(term)-40)
      detail.textContent = (start ? '…' : '') + s.slice(start,start+140) + (s.length>start+140?'…':'')
      link.append(detail)
    }
    link.onclick = () => dialog.close()
    results.append(link)
  }
  if (!hits.length) {
    const p = document.createElement('p')
    p.textContent = document.documentElement.lang === 'ko' ? '검색 결과가 없습니다.' : 'No matches found.'
    results.append(p)
  }
  dialog.scrollTop = 0
}
document.querySelector('#find').onclick = () => {
  search()
  dialog.showModal()
  input.focus()
  input.select()
}
input.oninput = search
dialog.onclick = e => {
  if (e.target === dialog) dialog.close()
}
input.addEventListener('keydown', event => {
  if (event.key === 'Enter' && !event.isComposing) {
    event.preventDefault()
    results.querySelector('a')?.click()
  }
})

// Only a hovering pointer previews the scan. Taps and keyboard activation
// toggle the same persistent state without relying on simulated hover.
for (const frame of document.querySelectorAll('.compare')) {
  frame.addEventListener('pointerenter', event => {
    if (event.pointerType === 'mouse') frame.classList.add('preview')
  })
  frame.addEventListener('pointerleave', () => frame.classList.remove('preview'))
  frame.addEventListener('click', () => {
    frame.classList.remove('preview')
    frame.setAttribute('aria-pressed', frame.getAttribute('aria-pressed') !== 'true')
  })
}
