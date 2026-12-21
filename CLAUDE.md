# Instrukcje dla agentów AI

Gra w stylu GeoGuessr: React (`app/client`), Express + Socket.IO (`app/server`), PostgreSQL w Supabase,
generator map w Pythonie (`locations`, opis: `locations/README.md`).
Opis serwera i klienta wczytuje się sam z `CLAUDE.md` w ich folderach.

Decyzje zespołu i otwarte pytania:
@docs/decyzje.md

## Zasady pracy

1. **Zacznij od karty.** Zadania są na tablicy Trello „Geoguessr PG” (https://trello.com/b/gN2UrJeC), osobnego pliku
   z planem nie prowadzimy. Przed pracą przeczytaj opis karty i komentarze. Nie ma karty → załóż ją według skilla `karty-trello`.
2. **Osobna gałąź na każde zadanie**, od aktualnego `main`. Nie commituj na `main`.
3. **Oznaczenie zadania** (tabela niżej) z numerem karty stoi na początku nazwy karty, commita i tytułu PR
   (`GGPG-5 Zapis punktów po upływie czasu`), a w nazwie gałęzi małymi literami (`ggpg-5-zapis-punktow`).
   Nie pisz `#5`, bo na GitHubie oznacza to PR nr 5.
4. **Pull requesty** opisuj według skilla `opis-pr`. PR `GGPG` i `GGZESI` wymagają review i scala je człowiek.
   PR `ZESI` nie wymaga review i możesz go scalić od razu.
5. **Karty przenosisz sam:** start pracy → „In Progress”, scalony PR → „Done”. Po otwarciu PR dopisz link do niego
   na końcu opisu karty. Bez dostępu do Trello powiedz użytkownikowi, którą kartę i dokąd przenieść.
6. **Decyzje.** Pracuj zgodnie z `docs/decyzje.md`. Gdy kod albo polecenie im przeczy, powiedz o tym przed zmianą.
   Nową decyzję dopisz tam w tym samym PR.
7. **Zmieniasz zachowanie → popraw `CLAUDE.md` folderu**, którego to dotyczy, w tym samym PR.
8. **Trzymaj się zakresu karty.** Inne zauważone problemy zgłoś jako propozycję nowej karty.

## Rodzaje zadań

| Oznaczenie | Czego dotyczy | Review |
|---|---|---|
| `GGPG-N` | aplikacja, niezależnie od ZESI | wymagane |
| `GGZESI-N` | aplikacja, w ramach projektu z przedmiotu ZESI (kontenery, środowiska, pipeline) | wymagane |
| `ZESI-N` | tylko raporty i prezentacja na ZESI, bez zmian w kodzie | niewymagane |

- `N` to numer karty z Trello, wspólny dla wszystkich rodzajów. Po GGPG-25 jest więc ZESI-26, a nie ZESI-1.
- PR `ZESI` zmienia wyłącznie pliki w `documentation/zesi`. Jeśli zmiana wychodzi poza ten folder, podziel ją na dwa PR.
- Dokumenty ZESI piszemy w Typst. Po każdej zmianie pliku `.typ` skompiluj go do PDF w tym samym folderze i dodaj oba pliki.

## Bezpieczeństwo

- **Repo jest publiczne.** Haseł, kluczy i tokenów nie wpisuj do kodu, commitów, PR, kart ani odpowiedzi.
  Z `app/.env` i `apikey.txt` podawaj najwyżej nazwy zmiennych, nigdy wartości.
- **Niezałatanych luk nie opisuj w publicznych miejscach** (PR, issue, pliki w repo). Szczegóły należą do karty na Trello.
- **`DATABASE_URL` wskazuje wspólną bazę zespołu.** Lokalnie uruchomiony serwer zapisuje do niej prawdziwe dane.
  Testy rób na atrapie bazy albo na bazie lokalnej. Zmiany schematu i danych w Supabase tylko za zgodą użytkownika.
- Przepisywanie historii gita i force push tylko na wyraźne polecenie.

## Uruchomienie

Komendy uruchamiaj z podanych folderów, bo serwer szuka `../.env` względem bieżącego katalogu.

| Co | Folder | Komenda |
|---|---|---|
| Serwer (port 5000) | `app/server` | `npm install`, potem `npm run dev` |
| Klient (port 3000) | `app/client` | `npm install --legacy-peer-deps`, potem `npm start` |
| Build klienta | `app/client` | `npm run build` |

Klucz Google Maps leży w `apikey.txt` w głównym folderze (poza gitem).

## Sprawdzanie zmian

- Przed pushem `npm run build` w `app/client` musi się udać i nie może przybyć ostrzeżeń ESLint.
- Serwer nie ma jeszcze testów, a jedyny test klienta to niedziałający szablon (GGPG-19). Do tego czasu sprawdź zmianę
  ręcznie lub skryptem i napisz w PR dokładnie, co sprawdziłeś, a czego nie.
- Zmiany w multiplayerze sprawdzaj na co najmniej dwóch połączonych klientach, także dla upływu czasu i wyjścia gracza.
- Gdy testy powstaną: nowe zachowanie → nowy test w tym samym PR. Nie osłabiaj testu tylko po to, żeby przeszedł.

## Pułapki

- `.gitignore` pomija cały folder `/locations`. Pliki już śledzone działają normalnie, ale nowe trzeba dodać przez `git add -f`.
- `locations/locations_sets` zawiera bardzo duże pliki. Nie wczytuj w całości `points.csv`, `locations.csv` ani `locations.html`.

Dokumentacja, karty, commity i PR są po polsku, a teksty w interfejsie gry po angielsku.
