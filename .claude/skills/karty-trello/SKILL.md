---
name: karty-trello
description: Użyj, gdy użytkownik chce założyć, uzupełnić lub podzielić zadania na tablicy Trello „Geoguessr PG” (tickety GGPG, GGZESI i ZESI), także na podstawie notatek, transkrypcji spotkania, zgłoszonego błędu albo przeglądu kodu. Najpierw lista proponowanych kart, zapis na Trello po zgodzie użytkownika.
---

# Karty na Trello

## Ustawienia

- Tablica: „Geoguessr PG” (https://trello.com/b/gN2UrJeC). Zapisuj tylko na niej.
- Listy: `Backlog`, `To Do`, `In Progress`, `Done`, `Closed`, `On Hold`. Nowe karty trafiają do `To Do`, gdy są pilne,
  a w pozostałych przypadkach do `Backlog`.
- Dostęp: konektor Trello. Gdy go nie ma, podaj użytkownikowi gotową treść kart do wklejenia.
- Etykiet nie używamy.

## Oznaczenie i numer karty

Wybierz rodzaj zadania:

- `GGPG`: aplikacja, niezależnie od ZESI,
- `GGZESI`: aplikacja, w ramach projektu z przedmiotu ZESI,
- `ZESI`: tylko raporty i prezentacja na ZESI, bez zmian w kodzie.

Zadanie, które zmienia i kod, i raport, podziel na dwie karty. Karty `GGZESI` i `ZESI` mają termin. Terminy etapów ZESI
wynikają z instrukcji przedmiotu, a pozostałe oznacz w opisie jako wewnętrzne.

Nazwa ma postać `GGPG-N: co zrobić`, gdzie `N` to numer nadany przez Trello, wspólny dla wszystkich rodzajów.
Widać go na początku ostatniej części adresu karty: `trello.com/c/<id>/25-…` oznacza GGPG-25. Numer jest znany dopiero po utworzeniu karty, więc:

1. Utwórz kartę z nazwą bez numeru.
2. Odczytaj numer z adresu.
3. Od razu popraw nazwę.

Nie zgaduj numerów z góry. Zarchiwizowane karty też zajmują numery.

## Zasady

- **Zgoda przed zapisem.** Pokaż listę kart (nazwa, lista, jedno zdanie) i poczekaj na zgodę. Jeśli użytkownik wprost
  poprosił o utworzenie konkretnych kart, nie pytaj drugi raz.
- **Najpierw szukaj duplikatów** na wszystkich listach. Jeśli karta już istnieje, zaproponuj dopisek do jej opisu.
- **Niczego nie dopisuj.** Niejasny zakres, osobę lub termin oznacz `[?: …]` i zapytaj. Osób i terminów nie zgaduj.
- **Oddziel fakty od przypuszczeń.** Przy błędach napisz, czy są potwierdzone testem, czy wynikają tylko z kodu.
- **Bez sekretów.** Haseł, kluczy i tokenów nie wpisuj na karty.
- **Jedna karta to jeden PR.** Większe zadania podziel i wpisz zależności.
- **Opis zmieniaj w całości.** Aktualizacja opisu może zastąpić całą treść, więc wyślij obecny opis razem z dopiskiem.
- Nie archiwizuj kart i nie zmieniaj osób ani terminów bez polecenia.

## Szablon opisu

```markdown
**Problem**
Co jest nie tak albo czego brakuje i kogo to dotyczy. Potwierdzone testem / wynika z kodu.

**Do zrobienia**
- …

**Gotowe, gdy**
- sprawdzalny warunek

Pliki: `…`
Zależy od: <oznaczenie>-N
```

Pomiń ostatnie linie, jeśli nic nie wnoszą. Nowe ustalenia dopisuj na końcu opisu jako „Ustalenia DD.MM”.

## Notatki i transkrypcje

Podziel treść na cztery grupy i pokaż ją użytkownikowi przed zapisem:

- **Zadania:** konkretne, sprawdzalne działania → nowe karty.
- **Ustalenia do istniejących kart** → dopisek „Ustalenia DD.MM”.
- **Decyzje** → `docs/decyzje.md`, sekcja „Dziennik”.
- **Otwarte pytania** („zastanówmy się”, „warto by”) → `docs/decyzje.md`, sekcja „Otwarte pytania”. To nie są zadania.

Przy każdym punkcie podaj źródło, np. spotkanie DD.MM i czas z transkrypcji, jeśli jest.

Na koniec podaj linki do utworzonych i zmienionych kart.
