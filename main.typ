#import "template.typ": appendix, iithesis

#show: iithesis.with(
  title: [Aplikacja do digitalizacji wad produkcyjnych],

  author: [Filip Figzał],
  advisor: [dr Filip Zagórski],

  level: "inz",

  abstract: [
    Celem pracy jest zaprojektowanie i implementacja aplikacji wspomagającej
    proces digitalizacji wad identyfikowanych w trakcie kontroli jakości w
    przedsiębiorstwach produkcyjnych. Opracowana aplikacja umożliwia zastąpienie
    tradycyjnych metod dokumentowania niezgodności, usprawniając proces
    rejestrowania, klasyfikowania i analizowania wad produkcyjnych.
  ],
)

// ROZDZIAŁY
#include "chapters/01-wstep.typ"
// #include "chapters/02-analiza.typ"
// #include "chapters/03-architektura.typ"
// #include "chapters/04-projekt.typ"
// #include "chapters/05-implementacja.typ"
// #include "chapters/06-testowanie.typ"
// #include "chapters/07-podsumowanie.typ"

// BIBLIOGRAFIA I SPISY
#bibliography("refs.bib", style: "ieee")

#outline(title: [Spis rysunków], target: figure.where(kind: image))
#outline(title: [Spis tabel], target: figure.where(kind: table))
