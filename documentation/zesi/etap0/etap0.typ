#set document(title: "ZESI, Etap 0: wybór tematu", author: "Zespół B4")
#set page(paper: "a4", margin: 2.5cm)
#set text(font: "New Computer Modern", size: 11pt, lang: "pl")
#set par(justify: true)
#set heading(numbering: none)
#show heading: set block(above: 1.6em, below: 0.8em)

#align(center)[
  #text(size: 17pt, weight: "bold")[Etap 0: wybór tematu]
  #v(0.2em)
  #text(size: 12pt)[Zarządzanie ewolucją systemów informacyjnych, projekt 2026]
]
#v(1em)

Dokument zawiera treść zgłoszenia przesłanego w eNauczaniu oraz odpowiedź prowadzącego.

#show table: set par(justify: false)
#table(
  columns: (6cm, 1fr),
  stroke: 0.5pt + luma(150),
  inset: 7pt,
  [*Grupa*], [B4 - Konteneryzacja],
  [*Status przesłanego zadania*], [Przesłane do oceny],
  [*Stan oceniania*], [Nieocenione],
  [*Pozostały czas*], [Zadanie zostało przesłane 17 godzin 11 min. przed terminem],
  [*Ostatnio modyfikowane*], [niedziela, 13.12.2026, 20:48],
)

= Treść zgłoszenia

*Temat:* Konteneryzacja aplikacji GeoGuessr-PG i wdrażanie jej na środowiska DEV → PROD (kategorie 3b i 4c)

*System:* nasz projekt grupowy GeoGuessr-PG, czyli webowa gra w zgadywanie lokalizacji: Node.js (Express, Socket.io), React i PostgreSQL (Supabase). Obecnie uruchamiana ręcznie skryptami .bat, bez kontenerów, CI i rozdzielenia środowisk.

*Zmiana:* obrazy Docker dla serwera i klienta, uruchamianie przez Docker Compose, środowiska DEV (lokalny PostgreSQL) i PROD (Supabase) różniące się tylko konfiguracją oraz pipeline w GitHub Actions, który wdraża tę samą wersję obrazu na oba środowiska i pozwala ją wycofać.

= Komentarz zwrotny prowadzącego

#quote(block: true)[Konteneryzacja to dobry temat, o ile aplikacja nie jest zbyt trywialna. Temat zatwierdzony]
