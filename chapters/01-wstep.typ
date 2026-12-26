= Wstęp

== Kontekst i motywacja

W przedsiębiorstwach automotive -- w szczególności w obszarze wytwarzania
silników oraz ich komponentów, takich jak bloki i głowice -- czas między
wytworzeniem detalu a wykryciem wady ma ogromne znaczenie. Przyczyna powstania
wady często świadczy o nieprawidłowości w samym procesie, która będzie powielać
się również w kolejnych wyrobach. Szybkość wykrycia i reakcji na taki problem
bezpośrednio przekłada się na ograniczenie strat czasu oraz materiałów.

Dodatkowym wyzwaniem jest specyfika samego procesu technologicznego. Znaczna
część wad powstałych na etapie odlewania nie jest możliwa do wykrycia na odlewni
i ujawnia się dopiero podczas późniejszej obróbki. W analizowanym środowisku
produkcyjnym obróbka odbywa się na innej hali, a w istotnej części przypadków w
innym zakładzie oddalonym o około dwie godziny drogi. Fizyczne rozdzielenie obu
etapów sprawia, że osoby odpowiedzialne za proces odlewniczy nie mogą od ręki
obejrzeć wadliwego detalu, co naturalnie wydłuża przepływ informacji zwrotnej z
kontroli jakości na obróbce do odlewni.

Tradycyjne podejście do dokumentowania niezgodności dodatkowo pogłębia to
opóźnienie. Zapisywanie zgłoszeń na formularzach papierowych i okresowe
przepisywanie ich do arkuszy kalkulacyjnych wydłuża drogę od wykrycia wady do
jej analizy, a każde ręczne przepisanie informacji zwiększa ryzyko błędów.
Dodatkowo, brak natychmiastowego dostępu do standaryzowanych kategorii,
dokładnej lokalizacji wady, dokumentacji fotograficznej oraz powiązanych danych
produkcyjnych oraz jakościowych -- takich jak numer odlewu, forma czy maszyna
odlewnicza -- silnie utrudnia diagnozę przyczyny źródłowej. W rezultacie rośnie
czas reakcji na powtarzające się problemy.

== Cel i zakres pracy

Celem pracy jest zaprojektowanie i implementacja aplikacji webowej
umożliwiającej cyfrowe rejestrowanie, zarządzanie oraz analizowanie wad
produkcyjnych w obszarze produkcji silników. Opracowany system zastępuje
papierowy obieg zgłoszeń, poprawia spójność gromadzonych danych i skraca czas
dostępu do informacji dla inżynierów jakości oraz osób odpowiedzialnych za
analizę problemów procesowych.

Realizacja celu głównego opiera się na kilku założeniach funkcjonalnych:
- skróceniu czasu rejestracji niezgodności poprzez wyeliminowanie papierowych
  kart i ręcznego przepisywania danych,
- automatycznym uzupełnianiu metadanych detalu z zewnętrznych baz
  identyfikowalności (_traceability_) na podstawie numeru obróbczego
  odczytywanego za pomocą ręcznego skanera kodów, z zachowaniem możliwości
  samodzielnego wprowadzenia danych w razie ich braku,
- poprawie jakości i spójności zapisów dzięki walidowanym formularzom oraz
  centralnie zarządzanym słownikom,
- przyspieszeniu analizy poprzez wielokryterialne filtrowanie zgłoszeń (m.in.
  według typu wady, miejsca wystąpienia, daty, części, linii lub procesu) oraz
  wizualizację statystyk,
- wsparciu działań ciągłego doskonalenia (jap. _kaizen_) przez dostarczanie
  ujednoliconych danych ułatwiających wychwytywanie trendów i planowanie działań
  korygujących.

Aplikacja składa się z dwóch głównych modułów dziedzinowych oraz części
administracyjnej:
- *Moduł wad materiałowych* -- obejmuje rejestrację niezgodności wraz ze
  wskazaniem dokładnej lokalizacji na schemacie powierzchni detalu i dołączeniem
  dokumentacji fotograficznej, obsługę procesu weryfikacji i komentowania
  zgłoszeń, konfigurację typów części, powierzchni i słowników wad, mapy cieplne
  gęstości wad na powierzchniach detali oraz panel analityczny z podsumowaniem
  produkcji, wskaźnikiem wadliwości i wykresami Pareto.
- *Moduł wad napawania* -- umożliwia rejestrację defektów na interaktywnym
  schemacie gniazd i sektorów głowicy z automatycznym podpowiadaniem metadanych
  z bazy _traceability_, późniejszą edycję zgłoszeń, konfigurację przypisania
  operacji technologicznych.
- *Moduł administracyjny* -- odpowiada za zarządzanie kontami użytkowników,
  rolami i szczegółowymi uprawnieniami dostępu na współdzielonych stanowiskach.

Poza zakresem pracy pozostają modyfikacja danych w zewnętrznych systemach
_traceability_ (integracja działa wyłącznie w trybie odczytu), automatyczne
wykrywanie wad metodami wizji komputerowej oraz obsługa trybu pracy bez dostępu
do sieci (_offline_).

Omawiana aplikacja powstała w środowisku przemysłowym w ramach prac zespołu
projektowego. Wkład własny autora obejmuje w całości zaprojektowanie i
implementację modułu wad napawania (zarówno po stronie serwera, jak i klienta),
implementację całej warstwy klienckiej modułu wad materiałowych, opracowanie
zestawu testów automatycznych _end-to-end_ (E2E) oraz udział we wszystkich
kluczowych decyzjach architektonicznych i projektowych po stronie serwera. W
momencie powstawania pracy system znajduje się w fazie testów poprzedzających
wdrożenie produkcyjne. Ze względu na ochronę tajemnicy przedsiębiorstwa
wszystkie zrzuty ekranu, zestawienia oraz przykłady prezentowane w dalszych
rozdziałach zostały wygenerowane na podstawie danych syntetycznych.

== Układ pracy

Praca została podzielona na siedem rozdziałów:
- W rozdziale drugim omówiono kontekst kontroli jakości w produkcji, porównano
  dotychczasowy i docelowy obieg dokumentacji, zestawiono system z istniejącymi
  klasami rozwiązań oraz zdefiniowano wymagania funkcjonalne i pozafunkcjonalne.
- Rozdział trzeci przedstawia architekturę wysokopoziomową systemu, podział
  odpowiedzialności pomiędzy warstwą serwerową i kliencką oraz uzasadnienie
  doboru wykorzystanych technologii.
- W rozdziale czwartym zawarto projekt modelu danych, interfejsu
  programistycznego, modelu uprawnień oraz kluczowych widoków interfejsu
  użytkownika.
- Rozdział piąty opisuje implementację wybranych, najistotniejszych mechanizmów
  aplikacji, ze szczególnym uwzględnieniem obszarów zrealizowanych samodzielnie
  przez autora.
- Rozdział szósty poświęcono zapewnieniu jakości oprogramowania -- w tym
  architekturze testów automatycznych i testów _end-to-end_, narzędziom analizy
  statycznej oraz aspektom wdrożeniowym.
- Rozdział siódmy podsumowuje stopień realizacji założonych celów, wskazuje
  obecne ograniczenia systemu oraz kierunki jego dalszego rozwoju.
