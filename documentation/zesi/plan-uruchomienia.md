# Plan uruchomienia DEV i PROD

Robocze ustalenia do Etapu 2 (ZESI-27) i karty GGZESI-31. Stan na 20.12.2026.
Ceny i warunki darmowych planów się zmieniają, więc przed założeniem konta sprawdźcie je jeszcze raz.

**Status:** miejsce na PROD nie jest jeszcze wybrane. Propozycja to Azure for Students, decyzja do 8.01.2027.

## Po co nam serwer

- Raport Etapu 1 zakłada PROD pod publicznym adresem z HTTPS i pomiary na tym środowisku.
- GitHub Actions potrzebuje miejsca, do którego może wdrażać.
- Na prezentacji pokażemy grę na kilku urządzeniach.

Instrukcja projektu zakłada wykonanie zmiany, ale gdy zabraknie czasu, dopuszcza symulację lub analizę ryzyka.

## Docelowy układ

```
Telefon / laptop gracza
        |  https://adres-gry
        v
Serwer (VPS) z Dockerem
  |- kontener klienta (nginx): strona gry, przekazuje ruch dalej
  |- kontener serwera (Node.js): logika gry, lobby, punkty
        |
        v
Supabase (baza PROD)
```

| | Środowisko lokalne | DEV | PROD |
|---|---|---|---|
| Gdzie | komputer każdego z nas | serwer, osobny zestaw kontenerów | ten sam serwer |
| Po co | praca nad kodem przed PR | pierwsze sprawdzenie scalonej wersji | prawdziwi gracze |
| Baza | PostgreSQL w kontenerze, dane testowe | PostgreSQL w kontenerze, dane testowe | Supabase |
| Kto uruchamia | programista (`docker compose up`) | pipeline po scaleniu do `main` | pipeline po zatwierdzeniu przez człowieka |

Wszędzie działają te same obrazy i pliki Compose, a różni się tylko konfiguracja. Środowisko lokalne nie jest etapem
procesu wydania, bo nikt na nie nie wdraża.

## Multiplayer na kilku urządzeniach

Dziś gra działa tylko na jednym komputerze, bo klient ma wpisane adresy `localhost`. Po GGPG-18 będzie łączyć się z adresem,
z którego otwarto stronę:

- **Środowisko lokalne:** zagrają urządzenia w tej samej sieci (np. `http://192.168.x.x`), jeśli przepuści je zapora Windows.
- **PROD:** zagra każdy przez internet.

Wynika to z kodu i nie było jeszcze testowane. Wdrożenie nowej wersji przerywa trwające gry, bo lobby są w pamięci serwera.

## Jak trafia tam nowa wersja

1. Scalamy PR do `main`.
2. GitHub Actions buduje obrazy Dockera i zapisuje je w rejestrze obrazów GitHuba.
3. Pipeline uruchamia tę wersję na DEV i wykonuje test kontrolny.
4. Po zatwierdzeniu te same obrazy trafiają na PROD.
5. Gdy coś nie działa, pipeline uruchamia poprzednie obrazy (wycofanie).

## Gdzie postawić PROD

| Opcja | Co dostajemy | Minusy |
|---|---|---|
| **Azure for Students** [1] (propozycja) | 100 USD na rok, bez karty płatniczej; zwykły VPS | po wyczerpaniu środków usługi się wyłączają |
| Oracle Always Free [2] | bezterminowo maszyna ARM: 2 procesory, 12 GB RAM | maszynę mało używaną przez 7 dni Oracle może odebrać; obrazy trzeba budować pod ARM |
| Google Cloud Free [3] | bezterminowo mała maszyna e2-micro | tylko regiony w USA, mało pamięci na DEV i PROD razem |
| Render Free [4] | hosting kontenerów bez własnego serwera | usypia po 15 minutach bez ruchu, budzi się ok. minuty; nie używa naszego Docker Compose |
| Płatny VPS | pełna kontrola, dowolny dostawca | koszt co miesiąc |
| Bez serwera: dwa zestawy kontenerów na jednym komputerze | brak kosztów i kont | słabiej pokazuje wdrożenie; trzeba zmienić opis PROD w raporcie |

**Koszt na Azure** w regionie Polska (cennik [5], 20.12.2026): maszyna z 4 GB RAM ok. 32–35 USD miesięcznie, z 2 GB ok. 18 USD,
do tego dysk i adres IP. 100 USD wystarcza więc na styczeń z zapasem. Maszyna zatrzymana w stanie „deallocated” nie nalicza
opłat za obliczenia [6], ale dysk nadal kosztuje.

**Nie sprawdziliśmy jeszcze:** czy konta studenckie PG przechodzą weryfikację oraz jakie regiony i rozmiary maszyn są dostępne.

**Plan awaryjny na prezentację:** tunel Cloudflare [7] daje tymczasowy publiczny adres aplikacji uruchomionej na naszym komputerze.
Jest przeznaczony do testów i nie zastępuje PROD.

**Czego nie robimy:** nie podłączamy własnych komputerów jako maszyn dla GitHub Actions. GitHub odradza to w publicznych
repozytoriach [8], bo kod z cudzego pull requesta mógłby się na nich uruchomić.

Pozostałe elementy są darmowe: GitHub Actions w publicznym repo [9], rejestr obrazów (obecnie) [10], domena
z GitHub Student Developer Pack [11] i certyfikat HTTPS z Let's Encrypt [12].

## Co zrobić po kolei

1. **Decyzja zespołu:** wybrać opcję i wpisać ją do `docs/decyzje.md` (GGZESI-31).
2. **Supabase:** sprawdzić, czy projekt działa, jaki ma plan i czy da się zrobić kopię bazy (GGZESI-31).
3. **Przed wystawieniem gry do internetu:** zamknąć GGPG-1, GGPG-2, GGPG-3, GGPG-4 i GGPG-6.
4. **Konto i maszyna:** konto zakłada jedna osoba na mail uczelniany. Linux, najlepiej 4 GB RAM, jeśli mają na niej działać DEV i PROD.
5. **Konfiguracja serwera:**
   - zainstalować Dockera,
   - w zaporze dostawcy otworzyć tylko porty 80, 443 i SSH,
   - nie publikować portu bazy DEV: porty kontenerów omijają zaporę `ufw` [13],
   - ustawić domenę i certyfikat HTTPS,
   - dopisać adres PROD do ograniczeń klucza Google Maps.
6. **Sekrety:** adres bazy, klucz tokenów i klucz Google trzymać na serwerze, a klucz SSH w ustawieniach GitHuba. Nigdy w repo.
7. **Aplikacja i pipeline:** karty GGZESI-32 do GGZESI-36.
8. **Próba i pomiary K1–K9 (K5 i K9 opcjonalne):** GGZESI-37. Po zakończeniu projektu usunąć maszynę.

## Źródła

Dostęp: 20.12.2026.

1. https://learn.microsoft.com/en-us/azure/education-hub/about-azure-for-students
2. https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm
3. https://docs.cloud.google.com/free/docs/free-cloud-features
4. https://render.com/docs/free
5. https://prices.azure.com/api/retail/prices
6. https://learn.microsoft.com/en-us/azure/virtual-machines/states-billing
7. https://developers.cloudflare.com/tunnel/get-started/quick-tunnels/
8. https://docs.github.com/en/actions/how-tos/manage-runners/self-hosted-runners/add-runners
9. https://docs.github.com/en/billing/concepts/product-billing/github-actions
10. https://docs.github.com/en/billing/concepts/product-billing/github-packages
11. https://education.github.com/pack
12. https://letsencrypt.org/about/
13. https://docs.docker.com/engine/install/ubuntu/
