# Harvest Index — 2027-01-01 10:43:44 

## TL;DR

- **State:** ❗12 failed · 🔍0 suspicious · ⚠5 warnings · ✅5 clean · 🚫0 not-built
- **Action needed (2):**
    - 11 builds · 33 hits · `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]`
    - 11 builds · 33 hits · `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]`
- **Since last run (`2026-12-31T21-11-33`):** ✅0 resolved · 🆕0 new · 🔀6 status changes

## 📊 Changes since 2026-12-31T21-11-33

### ✅ Resolved signatures (0)

_None._

### 🆕 New signatures (0)

_None._

### 🔀 Status changes (6)

- `580xx-open/normal/linux-next-nvidia-580xx-open`: ❗ failed → ⚠ warnings
- `580xx-open/normal/linux618-nvidia-580xx-open`: ❗ failed → ⚠ warnings
- `580xx-open/normal/linux73-nvidia-580xx-open`: ❗ failed → ⚠ warnings
- `580xx-open/normal/linux74-nvidia-580xx-open`: ❗ failed → ⚠ warnings
- `580xx-open/normal/linux75-nvidia-580xx-open`: 🚫 not-built → ⚠ warnings
- `580xx/normal/linux75-nvidia-580xx`: 🚫 not-built → ✅ clean

### 📉 Changed hit counts (2)

- `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]` — 30 → 33 (+3)
- `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]` — 30 → 33 (+3)


## Overview

- **Diag root:** `/build/sources`
- **Harvest:**   `/build/harvest`
- **Branches:**  580xx, 580xx-open
- **Builds:** 22 — ❗12 failed, 🔍0 suspicious, ⚠5 warn, ✅5 clean, 🚫0 not-built
- **Warning signatures:** 2 total — 2 actionable across multiple builds, 0 informational, 0 unique to one build
- **Suspicious signatures:** 0  ·  **integrity issues:** 0 builds  ·  **integrity notes:** 0 builds

## Legend

| Symbol | Status | Meaning |
|:------:|--------|---------|
| ❗ | failed     | make.log contains real errors — **blocker** |
| 🔍 | suspicious | no errors, but suspicious lines or integrity issues |
| ⚠  | warnings   | built, no errors, non-noise warnings to review |
| ✅ | clean      | built, no errors, only known noise |
| 🚫 | not-built  | no make.log at all |
| 🧪 | utils      | userspace utils failure, mpatch debug archived |

Per-build detail lives in the harvest tree, one directory per kernel: `00-header.txt`, `01-errors.txt`, `02-warnings.txt`, `03-noise.txt`, `04-suspicious.txt`, `summary.txt`.

The raw `make.log` is also archived in every build directory as `make.log.zst` (or `.gz` / plain).

## Status table

| # | Branch | Variant | Kernel | Driver | Status | Err | Clean (uniq/total) | Susp | Noise | Integ |
|---|--------|---------|--------|--------|:------:|----:|-------------------:|-----:|------:|:-----:|
| 1 | 580xx | normal | 6.18.71-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 2 | 580xx | normal | 7.3.11-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 3 | 580xx | normal | 7.4.0-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 4 | 580xx | normal | 7.4.0-next-20261221-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 5 | 580xx | normal | 7.5.0-rc0-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 6 | 580xx | normal | linux61-nvidia-580xx | — | ❗ failed | 4 | 0 / 0 | 0 | 0 |  |
| 7 | 580xx | normal | linux612-nvidia-580xx | — | ❗ failed | 5 | 0 / 0 | 0 | 0 |  |
| 8 | 580xx | normal | linux66-nvidia-580xx | — | ❗ failed | 5 | 0 / 0 | 0 | 0 |  |
| 9 | 580xx | rt | linux61-rt-nvidia-580xx | — | ❗ failed | 4 | 0 / 0 | 0 | 0 |  |
| 10 | 580xx | rt | linux612-rt-nvidia-580xx | — | ❗ failed | 5 | 0 / 0 | 0 | 0 |  |
| 11 | 580xx | rt | linux66-rt-nvidia-580xx | — | ❗ failed | 5 | 0 / 0 | 0 | 0 |  |
| 12 | 580xx-open | normal | 6.18.71-2-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 6 | 0 | 13832 |  |
| 13 | 580xx-open | normal | 7.3.11-2-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 6 | 0 | 12971 |  |
| 14 | 580xx-open | normal | 7.4.0-2-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 6 | 0 | 13791 |  |
| 15 | 580xx-open | normal | 7.4.0-next-20261221-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 6 | 0 | 12959 |  |
| 16 | 580xx-open | normal | 7.5.0-rc0-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 6 | 0 | 13832 |  |
| 17 | 580xx-open | normal | linux61-nvidia-580xx-open | — | ❗ failed | 5 | 2 / 6 | 0 | 0 |  |
| 18 | 580xx-open | normal | linux612-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 0 |  |
| 19 | 580xx-open | normal | linux66-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 0 |  |
| 20 | 580xx-open | rt | linux61-rt-nvidia-580xx-open | — | ❗ failed | 5 | 2 / 6 | 0 | 0 |  |
| 21 | 580xx-open | rt | linux612-rt-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 0 |  |
| 22 | 580xx-open | rt | linux66-rt-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 0 |  |

## ❗ Failures — fix these first

Full error list in each build's `01-errors.txt`. Excerpt below.

### 580xx / normal / linux61-nvidia-580xx — ?  (4 errors)

Path: `580xx/normal/linux61-nvidia-580xx`

```
249: /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.c:319:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsrl’? [-Wimplicit-function-declaration]
253: make[2]: *** [scripts/Makefile.build:250: /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
255: make[1]: *** [Makefile:2043: /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
256: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / normal / linux61-nvidia-580xx-open — ?  (5 errors)

Path: `580xx-open/normal/linux61-nvidia-580xx-open`

```
1573: /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsrl’? [-Wimplicit-function-declaration]
1577: make[3]: *** [scripts/Makefile.build:250: /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1579: make[2]: *** [Makefile:2043: /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1580: make[1]: *** [Makefile:115: modules] Error 2
1582: make: *** [Makefile:59: modules] Error 2
```

### 580xx / normal / linux612-nvidia-580xx — ?  (5 errors)

Path: `580xx/normal/linux612-nvidia-580xx`

```
250: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.c:319:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
254: make[3]: *** [scripts/Makefile.build:229: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
256: make[2]: *** [/usr/lib/modules/6.12.124-1-MANJARO/build/Makefile:1983: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
257: make[1]: *** [Makefile:224: __sub-make] Error 2
259: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / normal / linux612-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/normal/linux612-nvidia-580xx-open`

```
1574: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1578: make[4]: *** [scripts/Makefile.build:229: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1580: make[3]: *** [/usr/lib/modules/6.12.124-1-MANJARO/build/Makefile:1983: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1581: make[2]: *** [Makefile:224: __sub-make] Error 2
1583: make[1]: *** [Makefile:115: modules] Error 2
1585: make: *** [Makefile:59: modules] Error 2
```

### 580xx / normal / linux66-nvidia-580xx — ?  (5 errors)

Path: `580xx/normal/linux66-nvidia-580xx`

```
250: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.c:319:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
254: make[3]: *** [scripts/Makefile.build:243: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
257: make[2]: *** [/usr/lib/modules/6.6.167-1-MANJARO/build/Makefile:1948: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
258: make[1]: *** [Makefile:234: __sub-make] Error 2
260: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / normal / linux66-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/normal/linux66-nvidia-580xx-open`

```
1574: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1578: make[4]: *** [scripts/Makefile.build:243: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1580: make[3]: *** [/usr/lib/modules/6.6.167-1-MANJARO/build/Makefile:1948: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1581: make[2]: *** [Makefile:234: __sub-make] Error 2
1583: make[1]: *** [Makefile:115: modules] Error 2
1585: make: *** [Makefile:59: modules] Error 2
```

### 580xx / rt / linux61-rt-nvidia-580xx — ?  (4 errors)

Path: `580xx/rt/linux61-rt-nvidia-580xx`

```
249: /build/sources/nvidia-580xx/rt-kernels/linux61-rt-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.c:319:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
253: make[2]: *** [scripts/Makefile.build:250: /build/sources/nvidia-580xx/rt-kernels/linux61-rt-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
255: make[1]: *** [Makefile:2043: /build/sources/nvidia-580xx/rt-kernels/linux61-rt-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
256: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / rt / linux61-rt-nvidia-580xx-open — ?  (5 errors)

Path: `580xx-open/rt/linux61-rt-nvidia-580xx-open`

```
1573: /build/sources/nvidia-580xx/rt-kernels/linux61-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1577: make[3]: *** [scripts/Makefile.build:250: /build/sources/nvidia-580xx/rt-kernels/linux61-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1579: make[2]: *** [Makefile:2043: /build/sources/nvidia-580xx/rt-kernels/linux61-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1580: make[1]: *** [Makefile:115: modules] Error 2
1582: make: *** [Makefile:59: modules] Error 2
```

### 580xx / rt / linux612-rt-nvidia-580xx — ?  (5 errors)

Path: `580xx/rt/linux612-rt-nvidia-580xx`

```
250: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.c:319:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
254: make[3]: *** [scripts/Makefile.build:229: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
256: make[2]: *** [/usr/lib/modules/6.12.123-1-rt28-MANJARO/build/Makefile:1983: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
257: make[1]: *** [Makefile:224: __sub-make] Error 2
259: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / rt / linux612-rt-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/rt/linux612-rt-nvidia-580xx-open`

```
1574: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1578: make[4]: *** [scripts/Makefile.build:229: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1580: make[3]: *** [/usr/lib/modules/6.12.123-1-rt28-MANJARO/build/Makefile:1983: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1581: make[2]: *** [Makefile:224: __sub-make] Error 2
1583: make[1]: *** [Makefile:115: modules] Error 2
1585: make: *** [Makefile:59: modules] Error 2
```

### 580xx / rt / linux66-rt-nvidia-580xx — ?  (5 errors)

Path: `580xx/rt/linux66-rt-nvidia-580xx`

```
250: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.c:319:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
254: make[3]: *** [scripts/Makefile.build:243: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
256: make[2]: *** [/usr/lib/modules/6.6.166-1-rt88-MANJARO/build/Makefile:1948: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
257: make[1]: *** [Makefile:234: __sub-make] Error 2
259: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / rt / linux66-rt-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/rt/linux66-rt-nvidia-580xx-open`

```
1574: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1578: make[4]: *** [scripts/Makefile.build:243: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1580: make[3]: *** [/usr/lib/modules/6.6.166-1-rt88-MANJARO/build/Makefile:1948: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1581: make[2]: *** [Makefile:234: __sub-make] Error 2
1583: make[1]: *** [Makefile:115: modules] Error 2
1585: make: *** [Makefile:59: modules] Error 2
```

## 🔁 Cross-build warning signatures

Warnings appearing in **more than one build**. Fixing the top signature fixes the most builds at once.

### 🎯 Actionable (driver source)

| # | Builds | Hits | Signature | Branches |
|---|-------:|-----:|-----------|----------|
| 1 | 11 | 33 | `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]` | 580xx-open/normal, 580xx-open/rt |
| 2 | 11 | 33 | `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]` | 580xx-open/normal, 580xx-open/rt |

### ⚙️ Informational (build system / Makefile)

_None._

## 🧩 Unique to one build

Warnings in exactly **one** build. Usually kernel- or config-specific.

_No unique-to-one-build warnings._

---
_End of index. Per-build detail files live in the harvest tree._
