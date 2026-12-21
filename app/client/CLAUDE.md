# Klient (`app/client`)

React 19 na Create React App, React Router 7, mapy przez `@react-google-maps/api`. `README.md` w tym folderze to szablon
CRA, nie opis projektu. Zmieniasz zachowanie → popraw ten opis w tym samym PR.

## Gdzie co jest (`src/`)

| Ścieżka | Rola |
|---|---|
| `App.js` | trasy; `RequireAuth` odsyła niezalogowanych na `/login` |
| `views/` | całe ekrany: gra, lobby, ustawienia, logowanie, profil |
| `views/GameView.jsx` | rozgrywka, wspólna dla single i multi |
| `components/pages/` | elementy ekranów gry (`game/`) i ustawień (`settings/`) |
| `components/theme/` | elementy wspólne: przyciski, nawigacja, profil |
| `socket.jsx` | jedno wspólne połączenie Socket.IO |
| `hooks/`, `utils/` | klucz API, lokacje, odczyt użytkownika z tokenu |

## Jak to działa

- Trasy gry: `/game/single/:gameId` i `/game/multi/:lobbyId`. `GameView` rozpoznaje multi po obecności `lobbyId`.
- Ustawienia gry trafiają do `GameView` przez `state` routera, więc wejście prosto z linku ich nie ma.
- W multi rundami steruje serwer przez sockety, w single sam `GameView`.
- Za hosta klient uznaje pierwszego gracza z listy w `lobbyData`.

## Przy zmianach

- `GameView` obsługuje oba tryby, więc po zmianie sprawdź i single, i multi.
- Nasłuch `socket.on` zawsze zdejmuj przez `socket.off` z tą samą funkcją. Połączenie jest wspólne dla całej aplikacji.
- W nowym kodzie używaj ścieżek względnych (`/api/...`), nie `http://localhost:...` (GGPG-18).
- Używaj istniejących elementów z `components/theme/`. Style są pisane w obiektach `styles` w plikach komponentów.
- Teksty widoczne dla gracza pisz po angielsku.
