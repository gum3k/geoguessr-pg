# Serwer (`app/server`)

Express 4 + Socket.IO, baza przez `pg`. Zmieniasz zachowanie → popraw ten opis w tym samym PR.

## Gdzie co jest

| Plik | Rola |
|---|---|
| `server.js` | start, CORS, pliki statyczne klienta i map |
| `routes.js` | REST: klucz Maps, lokacje, rejestracja, logowanie, profil, historia gier |
| `routes/gameRoutes.js`, `controllers/gameController.js` | REST gry: tworzenie gry i rund, strzał, podsumowanie |
| `services/gameService.js` | liczenie i zapis strzałów, sesje gry w pamięci |
| `socket.js` | multiplayer: lobby, start gry, strzały, kolejne rundy |
| `services/timerService.js` | timer rundy w multiplayerze |
| `utils/gameUtils.js` | dystans i punkty |
| `utils/authenticate.js` | sprawdzanie tokenu JWT (ciasteczko albo nagłówek `Authorization`) |
| `database.js` | połączenie z bazą, eksportuje `query(text, params)` |

## Przebieg gry

- **Single:** klient tworzy grę (`create-game`), pobiera losowe lokacje, zapisuje rundy (`add-round`), wysyła strzały
  (`submit-guess`), a na końcu pobiera podsumowanie (`round-info`), które zapisuje też sumę punktów.
- **Multi:** `createLobby` → `joinLobby` → `setLocations` → `startGame`. W rundzie klient wysyła `submit-guess` (REST),
  a potem `playerGuessed` (socket). Serwer odsyła `roundResults` i `roundEnded`. Dalej jest `nextRound` albo `gameOver`.
- Lobby, timery i sesje są tylko w pamięci procesu, więc restart serwera kończy trwające gry.

## Baza

Tabele używane w kodzie: `users`, `game`, `round`, `guess`, `user_game`. Schematu nie ma jeszcze w repo (GGPG-17).
Nazwy kolumn w camelCase wymagają cudzysłowów, np. `"gamePoints"`. Wartości przekazuj zawsze przez parametry `$1, $2`.

## Przy zmianach

- Nie ufaj danym od klienta: sprawdzaj kształt danych, użytkownika i jego uprawnienia po stronie serwera.
- Express 4 nie łapie błędów z funkcji `async`, więc każdy taki handler potrzebuje obsługi błędów. To samo dotyczy socketów.
- Runda może skończyć się na dwa sposoby: wszyscy zgadli (`socket.js`) albo minął czas (`timerService.js`).
  Zmianę sprawdź w obu.
- Nowe zdarzenie socketu wymaga zmiany po obu stronach: tutaj i w `app/client/src`.
