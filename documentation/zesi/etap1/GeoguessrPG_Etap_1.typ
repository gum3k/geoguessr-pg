// Raport ZESI, zespół B4. Kompilacja: typst compile GeoguessrPG_Etap_1.typ
#let wersja = "1.1"
#let data = "21.12.2026"
#let dostep = "20.12.2026" // dostęp do źródeł internetowych

#set document(title: "Konteneryzacja aplikacji GeoGuessr-PG, Etap 1", author: "Zespół B4")
#set page(
  paper: "a4",
  margin: (x: 2.2cm, top: 1.9cm, bottom: 1.9cm),
  footer: context {
    set text(size: 9pt, fill: luma(90))
    [ZESI 2026, zespół B4, wersja #wersja #h(1fr) #counter(page).display("1 / 1", both: true)]
  },
)
#set text(font: "New Computer Modern", size: 10.3pt, lang: "pl")
#set par(justify: true, leading: 0.62em)
#set heading(numbering: "1.1.")
#set list(indent: 0.4em, spacing: 0.65em)
#show heading.where(level: 1): set block(above: 1.5em, below: 0.8em)
#show heading.where(level: 2): set block(above: 1.3em, below: 0.7em)
#show link: set text(fill: rgb("#1a4f8b"))
#show figure: set block(above: 1.2em, below: 1.2em)
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: table): set block(breakable: false)
#show table: set par(justify: false)
#show raw: set text(size: 9.5pt)

// Wykłady: W(część, slajd)
#let W(c, s) = [\[W#c, s. #s\]]

// Źródła internetowe: klucz, opis, adres. Numer wynika z kolejności.
#let zrodla = (
  ("cra", [Create React App, _Adding Custom Environment Variables_], "https://create-react-app.dev/docs/adding-custom-environment-variables/"),
  ("proxy", [Socket.IO, _Behind a reverse proxy_], "https://socket.io/docs/v4/reverse-proxy/"),
  ("pgssl", [node-postgres, _SSL_], "https://node-postgres.com/features/ssl"),
  ("pgimg", [Docker Hub, _postgres, Official Image_], "https://hub.docker.com/_/postgres"),
  ("dump", [PostgreSQL, _pg\_dump_], "https://www.postgresql.org/docs/current/app-pgdump.html"),
  ("best", [Docker Docs, _Building best practices_], "https://docs.docker.com/build/building/best-practices/"),
  ("npmci", [npm Docs, _npm-ci_], "https://docs.npmjs.com/cli/v10/commands/npm-ci/"),
  ("supaprod", [Supabase Docs, _Production Checklist_], "https://supabase.com/docs/guides/deployment/going-into-prod"),
  ("supaconn", [Supabase Docs, _Connect to your database_], "https://supabase.com/docs/guides/database/connecting-to-postgres"),
  ("gmaps", [Google Maps Platform, _Security guidance_], "https://developers.google.com/maps/api-security-best-practices"),
  ("multi", [Docker Docs, _Multi-stage builds_], "https://docs.docker.com/build/building/multi-stage/"),
  ("merge", [Docker Docs, _Merge Compose files_], "https://docs.docker.com/compose/how-tos/multiple-compose-files/merge/"),
  ("conf", [The Twelve-Factor App, _III. Config_], "https://12factor.net/config"),
  ("secrets", [Docker Docs, _Manage secrets securely in Docker Compose_], "https://docs.docker.com/compose/how-tos/use-secrets/"),
  ("start", [Docker Docs, _Control startup and shutdown order in Compose_], "https://docs.docker.com/compose/how-tos/startup-order/"),
  ("ghcr", [GitHub Docs, _Working with the Container registry_], "https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry"),
  ("env", [GitHub Docs, _Deployments and environments_], "https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments"),
  ("rel", [The Twelve-Factor App, _V. Build, release, run_], "https://12factor.net/build-release-run"),
  ("gitleaks", [Gitleaks, repozytorium projektu], "https://github.com/gitleaks/gitleaks"),
  ("trivy", [Trivy, dokumentacja], "https://trivy.dev/docs/latest/guide/"),
  ("dora", [DORA, _Software delivery performance metrics_], "https://dora.dev/guides/dora-metrics/"),
)
#let nr(k) = {
  let i = zrodla.position(z => z.at(0) == k)
  assert(i != none, message: "brak źródła: " + k)
  i + 1
}
#let Z(..k) = [\[#k.pos().map(x => link(label("z-" + x), str(nr(x)))).join(", ")\]]

#let tabela(..a) = {
  set text(size: 9.3pt)
  set par(justify: false, leading: 0.52em)
  show table.cell: set block(breakable: false)
  table(
    stroke: 0.5pt + luma(160), inset: 5pt, align: left + top,
    fill: (_, y) => if y == 0 { luma(232) },
    ..a,
  )
}

// Elementy schematów (współrzędne w cm)
#let pole(x, y, w, h, t, kolor: white, kreska: "solid") = place(top + left, dx: x * 1cm, dy: y * 1cm,
  rect(width: w * 1cm, height: h * 1cm, fill: kolor, radius: 3pt, inset: 3pt,
    stroke: (paint: luma(70), thickness: 0.7pt, dash: kreska),
    align(center + horizon, { set par(justify: false, leading: 0.45em); text(size: 8.3pt, t) })))
#let ramka(x, y, w, h, t) = {
  place(top + left, dx: x * 1cm, dy: y * 1cm,
    rect(width: w * 1cm, height: h * 1cm, radius: 4pt, stroke: (paint: luma(120), thickness: 0.7pt, dash: "dashed")))
  place(top + left, dx: (x + 0.15) * 1cm, dy: (y + 0.12) * 1cm, text(size: 8.3pt, weight: "bold", t))
}
#let linia(x1, y1, x2, y2, oba: false) = {
  let kat = calc.atan2(x2 - x1, y2 - y1)
  let grot(x, y, k) = place(top + left, dx: x * 1cm, dy: y * 1cm,
    polygon(fill: luma(50), ..((0, 0), (-0.2, 0.08), (-0.2, -0.08)).map(p => (
      (p.at(0) * calc.cos(k) - p.at(1) * calc.sin(k)) * 1cm,
      (p.at(0) * calc.sin(k) + p.at(1) * calc.cos(k)) * 1cm))))
  place(top + left, line(start: (x1 * 1cm, y1 * 1cm), end: (x2 * 1cm, y2 * 1cm), stroke: 0.8pt + luma(50)))
  grot(x2, y2, kat)
  if oba { grot(x1, y1, kat + 180deg) }
}
#let opis(x, y, w, t, gdzie: center) = place(top + left, dx: x * 1cm, dy: y * 1cm,
  box(width: w * 1cm, align(gdzie, { set par(justify: false, leading: 0.4em); text(size: 7.8pt, t) })))
#let niebieski = rgb("#e3edf8")
#let zielony = rgb("#e4f2e4")
#let szary = luma(240)

// ------------------------------------------------------------------ tytuł
#align(center)[
  #text(size: 17pt, weight: "bold")[Konteneryzacja aplikacji GeoGuessr-PG \ i wdrażanie jej na środowiska DEV → PROD]
  #v(0.1em)
  #text(size: 12pt)[Raport projektu ZESI, Etap 1: opis systemu i cel zmiany]
]
#v(0.5em)
#table(
  columns: (2.9cm, 1.5fr, 2.6cm, 1fr),
  stroke: 0.5pt + luma(160), inset: 6pt,
  [*Przedmiot*], [Zarządzanie ewolucją systemów informacyjnych], [*Prowadzący*], [Andrzej Wardziński],
  [*Zespół*], [B4], [*Wersja*], [#wersja z #data],
  [*Skład zespołu*], table.cell(colspan: 3)[Adrian Szwaczyk (193233), Juliusz Radziszewski (193504), \ Sebastian Kwaśniak (188807)],
  [*Kategorie*], table.cell(colspan: 3)[3b: zmiana aplikacji na wdrażaną w kontenerach; 4c: zarządzanie różnicami konfiguracji kontenerów między środowiskami],
)

Raport obejmuje punkty 1, 2 i 6 z instrukcji projektu (tu sekcje 1–3). Punkty 3–5 (proces, realizacja, podsumowanie) powstaną w kolejnych etapach. Oznaczenie #W("n", "m") wskazuje część _n_ i slajd _m_ wykładu, a sama liczba w nawiasie to pozycja na liście źródeł.

// ------------------------------------------------------------------ 1
= Opis systemu

== Przeznaczenie i architektura

GeoGuessr-PG to przeglądarkowa gra, w której gracz ogląda miejsce w Google Street View i wskazuje je na mapie. Liczba punktów zależy od odległości od właściwego miejsca. Gra ma tryb jednoosobowy i wieloosobowy, konta użytkowników, profil oraz historię gier.

#figure(
  kind: image,
  box(width: 16cm, height: 5.5cm, {
    ramka(0, 0, 10.9, 5.5, [Komputer programisty (uruchamiany skryptem .bat)])
    pole(0.4, 1.3, 3.1, 1.5, [*Klient* \ React 19, Create React App, port 3000], kolor: niebieski)
    pole(6.7, 1.3, 3.8, 1.5, [*Serwer* \ Node.js, Express 4, Socket.IO 4, port 5000], kolor: niebieski)
    linia(3.5, 1.75, 6.7, 1.75, oba: true)
    linia(3.5, 2.4, 6.7, 2.4, oba: true)
    opis(3.5, 1.37, 3.2, [REST])
    opis(3.5, 2.02, 3.2, [Socket.IO])
    pole(6.0, 3.9, 2.3, 1.15, [Pliki map \ (CSV, obrazy)], kolor: szary)
    pole(8.5, 3.9, 2.15, 1.15, [Pamięć procesu: lobby, timery], kolor: szary)
    linia(7.4, 3.9, 7.4, 2.8)
    linia(9.5, 2.8, 9.5, 3.9, oba: true)
    pole(12.6, 1.3, 3.2, 1.5, [*PostgreSQL* \ Supabase, jedna wspólna baza], kolor: zielony)
    linia(10.5, 2.05, 12.6, 2.05, oba: true)
    opis(10.95, 1.65, 1.6, [SQL, TLS])
    pole(12.6, 3.9, 3.2, 1.15, [*Google Maps* \ mapy, Street View], kolor: zielony)
    linia(1.9, 2.8, 1.9, 5.25)
    place(top + left, line(start: (1.9cm, 5.25cm), end: (14.2cm, 5.25cm), stroke: 0.8pt + luma(50)))
    linia(14.2, 5.25, 14.2, 5.05)
    opis(2.1, 4.35, 3.3, [JavaScript API \ wywoływane z przeglądarki], gdzie: left)
  }),
  caption: [Stan obecny systemu],
) <stan>

Klient korzysta z serwera na dwa sposoby. Przez REST loguje się, pobiera lokacje i zapisuje strzały, a przez stałe połączenie Socket.IO odbiera zdarzenia gry wieloosobowej: skład lobby, start rundy, upływ czasu i wyniki. Serwer zapisuje konta, gry, rundy i strzały w pięciu tabelach PostgreSQL. Lokacje czyta z plików CSV przygotowanych wcześniej generatorem w Pythonie, który nie działa podczas gry i nie jest objęty zmianą.

== Środowisko techniczne i organizacja pracy

- *Uruchamianie.* Skrypty `.bat` instalują zależności i otwierają dwa okna: serwer pod `nodemon` i serwer deweloperski Create React App. Działają tylko w systemie Windows i wymagają Node.js w wersji co najmniej 20 (przez `react-router-dom` 7) oraz lokalnego pliku z kluczem Google. Konfiguracja z adresem bazy (`app/.env`) leży w repozytorium. Wersję PostgreSQL w Supabase ustalimy przed wykonaniem kopii, a bazy w kontenerach dostaną tę samą wersję główną.
- *Środowiska.* Istnieje tylko uruchomienie lokalne. Aplikacja nie ma środowiska produkcyjnego, a wszystkie lokalne kopie łączą się z tą samą bazą w Supabase. Błąd podczas pracy nad kodem może więc naruszyć wspólne dane.
- *Wydania.* Nie ma numerów wersji, pipeline'u ani zapisu, jaka wersja u kogo działa. Nie ma też działających testów automatycznych, więc poprawność sprawdza się ręcznie.
- *Zespół i zasady.* Kod powstał w projekcie grupowym między październikiem 2024 a majem 2025 (174 commity) i leży w publicznym repozytorium na GitHubie #link("https://github.com/geoguessr-pg/geoguessr-pg")[`geoguessr-pg/geoguessr-pg`]. Zmiany trafiają do gałęzi `main` przez pull requesty, a zadania są na tablicy Trello: GGPG i GGZESI dotyczą aplikacji, ZESI raportów. Dotąd autorzy scalali zmiany sami, bez recenzji. Od teraz każdą zmianę sprawdza inna osoba niż autor. Zmianę wprowadza trzyosobowy zespół B4, bez osobnego administratora.

== Cechy systemu istotne dla zmiany <cechy>

Samo dopisanie plików `Dockerfile` nie wystarczy. @konsekwencje pokazuje cechy ustalone podczas analizy kodu, które wpływają na zmianę.

#figure(
  tabela(
    columns: (3.2cm, 1fr, 1fr),
    table.header([*Cecha*], [*Stan obecny*], [*Konsekwencja dla zmiany*]),
    [Stan gry w pamięci serwera], [Lobby, timery i sesje istnieją tylko w pamięci procesu.], [Wymiana kontenera kończy trwające gry. Może działać jedna instancja serwera, bo druga nie widziałaby lobby z pierwszej.],
    [Stałe połączenia], [Tryb wieloosobowy działa przez Socket.IO.], [Serwer pośredniczący (reverse proxy) musi przepuszczać zmianę protokołu na WebSocket #Z("proxy").],
    [Adresy wpisane w kod], [`localhost` występuje w 12 miejscach w 8 plikach klienta. Port i dozwolony adres (CORS) są wpisane w serwerze.], [Bez zmiany kodu obraz działałby tylko na komputerze lokalnym. Create React App wstawia zmienne środowiskowe podczas budowania #Z("cra"), więc adres nie może być zmienną klienta: potrzebne są ścieżki względne.],
    [Baza danych], [Schematu nie ma w repozytorium. Serwer ma jedno połączenie z bazą, bez ponawiania. Zawsze używa TLS, ale nie weryfikuje certyfikatu (`rejectUnauthorized: false`).], [Pusty kontener PostgreSQL nie wystarczy. Trzeba pobrać schemat z obecnej bazy, dodać ponawianie połączenia, wyłączyć TLS w DEV i włączyć weryfikację certyfikatu na PROD #Z("pgssl", "dump").],
    [Pliki map], [Gra potrzebuje ok. 8 MB plików CSV i miniatur. Obok leży ok. 150 MB plików roboczych generatora, w tym śledzone w git `points.csv` i `locations.html` (ok. 143 MB).], [Pliki robocze trzeba pominąć w `.dockerignore` (`**/points.csv`, `**/locations.html`), zostawiając `locations.csv` #Z("best").],
    [Zależności npm], [Pliki `package-lock.json` są pomijane przez git. `@testing-library/react` 13 wymaga Reacta 18, a projekt używa 19.], [Ten sam commit może dać różne obrazy. Pliki trzeba dodać do repozytorium i instalować przez `npm ci` #Z("npmci"), w kliencie z opcją `legacy-peer-deps`, bo inaczej instalacja kończy się błędem ERESOLVE.],
    [Dane poufne], [Aplikacja potrzebuje adresu bazy z hasłem, klucza podpisującego tokeny i klucza Google. Adres bazy z hasłem jest w repozytorium, a `JWT_SECRET` nie jest ustawiony, więc działa domyślna wartość z kodu.], [Nie mogą trafić do obrazu ani repozytorium #W(5, 22). Ujawnione hasło do bazy wymieniamy od razu, a przed wdrożeniem na PROD usuwamy domyślny `JWT_SECRET`. Każde środowisko dostaje własne. Klucz Google i tak trafia do przeglądarki, więc chronią go ograniczenia #Z("gmaps").],
  ),
  caption: [Cechy systemu i ich wpływ na zmianę],
) <konsekwencje>

Na zmianę wpływają też usługi zewnętrzne. Supabase może wstrzymać projekt w darmowym planie po 7 dniach małej aktywności i nie udostępnia w nim kopii zapasowych do pobrania #Z("supaprod"). Bezpośrednie połączenie z bazą domyślnie używa IPv6, więc serwer z samym IPv4 musi korzystać z poolera #Z("supaconn"). Klucz Google Maps powinien być ograniczony do konkretnych adresów #Z("gmaps"), w tym adresu PROD.

// ------------------------------------------------------------------ 2
= Cel zmiany

== Na czym polega zmiana

*Zmieniamy sposób budowania, konfigurowania i wdrażania aplikacji.* Ręczne uruchamianie na komputerze programisty zastąpi powtarzalny proces: z jednego commita powstaje jeden zestaw obrazów, który trafia najpierw na DEV, a po sprawdzeniu i zatwierdzeniu na PROD. Zasady gry i wygląd aplikacji się nie zmieniają.

Zmiana jest potrzebna z trzech powodów:
- *powtarzalność*: każdy uruchamia tę samą wersję w takim samym środowisku #W(5, 42),
- *bezpieczeństwo danych*: praca nad kodem przestaje dotykać wspólnej bazy,
- *kontrola wydań*: wiadomo, co działa na PROD, i można wrócić do poprzedniej wersji.

To utrzymanie zapobiegawcze, czyli dostosowanie do standardów bez zmian funkcjonalności #W(1, 8). Zgodnie z podziałem z wykładu traktujemy ją jako zmianę normalną: o średnim ryzyku, wymagającą analizy i akceptacji #W(7, 15).

#figure(
  kind: image,
  box(width: 16cm, height: 7.1cm, move(dy: -0.55cm, box(width: 16cm, height: 7.65cm, {
    pole(0, 0.55, 2.2, 1.2, [*Commit* \ w `main`], kolor: szary)
    pole(3.1, 0.55, 3.6, 1.2, [*GitHub Actions* \ budowa, testy, skan], kolor: niebieski)
    pole(7.6, 0.55, 3.5, 1.2, [*Rejestr obrazów* \ klient i serwer, wersja _v_], kolor: niebieski)
    linia(2.2, 1.15, 3.1, 1.15)
    linia(6.7, 1.15, 7.6, 1.15)
    ramka(0, 2.75, 7.6, 3.7, [DEV])
    ramka(8.4, 2.75, 7.6, 3.7, [PROD])
    for (x, baza) in ((0, [*PostgreSQL* \ kontener]), (8.4, [*PostgreSQL* \ Supabase])) {
      pole(x + 0.3, 3.6, 1.95, 1.4, [*Klient* \ nginx, pliki, proxy], kolor: niebieski)
      pole(x + 2.85, 3.6, 1.95, 1.4, [*Serwer* \ Node.js, pliki map], kolor: niebieski)
      pole(x + 5.4, 3.6, 1.95, 1.4, baza, kolor: zielony)
      linia(x + 2.25, 4.3, x + 2.85, 4.3)
      linia(x + 4.8, 4.3, x + 5.4, 4.3)
      pole(x + 2.85, 5.35, 4.5, 0.8, if x == 0 [konfiguracja i sekrety DEV] else [konfiguracja i sekrety PROD], kolor: rgb("#fff6dc"), kreska: "dashed")
      linia(x + 1.27, 6.85, x + 1.27, 5.0)
    }
    pole(0.3, 6.85, 10.35, 0.75, [*Gracz* (przeglądarka)], kolor: szary)
    pole(12.3, 6.85, 3.4, 0.75, [*Google Maps*], kolor: zielony)
    linia(10.65, 7.22, 12.3, 7.22)
    linia(8.2, 1.75, 5.2, 2.75)
    linia(10.4, 1.75, 11.9, 2.75)
    opis(2.9, 2.05, 3.5, [automatycznie], gdzie: center)
    opis(11.5, 2.0, 4.5, [ta sama wersja _v_, po zatwierdzeniu], gdzie: left)
  }))),
  caption: [Stan docelowy: te same obrazy na obu środowiskach],
) <cel>

== Zmieniane elementy

#show figure.where(kind: table): set block(breakable: true)
@luki to analiza luk #W(6, 12): porównanie stanu obecnego z docelowym i wynikające z niego działania.

#figure(
  tabela(
    columns: (2cm, 1fr, 1.25fr, 1.35fr),
    table.header([*Warstwa*], [*Stan obecny*], [*Stan docelowy*], [*Działanie*]),
    [Aplikacja], [Adresy, port, CORS i TLS wpisane w kod], [Ustawienia podawane z zewnątrz, klient używa ścieżek względnych], [*Zmienić:* konfiguracja serwera, 12 adresów w kliencie. *Dodać:* adres kontrolny (_health check_), który sprawdza też bazę],
    [Dane], [Schemat tylko w Supabase, jedna baza dla wszystkich], [Schemat w repozytorium, osobna baza DEV z danymi testowymi, baza Supabase tylko dla PROD], [*Dodać:* skrypt tworzący schemat w kontenerze DEV #Z("pgimg"). *Utrzymać:* schemat i dane w Supabase],
    [Technologia], [Node.js instalowany ręcznie, skrypty `.bat`], [Dwa obrazy Docker i Docker Compose: część wspólna i osobny plik dla środowiska #Z("merge")], [*Dodać:* wieloetapowe `Dockerfile` #Z("multi"), pliki Compose, `.dockerignore`. *Usunąć:* skrypty `.bat`, dopiero po udanej zmianie],
    [Proces], [Brak wersji, testów i pipeline'u], [GitHub Actions: budowa, testy, skan, DEV, zatwierdzenie, PROD], [*Dodać:* podstawowe testy automatyczne serwera, pipeline, test kontrolny po wdrożeniu, wycofanie wersji, instrukcja dla zespołu],
  ),
  caption: [Analiza luk],
) <luki>

#show figure.where(kind: table): set block(breakable: false)
== Różnice między DEV i PROD

Na obu środowiskach działają te same obrazy #W(6, 19), rozpoznawane po skrócie (_digest_), który jednoznacznie wskazuje zawartość #Z("ghcr"). Konfiguracja jest oddzielona od kodu #Z("conf"). Zwykłe ustawienia podajemy jako zmienne środowiskowe, a dane poufne jako pliki montowane przez Docker Compose #Z("secrets"). DEV to wspólne środowisko na serwerze, na które wdraża pipeline. Do pracy nad kodem każdy uruchamia u siebie *środowisko lokalne*: ten sam zestaw kontenerów i konfigurację jak na DEV, ale pod adresem `localhost`. Nikt na nie nie wdraża, więc nie jest etapem procesu wydania. @srodowiska to pełna lista dozwolonych różnic.

#figure(
  tabela(
    columns: (4cm, 1fr, 1fr),
    table.header([*Element*], [*DEV*], [*PROD*]),
    [Baza danych], [PostgreSQL w kontenerze, dane testowe], [Supabase, dane użytkowników],
    [Połączenie z bazą], [sieć wewnętrzna Compose, bez TLS], [przez internet, z TLS i weryfikacją certyfikatu],
    [Adres aplikacji i CORS], [osobny adres na serwerze], [publiczny adres, HTTPS],
    [Dane poufne], [własne, tylko do testów], [własne, dostępne tylko przy wdrożeniu na PROD],
    [Uruchomienie wdrożenia], [automatycznie po scaleniu do `main`], [ręczne zatwierdzenie przez członka zespołu],
  ),
  caption: [Dozwolone różnice między środowiskami],
) <srodowiska>

Zatwierdzanie wdrożeń i osobne sekrety zapewniają środowiska GitHub (_environments_). W darmowym planie wymagane zatwierdzenie działa tylko w repozytoriach publicznych #Z("env"), a nasze jest publiczne. Ręczna decyzja o wydaniu na PROD to też częsta praktyka #W(4, 20).

== Zakres i założenia

*Poza zakresem* są: nowe funkcje i błędy rozgrywki, zmiana schematu bazy PROD, wiele instancji serwera, Kubernetes oraz wdrażanie bez przerwy. Nie tworzymy też środowiska STAGING. Mamy jedno środowisko produkcyjne i niewielki system, więc testy wydania wykonamy na DEV. Ceną jest to, że połączenie z Supabase sprawdzimy dopiero na PROD.

*Założenia:*
- Obecna baza Supabase staje się bazą PROD, a programiści przestają używać jej do pracy lokalnej. Nie sprawdziliśmy jeszcze, czy projekt działa i czy da się zrobić kopię. Jeśli nie, utworzymy nową bazę ze schematem odtworzonym z zapytań w kodzie.
- Przed każdym wdrożeniem na PROD wykonamy własną kopię bazy.
- Wycofanie polega na ponownym uruchomieniu poprzednich obrazów #Z("rel"). Schemat PROD się nie zmienia, więc nie wymaga ono cofania danych. Utracone dane odtwarzamy z kopii.
- Wdrożenie może przerwać trwające gry, dlatego na PROD wykonujemy je w zapowiedzianym oknie.
- Miejsce uruchomienia PROD (serwer z Dockerem) wybierzemy w Etapie 2. Na tym serwerze działa też DEV, więc bez niego nie zmierzymy K2–K8. Jeśli serwera nie będzie, uruchomimy DEV i PROD jako dwa osobne zestawy kontenerów na jednym komputerze i tam zmierzymy te kryteria. Pipeline nie wdroży wtedy obrazów sam, więc K3 spełnimy tylko częściowo.

== Kryteria sukcesu

#show figure.where(kind: table): set block(breakable: true)
Zmiana kończy się sukcesem, gdy spełnione są wszystkie *obowiązkowe* kryteria z @sukces[tabeli]. K5 i K9 są *opcjonalne* (ustalenie z konsultacji), więc ich brak nie przekreśla zmiany. Wartości progowe są celami przyjętymi przez zespół, a obecne czasy uruchomienia i wdrożenia zmierzymy przed zmianą. K5 nawiązuje do miary DORA: czasu odtworzenia po nieudanym wdrożeniu #Z("dora") #W(6, 21). K3 mierzy tylko czas do DEV, więc nie jest miarą DORA, która sięga produkcji.

#figure(
  tabela(
    columns: (0.9cm, 1fr, 1.15fr),
    table.header([*Nr*], [*Kryterium*], [*Sposób pomiaru*]),
    [K1], [Nowa osoba uruchamia środowisko lokalne w *≤ 10 minut*, mając Git, Docker, instrukcję, plik konfiguracji i klucz Google Maps.], [Pomiar czasu od klonowania repozytorium do ukończenia rundy gry jednoosobowej, na 2 komputerach.],
    [K2], [Na DEV i PROD działają *identyczne obrazy*, a różnice są tylko takie jak w @srodowiska[tabeli].], [Porównanie skrótów obrazów obu środowisk i przegląd plików konfiguracji.],
    [K3], [*3 kolejne* wdrożenia przechodzą od scalenia do działającego DEV na serwerze w *≤ 15 minut*, a na PROD trafiają bez ręcznych poleceń poza zatwierdzeniem.], [Czasy i logi z GitHub Actions.],
    [K4], [Aplikacja działa jak przed zmianą: *100%* scenariuszy regresji, które przechodziły wcześniej.], [Sześć scenariuszy: rejestracja, logowanie, gra jednoosobowa, gra dwóch graczy z upływem czasu, profil, historia. Wynik zapisujemy przed zmianą i porównujemy po niej na DEV i PROD. Na PROD używamy kont testowych i potem usuwamy ich dane.],
    [K5], [_Opcjonalne._ Powrót do poprzedniej wersji trwa *≤ 5 minut*.], [Próba na DEV i na PROD: czas od uruchomienia wycofania do zaliczonego testu kontrolnego.],
    [K6], [Błędna wersja *nie trafia na PROD*.], [Celowe wdrożenie wersji, która nie łączy się z bazą: adres kontrolny zgłasza błąd, a pipeline zatrzymuje się na DEV.],
    [K7], [Przerwa w działaniu PROD podczas wdrożenia trwa *≤ 2 minuty*.], [Odpytywanie adresu kontrolnego co 5 sekund w czasie wdrożenia.],
    [K8], [Żadne dane PROD *nie giną ani się nie zmieniają*.], [Liczba wierszy i suma kontrolna zawartości 5 tabel przed i po wdrożeniu oraz wycofaniu, przy zatrzymanym ruchu.],
    [K9], [_Opcjonalne._ *0 danych poufnych* w obrazach i plikach repozytorium, a ujawnione wcześniej *nie działają*.], [Skan Gitleaks i Trivy w pipeline #Z("gitleaks", "trivy"), próba użycia starych wartości.],
  ),
  caption: [Mierzalne kryteria sukcesu],
) <sukces>

== Kryteria niepowodzenia

*Pojedyncze wdrożenie jest nieudane* i wycofujemy je od razu, gdy:
- nowa wersja nie zgłosi gotowości #Z("start") w ciągu 2 minut od uruchomienia (próg przyjęty przez zespół),
- nie przejdzie test kontrolny albo którykolwiek scenariusz z K4,
- wystąpi utrata danych (wtedy odtwarzamy je też z kopii) lub ujawnienie danych poufnych (wtedy je wymieniamy).

*Cała zmiana jest nieudana*, gdy do końca projektu nie uda się spełnić któregoś z kryteriów K2, K4, K6 lub K8. Dotyczą one poprawności i danych, więc bez nich nowy proces byłby gorszy od obecnego. Wracamy wtedy do uruchamiania skryptami `.bat`, które do tego czasu zostają w repozytorium, a przyczyny opisujemy w raporcie końcowym.

*Sukces jest częściowy*, gdy nie są spełnione tylko progi czasowe lub liczbowe z K1, K3 lub K7. Nowy proces może wtedy zostać, z opisanymi ograniczeniami.

== Wykorzystanie AI

Korzystamy z generatywnej sztucznej inteligencji. Na tym etapie służyła do wyszukiwania informacji oraz poprawy wyglądu dokumentu. Docelowo wspomoże też ewolucję systemu i jego konteneryzację. Każdą zmianę przygotowaną z jej pomocą najpierw sprawdza autor, a potem w pull requeście inna osoba. Wdrożenie na PROD zatwierdza człowiek, a sama aplikacja i proces wdrażania nie zależą od AI. Wpływ AI na ryzyko opiszemy w Etapie 2.

// ------------------------------------------------------------------ 3
= Materiały źródłowe

*Materiały przedmiotu* (A. Wardziński, _Zarządzanie ewolucją systemów informacyjnych_, Politechnika Gdańska, 2026): instrukcja projektu oraz wykłady W1 Wprowadzenie, W4 Automatyzacja, W5 Infrastruktura, W6 Wdrożenia systemów, W7 Eksploatacja.

*System:* kod źródłowy w repozytorium #link("https://github.com/geoguessr-pg/geoguessr-pg")[`geoguessr-pg/geoguessr-pg`], stan gałęzi `main` z 29.05.2025.

*Dokumentacja techniczna* (dostęp: #dostep):
#{
  // Język angielski, bo polskie reguły powtarzają łącznik przy łamaniu adresów.
  set text(size: 9pt, lang: "en", hyphenate: false)
  set par(justify: false, leading: 0.5em)
  grid(
    columns: (0.8cm, 1fr), row-gutter: 0.55em,
    ..zrodla.enumerate().map(((i, z)) => (
      [#box[\[#(i + 1)\]]#label("z-" + z.at(0))],
      [#z.at(1), #link(z.at(2))],
    )).flatten()
  )
}
