// Uproszczony port klasy `iithesis.cls` (II UWr) — wersja wyłącznie polska

#let _in-appendix = state("iithesis-appendix", false)

#let _to-plain-text(it) = {
  if type(it) == str {
    it
  } else if type(it) == array {
    it.map(_to-plain-text).join(", ")
  } else if type(it) == content {
    if it.has("text") { it.text } else if it.has("children") {
      it.children.map(_to-plain-text).join()
    } else if it.has("body") { _to-plain-text(it.body) } else if it == [ ] {
      " "
    } else if it == linebreak() { ", " } else { "" }
  } else {
    ""
  }
}

#let _format-polish-date(d) = {
  let months = (
    "stycznia",
    "lutego",
    "marca",
    "kwietnia",
    "maja",
    "czerwca",
    "lipca",
    "sierpnia",
    "września",
    "października",
    "listopada",
    "grudnia",
  )
  [#d.day() #months.at(d.month() - 1) #d.year()]
}

#let cleardoublepage() = {
  pagebreak(weak: true)
  context {
    if calc.even(here().page()) {
      [#metadata("empty") <iithesis-empty-page>]
      pagebreak()
    }
  }
}

#let _format-chapter-num(loc, n) = {
  let ch = counter(heading).at(loc).first()
  let is-app = _in-appendix.at(loc)
  if ch > 0 {
    let prefix = if is-app { numbering("A", ch) } else { str(ch) }
    prefix + "." + str(n)
  } else {
    str(n)
  }
}

// Tryb dodatków — użycie: `#show: appendix`
#let appendix(body) = {
  _in-appendix.update(true)
  counter(heading).update(0)
  set heading(
    numbering: (..nums) => {
      let arr = nums.pos()
      let first = numbering("A", arr.first())
      if arr.len() == 1 {
        first
      } else {
        first + "." + arr.slice(1).map(str).join(".") + "."
      }
    },
  )
  body
}

#let iithesis(
  title: [Brak tytułu],
  author: [Imię Nazwisko],
  advisor: [dr Jan Kowalski],
  abstract: none, // podaj treść streszczenia lub zostaw `none`, by pominąć stronę
  level: "inz", // "lic" | "inz" | "mgr"
  many-advisors: auto, // auto | true | false
  date: auto, // auto (dzisiejsza data) lub własny tekst
  body,
) = {
  let level-name = (
    lic: "licencjacka",
    inz: "inżynierska",
    mgr: "magisterska",
  ).at(level, default: "inżynierska")

  let authors = if type(author) == array { author } else { (author,) }
  let advisors = if type(advisor) == array { advisor } else { (advisor,) }
  let use-many-advisors = if many-advisors == auto {
    advisors.len() > 1
  } else {
    many-advisors
  }

  // Metadane PDF
  set document(
    title: _to-plain-text(title),
    author: authors.map(_to-plain-text),
  )

  // Typografia (11pt, New Computer Modern, język polski)
  set text(
    font: "New Computer Modern",
    size: 11pt,
    lang: "pl",
    region: "PL",
  )

  set par(
    justify: true,
    leading: 0.78em,
    spacing: 1.45em,
    first-line-indent: (amount: 2em, all: true),
  )

  // Geometria strony: A4, druk dwustronny, 3cm + 1cm na oprawę
  set page(
    paper: "a4",
    binding: left,
    margin: (
      inside: 4cm,
      outside: 3cm,
      top: 3cm,
      bottom: 3cm,
    ),
    header-ascent: 24pt,
    footer-descent: 24pt,
    header: context {
      let page-num = here().page()
      let is-empty = query(<iithesis-empty-page>).any(
        m => m.location().page() == page-num,
      )
      if is-empty { return none }

      let is-chapter-start = query(heading.where(level: 1)).any(
        h => h.location().page() == page-num,
      )
      if is-chapter-start { return none }

      let chapters = query(heading.where(level: 1).before(here()))
      if chapters.len() == 0 { return none }
      let ch = chapters.last()
      let ch-loc = ch.location()

      set text(size: 10pt)
      if calc.even(page-num) {
        let ch-mark = if ch.numbering != none {
          let is-app = _in-appendix.at(ch-loc)
          let word = if is-app { "Dodatek" } else { "Rozdział" }
          let num = numbering(ch.numbering, ..counter(heading).at(ch-loc))
          let dot = if is-app { "." } else { "" }
          upper([#word #num#dot #ch.body])
        } else {
          upper(ch.body)
        }
        grid(
          columns: (auto, 1fr),
          align: (left, right),
          counter(page).display(), emph(ch-mark),
        )
      } else {
        let secs-in-ch = query(
          selector(heading.where(level: 2)).after(ch-loc),
        ).filter(s => s.location().page() <= page-num)
        let on-this-page = secs-in-ch.filter(s => (
          s.location().page() == page-num
        ))
        let sec = if on-this-page.len() > 0 {
          on-this-page.first()
        } else if secs-in-ch.len() > 0 {
          secs-in-ch.last()
        } else {
          none
        }

        let sec-mark = if sec != none {
          if sec.numbering != none {
            let num = numbering(
              sec.numbering,
              ..counter(heading).at(sec.location()),
            )
            upper([#num #sec.body])
          } else {
            upper(sec.body)
          }
        } else {
          none
        }

        grid(
          columns: (1fr, auto),
          align: (left, right),
          if sec-mark != none { emph(sec-mark) }, counter(page).display(),
        )
      }
    },
    footer: context {
      let page-num = here().page()
      let is-empty = query(<iithesis-empty-page>).any(
        m => m.location().page() == page-num,
      )
      if is-empty { return none }

      let is-chapter-start = query(heading.where(level: 1)).any(
        h => h.location().page() == page-num,
      )
      if is-chapter-start {
        align(center, counter(page).display())
      }
    },
  )

  // Numeracja nagłówków z kropką (polski standard)
  set heading(numbering: "1.1.")

  show heading.where(level: 2): it => {
    v(20pt, weak: true)
    block(sticky: true, {
      set par(first-line-indent: 0pt, justify: false)
      text(size: 14.4pt, weight: "bold", it)
    })
    v(10pt, weak: true)
  }

  show heading.where(level: 3): it => {
    v(16pt, weak: true)
    block(sticky: true, {
      set par(first-line-indent: 0pt, justify: false)
      text(size: 12pt, weight: "bold", it)
    })
    v(8pt, weak: true)
  }

  show heading.where(level: 4): it => {
    v(12pt, weak: true)
    block(sticky: true, {
      set par(first-line-indent: 0pt, justify: false)
      text(size: 11pt, weight: "bold", it)
    })
    v(6pt, weak: true)
  }

  show heading.where(level: 1): it => {
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    counter(figure.where(kind: raw)).update(0)
    counter(math.equation).update(0)

    pad(top: 50pt, bottom: 36pt, {
      block(breakable: false, sticky: true, {
        set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
        if it.numbering != none {
          let label-word = context {
            if _in-appendix.get() { "Dodatek" } else { "Rozdział" }
          }
          text(size: 20pt, weight: "bold")[
            #label-word #counter(heading).display(it.numbering)
          ]
          v(18pt, weak: true)
        }
        text(size: 24pt, weight: "bold", it.body)
      })
    })
  }

  show heading.where(level: 1): it => {
    cleardoublepage()
    it
  }

  show figure.caption: it => context {
    let loc = it.location()
    let num = _format-chapter-num(loc, it.counter.at(loc).first())
    [#it.supplement #num#it.separator#it.body]
  }

  set math.equation(numbering: n => context {
    let ch = counter(heading).get().first()
    let is-app = _in-appendix.get()
    if ch > 0 {
      let prefix = if is-app { numbering("A", ch) } else { str(ch) }
      "(" + prefix + "." + str(n) + ")"
    } else {
      "(" + str(n) + ")"
    }
  })

  show ref: it => {
    let el = it.element
    if el != none and el.func() == figure {
      let loc = el.location()
      let num = _format-chapter-num(loc, el.counter.at(loc).first())
      let supp = if it.supplement == auto { el.supplement } else {
        it.supplement
      }
      link(loc, if supp != none [#supp #num] else [#num])
    } else if (
      el != none and el.func() == math.equation and el.numbering != none
    ) {
      let loc = el.location()
      let num = _format-chapter-num(loc, counter(math.equation).at(loc).first())
      let supp = if it.supplement == auto { el.supplement } else {
        it.supplement
      }
      link(loc, if supp != none [#supp (#num)] else [(#num)])
    } else {
      it
    }
  }

  set outline(indent: auto)

  show outline.entry.where(level: 1): it => {
    if it.element.func() == heading {
      v(0.55em, weak: true)
      strong(it)
    } else {
      it
    }
  }

  show outline.entry: it => {
    if it.element.func() == figure and it.element.caption != none {
      let loc = it.element.location()
      let num = _format-chapter-num(loc, it.element.counter.at(loc).first())
      link(
        loc,
        it.indented(
          [#it.element.supplement #num],
          [#it.element.caption.body #box(width: 1fr, it.fill) #it.page()],
        ),
      )
    } else {
      it
    }
  }

  show bibliography: set heading(outlined: true)

  // =========================================================================
  // STRONA TYTUŁOWA
  // =========================================================================
  {
    [#metadata("empty") <iithesis-empty-page>]
    set par(first-line-indent: 0pt, justify: false)
    set align(center)

    v(60pt)
    text(size: 17.28pt, weight: "bold", title)

    v(2.6em)
    text(size: 12pt, {
      if authors.len() == 1 {
        authors.first()
      } else {
        grid(
          columns: authors.len(),
          column-gutter: 2em,
          align: center + top,
          ..authors,
        )
      }
    })

    v(1fr)
    text(size: 12pt)[Praca #level-name]
    v(0.85em)
    text(size: 12pt, {
      let advisor-label = if use-many-advisors { "Promotorzy:" } else {
        "Promotor:"
      }
      grid(
        columns: (auto, auto),
        column-gutter: 0.6em,
        row-gutter: 0.85em,
        align: (right + top, left + top),
        strong(advisor-label), advisors.first(),
        ..advisors.slice(1).map(a => ([], a)).flatten(),
      )
    })

    v(4fr)
    [
      Uniwersytet Wrocławski \
      Wydział Matematyki i Informatyki \
      Instytut Informatyki
    ]

    v(1.5em)
    let rendered-date = if date == auto {
      _format-polish-date(datetime.today())
    } else {
      date
    }
    text(size: 12pt, rendered-date)
    v(1fr)
  }

  // =========================================================================
  // STRESZCZENIE (tylko PL, opcjonalne)
  // =========================================================================
  if abstract != none {
    cleardoublepage()
    [#metadata("empty") <iithesis-empty-page>]
    v(1fr)
    block(width: 100%, {
      align(center, text(size: 11pt, weight: "bold")[Streszczenie])
      v(0.8em)
      set par(justify: true, first-line-indent: (amount: 2em, all: true))
      abstract
    })
    v(1fr)
  }

  // =========================================================================
  // SPIS TREŚCI
  // =========================================================================
  {
    set par(first-line-indent: 0pt)
    outline()
  }

  // =========================================================================
  // TREŚĆ PRACY
  // =========================================================================
  body
}
