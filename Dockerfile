# pretix z pluginami używanymi przez Hackerspace Kraków.
# Sposób budowania wg dokumentacji pretixa (instalacja dockerowa, "Install a plugin"):
# pluginy doinstalowane pip-em, potem przebudowa plików statycznych (`make production`).
#
# Wersje są przypięte celowo. Podbicie = zmiana w tym pliku, commit, obraz buduje się sam.
# Nowe WYDANIE pretixa (np. 2026.6 -> 2026.7) zmienia schemat bazy: wdrażać ręcznie,
# po sprawdzeniu zgodności pluginów, nigdy w okresie sprzedaży biletów.
ARG PRETIX_VERSION=2026.6.0
FROM pretix/standalone:${PRETIX_VERSION}

USER root
# Przelewy24: plugin spoza PyPI, przypięty do commita (wersja 1.1.1). Buduje się ze źródeł
# (kompilacja tłumaczeń przez Django), a obraz ma ustawione DJANGO_SETTINGS_MODULE=production_settings,
# którego w izolowanym środowisku budowania pip-a nie ma: stąd `env -u` na czas instalacji.
RUN env -u DJANGO_SETTINGS_MODULE pip3 install --no-cache-dir \
      pretix-passbook==1.14.1 \
      pretix-pages==1.6.4 \
      pretix-event-css-js==1.0.2 \
      pretix-fontpack-free==1.11.0 \
      "pretix-przelewy24 @ https://github.com/sq9nje/pretix-przelewy24/archive/e16074435bbccd8672148c7ecff3e83ffa594d89.tar.gz"

USER pretixuser
RUN cd /pretix/src && make production
