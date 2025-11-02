# WLED firmware for Acmesystems LOLA board

[LOLA](https://www.acmesystems.it/LOLA)
[WLED](https://kno.wled.ge/)

## Prerequisites

Linux, Python3, NodeJs >= 20

## First build

```
git clone https://github.com/ant9000/LOLA-WLED
cd LOLA-WLED
./compile.sh
```

Compiled firmware will be available as

```
WLED\build_output/release/WLED_0.15.1_LOLA.bin
```

## Further customizations

Activate PlatformIO virtualenv, enter WLED directory and proceed as usual.

```
source venv/bin/activate
cd WLED
pio run --list-targets
```
