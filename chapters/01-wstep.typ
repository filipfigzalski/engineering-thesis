= Wstęp <wstep>

== Kontekst i motywacja

W przedsiębiorstwach branży motoryzacyjnej -- w szczególności w obszarze
wytwarzania silników oraz ich komponentów, takich jak bloki i głowice -- czas
między wytworzeniem detalu a wykryciem wady ma ogromne znaczenie. Przyczyna
powstania wady często świadczy o nieprawidłowości w samym procesie, która będzie
powielać się również w kolejnych wyrobach. Szybkość wykrycia i reakcji na taki
problem bezpośrednio przekłada się na ograniczenie strat czasu oraz materiałów.

Dodatkowym wyzwaniem jest specyfika samego procesu technologicznego. Znaczna
część wad powstałych na etapie odlewania nie jest możliwa do wykrycia na odlewni
i ujawnia się dopiero podczas późniejszej obróbki. W analizowanym środowisku
produkcyjnym obróbka odbywa się na innej hali, a w istotnej części przypadków w
innym zakładzie oddalonym o około dwie godziny drogi. Fizyczne rozdzielenie obu
etapów sprawia, że osoby odpowiedzialne za proces odlewniczy nie mogą od razu
obejrzeć wadliwego detalu, co naturalnie wydłuża przepływ informacji zwrotnej z
kontroli jakości na obróbce do odlewni.

Tradycyjne podejście do dokumentowania niezgodności dodatkowo pogłębia to
opóźnienie. Zapisywanie zgłoszeń na formularzach papierowych i okresowe
przepisywanie ich do arkuszy kalkulacyjnych wydłuża drogę od wykrycia wady do
jej analizy, a każde ręczne przepisanie informacji zwiększa ryzyko błędów.
Dodatkowo brak natychmiastowego dostępu do standaryzowanych kategorii, dokładnej
lokalizacji wady, dokumentacji fotograficznej oraz powiązanych danych
produkcyjnych silnie utrudnia diagnozę przyczyny źródłowej. W rezultacie rośnie
czas reakcji na powtarzające się problemy.

#pagebreak()

== Cel i zakres pracy

Celem pracy jest zaprojektowanie i implementacja aplikacji webowej, która
ogranicza opisane problemy. Umożliwia ona cyfrowe rejestrowanie oraz
analizowanie wad produkcyjnych, zastępując dotychczasowy papierowy obieg
zgłoszeń. Projekt obejmuje obsługę dwóch głównych modułów funkcjonalnych -- wad
materiałowych oraz wad napawania -- których szczegółową analizę przedstawiono w
rozdziale drugim.

Aplikacja została w przeważającej mierze zaprojektowana i zaimplementowana przez
autora, z okazjonalnym wsparciem współpracowników w wybranych zadaniach. Autor
samodzielnie zrealizował cały moduł wad napawania, warstwę kliencką modułu wad
materiałowych oraz testy automatyczne _end-to-end_ (E2E), a także zaprojektował
znaczną część architektury i warstwy serwerowej. System znajduje się obecnie na
etapie testów przed wdrożeniem produkcyjnym, a wszystkie zrzuty ekranu w dalszej
części pracy wykorzystują dane syntetyczne.

== Układ pracy

Praca składa się z siedmiu rozdziałów. Oprócz niniejszego wstępu obejmuje ona:

#[
  #show ref: it => {
    let el = it.element
    if el != none and el.func() == heading {
      strong(link(el.location(), [#counter(heading).at(el.location()).first().
        #el.body]))
    } else {
      it
    }
  }

  - @analiza -- dokładniejsze omówienie problemu, porównanie obecnego i
    docelowego procesu oraz specyfikację wymagań,
  - @architektura -- architekturę wysokopoziomową systemu oraz uzasadnienie
    doboru technologii,
  - @projekt -- projekt modelów danych, interfejsu API, systemu uprawnień oraz
    przepływów użytkownika,
  - @implementacja -- omówienie wybranych mechanizmów aplikacji,
  - @testowanie -- strategię testowania kodu,
  - @podsumowanie -- podsumowanie realizacji celów, obecne ograniczenie i
    kierunki dalszego rozwoju.
]

