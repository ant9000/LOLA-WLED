#!/bin/bash -e

# install platformio
[ -d venv ] || python3 -m venv venv
. venv/bin/activate
which pio || pip install platformio

# get WLED
[ -d WLED ] || (
  git clone https://github.com/Aircoookie/WLED
  cd WLED
  git checkout v0.15.1
  npm install
)

# customize for LoLa
cd WLED
[ -f platformio_override.ini ] || cp ../lola.ini platformio_override.ini

# build firmware
pio run -t clean
pio run
