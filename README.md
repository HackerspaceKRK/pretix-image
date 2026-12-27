# Obraz pretixa dla Hackerspace'u Kraków

Oficjalny obraz `pretix/standalone` z doinstalowanymi pluginami (lista i wersje w `Dockerfile`).
GitHub Actions buduje go po każdej zmianie `Dockerfile` oraz co tydzień (łatki obrazu bazowego)
i wypycha do GHCR:

- `ghcr.io/<organizacja>/<repo>:<wersja pretixa>-<RRRRMMDD>`: niezmienny, tego używa wdrożenie
- `ghcr.io/<organizacja>/<repo>:<wersja pretixa>`: najnowsza budowa tej wersji

## Podbicie wersji

1. Zmień wersję w `Dockerfile` (plugin albo `PRETIX_VERSION`), commit, push.
2. Poczekaj na budowę, weź tag z datą z podsumowania przebiegu.
3. Wdrożenie tagu to osobna, świadoma decyzja. Nowe wydanie pretixa zmienia schemat bazy:
   najpierw próba na kopii, nigdy w okresie sprzedaży biletów.

Cotygodniowy przebieg pokazuje w podsumowaniu, które przypięte wersje mają nowsze wydania.
Plugin Przelewy24 jest instalowany z commita na GitHubie, jego trzeba sprawdzać ręcznie.

## Po pierwszej budowie

Pakiet w GHCR jest domyślnie prywatny. W ustawieniach pakietu zmień widoczność na publiczną
(obraz zawiera tylko pretixa i publiczne pluginy), wtedy klaster pobiera go bez hasła.
