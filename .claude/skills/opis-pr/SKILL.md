---
name: opis-pr
description: Użyj, gdy użytkownik chce utworzyć pull request albo przygotować, uzupełnić lub sprawdzić jego opis, oraz gdy sam tworzysz PR w tym repozytorium. Opis ma być zrozumiały dla osoby, która nie pisała zmiany, i wskazywać kartę GGPG, decyzje, sposób sprawdzenia i zależne PR.
---

# Opis pull requesta

Repozytorium: GitHub `gum3k/geoguessr-pg`, gałąź docelowa `main`, narzędzie `gh`.
Karty: tablica Trello „Geoguessr PG” (https://trello.com/b/gN2UrJeC). Decyzje: `docs/decyzje.md`.

## Zasady

1. **Karta.** Tytuł PR i każdy commit zaczynają się od numeru karty: `GGPG-5 Zapis punktów po upływie czasu`.
   Gałąź: `ggpg-5-zapis-punktow`. Nie ma karty → najpierw ją załóż (skill `karty-trello`).
2. **Dla innej osoby.** Ktoś, kto nie pisał kodu, ma z opisu zrozumieć cel i skutki. Pisz po polsku i prostym językiem.
3. **Tylko prawda.** Nie opisuj niczego, czego nie ma w zmianie. Podaj, co naprawdę uruchomiono i z jakim wynikiem,
   oraz czego nie sprawdzono.
4. **Repo jest publiczne.** Bez haseł, kluczy i tokenów. Przy poprawkach bezpieczeństwa napisz, co zostało zabezpieczone,
   bez instrukcji wykorzystania luki. Szczegóły zostają na karcie.
5. **Recenzent** to ktoś inny niż autor. Gdy nie wiesz kto, zapytaj użytkownika.
6. **Scala człowiek.** Nie scalaj PR i nie włączaj automatycznego scalania.

## Kroki

1. Przeczytaj zmianę: `git log --oneline main..HEAD`, `git diff main...HEAD --stat`, potem ważne fragmenty.
2. Otwórz kartę i porównaj zmianę z jej punktem „Gotowe, gdy”. Niespełnione punkty wypisz w opisie.
3. Sprawdź, czy w zmianie nie ma sekretów ani przypadkowych plików.
4. Sprawdź, czy `CLAUDE.md` zmienianego folderu i `docs/decyzje.md` są aktualne.
5. Wypełnij szablon. Czego nie wiesz, o to zapytaj albo oznacz `[?: …]`.
6. Po utworzeniu PR dopisz link do niego na końcu opisu karty. Karta zostaje w „In Progress” do scalenia, potem trafia do „Done”.

## Szablon

Sekcję, która nic nie wnosi, pomiń. Wyjątkiem są „Jak sprawdzić” i „Zależne PR”, które zostają zawsze.

```markdown
## Zadanie
[GGPG-N](<link do karty>): jedno zdanie, po co ta zmiana.

## Co się zmienia
- Co działa inaczej niż wcześniej, z punktu widzenia gracza albo zespołu.
- Co trzeba zrobić po scaleniu: nowe zmienne w `.env`, zmiany w bazie, `npm install`.

## Jak to zrobiono
Główne elementy rozwiązania, bez wchodzenia w szczegóły kodu.

## Decyzje
- Decyzja i powód; odrzucona alternatywa, jeśli była.

## Jak sprawdzić
- Kroki dla recenzenta.
- Co uruchomiono i z jakim wynikiem. Czego nie sprawdzono.

## Zależne PR
Lista i kolejność scalania albo „brak”.
```

## Sprawdzanie istniejącego opisu

Wypisz braki względem zasad 1–5, po jednej linii na brak. Nie przepisuj całego opisu bez prośby.
