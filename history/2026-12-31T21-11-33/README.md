# Harvest Index — 2026-12-31 21:11:33 

## TL;DR

- **State:** ❗16 failed · 🔍0 suspicious · ⚠0 warnings · ✅4 clean · 🚫2 not-built
- **⚠ Integrity issues:** 4 build(s) affected — see `## 🧱 Integrity issues` below
- **Action needed (2):**
    - 10 builds · 30 hits · `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]`
    - 10 builds · 30 hits · `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]`
- **Since last run (`2026-12-30T20-43-02`):** ✅24 resolved · 🆕0 new · 🔀18 status changes

## 📊 Changes since 2026-12-30T20-43-02

### ✅ Resolved signatures (24)

- `warning: ignoring return value of 'refcount_sub_and_test' declared with attribute 'warn_unused_result' [-Wunused-result]`
- `warning: no previous prototype for 'libspdm_check_crypto_backend' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_decode_base64' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_ec_check_key' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_ec_get_pub_key' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_ec_set_pub_key' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_encode_base64' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_gen_x509_csr' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_hkdf_sha256_extract_and_expand' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_hkdf_sha384_extract_and_expand' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_hkdf_sha512_extract_and_expand' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_random_seed' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_construct_certificate' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_construct_certificate_stack' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_free' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_get_common_name' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_get_issuer_common_name' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_get_issuer_orgnization_name' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_get_organization_name' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_get_signature_algorithm' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_get_tbs_cert' [-Wmissing-prototypes]`
- `warning: no previous prototype for 'libspdm_x509_stack_free' [-Wmissing-prototypes]`
- `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]`
- `warning: unused variable 'size' [-Wunused-variable]`

### 🆕 New signatures (0)

_None._

### 🔀 Status changes (18)

- `580xx-open/normal/linux61-nvidia-580xx-open`: ⚠ warnings → ❗ failed
- `580xx-open/normal/linux612-nvidia-580xx-open`: ⚠ warnings → ❗ failed
- `580xx-open/normal/linux618-nvidia-580xx-open`: ⚠ warnings → ❗ failed
- `580xx-open/normal/linux66-nvidia-580xx-open`: ⚠ warnings → ❗ failed
- `580xx-open/normal/linux73-nvidia-580xx-open`: ⚠ warnings → ❗ failed
- `580xx-open/rt/linux61-rt-nvidia-580xx-open`: ⚠ warnings → ❗ failed
- `580xx-open/rt/linux612-rt-nvidia-580xx-open`: ⚠ warnings → ❗ failed
- `580xx-open/rt/linux66-rt-nvidia-580xx-open`: ⚠ warnings → ❗ failed
- `580xx/normal/linux-next-nvidia-580xx`: ❗ failed → ✅ clean
- `580xx/normal/linux61-nvidia-580xx`: ✅ clean → ❗ failed
- `580xx/normal/linux612-nvidia-580xx`: ⚠ warnings → ❗ failed
- `580xx/normal/linux618-nvidia-580xx`: ⚠ warnings → ✅ clean
- `580xx/normal/linux66-nvidia-580xx`: ✅ clean → ❗ failed
- `580xx/normal/linux73-nvidia-580xx`: ⚠ warnings → ✅ clean
- `580xx/normal/linux74-nvidia-580xx`: ⚠ warnings → ✅ clean
- `580xx/rt/linux61-rt-nvidia-580xx`: ✅ clean → ❗ failed
- `580xx/rt/linux612-rt-nvidia-580xx`: ⚠ warnings → ❗ failed
- `580xx/rt/linux66-rt-nvidia-580xx`: ✅ clean → ❗ failed


## Overview

- **Diag root:** `/build/sources`
- **Harvest:**   `/build/harvest`
- **Branches:**  580xx, 580xx-open
- **Builds:** 22 — ❗16 failed, 🔍0 suspicious, ⚠0 warn, ✅4 clean, 🚫2 not-built
- **Warning signatures:** 2 total — 2 actionable across multiple builds, 0 informational, 0 unique to one build
- **Suspicious signatures:** 0  ·  **integrity issues:** 4 builds  ·  **integrity notes:** 0 builds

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
| 1 | 580xx | normal | 6.18.70-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 2 | 580xx | normal | 7.3.10-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 3 | 580xx | normal | 7.4.0-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 4 | 580xx | normal | 7.4.0-next-20261221-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 5 | 580xx | normal | linux61-nvidia-580xx | — | ❗ failed | 4 | 0 / 0 | 0 | 0 |  |
| 6 | 580xx | normal | linux612-nvidia-580xx | — | ❗ failed | 5 | 0 / 0 | 0 | 0 |  |
| 7 | 580xx | normal | linux66-nvidia-580xx | — | ❗ failed | 5 | 0 / 0 | 0 | 0 |  |
| 8 | 580xx | normal | linux75-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 9 | 580xx | rt | linux61-rt-nvidia-580xx | — | ❗ failed | 4 | 0 / 0 | 0 | 0 |  |
| 10 | 580xx | rt | linux612-rt-nvidia-580xx | — | ❗ failed | 5 | 0 / 0 | 0 | 0 |  |
| 11 | 580xx | rt | linux66-rt-nvidia-580xx | — | ❗ failed | 5 | 0 / 0 | 0 | 0 |  |
| 12 | 580xx-open | normal | linux-next-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 13832 | ! |
| 13 | 580xx-open | normal | linux61-nvidia-580xx-open | — | ❗ failed | 5 | 2 / 6 | 0 | 0 |  |
| 14 | 580xx-open | normal | linux612-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 0 |  |
| 15 | 580xx-open | normal | linux618-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 13832 | ! |
| 16 | 580xx-open | normal | linux66-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 0 |  |
| 17 | 580xx-open | normal | linux73-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 13832 | ! |
| 18 | 580xx-open | normal | linux74-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 13832 | ! |
| 19 | 580xx-open | normal | linux75-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 20 | 580xx-open | rt | linux61-rt-nvidia-580xx-open | — | ❗ failed | 5 | 2 / 6 | 0 | 0 |  |
| 21 | 580xx-open | rt | linux612-rt-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 0 |  |
| 22 | 580xx-open | rt | linux66-rt-nvidia-580xx-open | — | ❗ failed | 6 | 2 / 6 | 0 | 0 |  |

## 🧱 Integrity issues

Structural problems detected between the **log** and the **build tree** — these likely indicate a silent failure.

### 580xx-open / normal / linux-next-nvidia-580xx-open

Path: `580xx-open/normal/linux-next-nvidia-580xx-open`  ·  modules on disk: 0 [—]  ·  log LD [M]: ['nvidia', 'nvidia-drm', 'nvidia-modeset', 'nvidia-peermem', 'nvidia-uvm']

- log claims to link modules ['nvidia', 'nvidia-drm', 'nvidia-modeset', 'nvidia-peermem', 'nvidia-uvm'] but no matching .ko/.ko.zst found on disk

### 580xx-open / normal / linux618-nvidia-580xx-open

Path: `580xx-open/normal/linux618-nvidia-580xx-open`  ·  modules on disk: 0 [—]  ·  log LD [M]: ['nvidia', 'nvidia-drm', 'nvidia-modeset', 'nvidia-peermem', 'nvidia-uvm']

- log claims to link modules ['nvidia', 'nvidia-drm', 'nvidia-modeset', 'nvidia-peermem', 'nvidia-uvm'] but no matching .ko/.ko.zst found on disk

### 580xx-open / normal / linux73-nvidia-580xx-open

Path: `580xx-open/normal/linux73-nvidia-580xx-open`  ·  modules on disk: 0 [—]  ·  log LD [M]: ['nvidia', 'nvidia-drm', 'nvidia-modeset', 'nvidia-peermem', 'nvidia-uvm']

- log claims to link modules ['nvidia', 'nvidia-drm', 'nvidia-modeset', 'nvidia-peermem', 'nvidia-uvm'] but no matching .ko/.ko.zst found on disk

### 580xx-open / normal / linux74-nvidia-580xx-open

Path: `580xx-open/normal/linux74-nvidia-580xx-open`  ·  modules on disk: 0 [—]  ·  log LD [M]: ['nvidia', 'nvidia-drm', 'nvidia-modeset', 'nvidia-peermem', 'nvidia-uvm']

- log claims to link modules ['nvidia', 'nvidia-drm', 'nvidia-modeset', 'nvidia-peermem', 'nvidia-uvm'] but no matching .ko/.ko.zst found on disk

## ❗ Failures — fix these first

Full error list in each build's `01-errors.txt`. Excerpt below.

### 580xx-open / normal / linux-next-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/normal/linux-next-nvidia-580xx-open`

```
15611: make[5]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/scripts/Makefile.modpost:147: Module.symvers] Error 1
15612: make[4]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/Makefile:2183: modpost] Error 2
15613: make[3]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/Makefile:248: __sub-make] Error 2
15615: make[2]: *** [Makefile:248: __sub-make] Error 2
15617: make[1]: *** [Makefile:115: modules] Error 2
15619: make: *** [Makefile:59: modules] Error 2
```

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
255: make[3]: *** [scripts/Makefile.build:229: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
258: make[2]: *** [/usr/lib/modules/6.12.123-1-MANJARO/build/Makefile:1983: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
259: make[1]: *** [Makefile:224: __sub-make] Error 2
261: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / normal / linux612-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/normal/linux612-nvidia-580xx-open`

```
1574: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1578: make[4]: *** [scripts/Makefile.build:229: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1580: make[3]: *** [/usr/lib/modules/6.12.123-1-MANJARO/build/Makefile:1983: /build/sources/nvidia-580xx/normal-kernels/linux612-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1581: make[2]: *** [Makefile:224: __sub-make] Error 2
1583: make[1]: *** [Makefile:115: modules] Error 2
1585: make: *** [Makefile:59: modules] Error 2
```

### 580xx-open / normal / linux618-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/normal/linux618-nvidia-580xx-open`

```
15611: make[5]: *** [/usr/lib/modules/6.18.70-1-MANJARO/build/scripts/Makefile.modpost:147: Module.symvers] Error 1
15612: make[4]: *** [/usr/lib/modules/6.18.70-1-MANJARO/build/Makefile:2001: modpost] Error 2
15613: make[3]: *** [/usr/lib/modules/6.18.70-1-MANJARO/build/Makefile:248: __sub-make] Error 2
15615: make[2]: *** [Makefile:248: __sub-make] Error 2
15617: make[1]: *** [Makefile:115: modules] Error 2
15619: make: *** [Makefile:59: modules] Error 2
```

### 580xx / normal / linux66-nvidia-580xx — ?  (5 errors)

Path: `580xx/normal/linux66-nvidia-580xx`

```
250: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.c:319:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
254: make[3]: *** [scripts/Makefile.build:243: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
256: make[2]: *** [/usr/lib/modules/6.6.166-1-MANJARO/build/Makefile:1948: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
257: make[1]: *** [Makefile:234: __sub-make] Error 2
259: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / normal / linux66-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/normal/linux66-nvidia-580xx-open`

```
1574: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1578: make[4]: *** [scripts/Makefile.build:243: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1580: make[3]: *** [/usr/lib/modules/6.6.166-1-MANJARO/build/Makefile:1948: /build/sources/nvidia-580xx/normal-kernels/linux66-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1581: make[2]: *** [Makefile:234: __sub-make] Error 2
1583: make[1]: *** [Makefile:115: modules] Error 2
1585: make: *** [Makefile:59: modules] Error 2
```

### 580xx-open / normal / linux73-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/normal/linux73-nvidia-580xx-open`

```
15611: make[5]: *** [/usr/lib/modules/7.3.10-1-MANJARO/build/scripts/Makefile.modpost:147: Module.symvers] Error 1
15612: make[4]: *** [/usr/lib/modules/7.3.10-1-MANJARO/build/Makefile:2180: modpost] Error 2
15613: make[3]: *** [/usr/lib/modules/7.3.10-1-MANJARO/build/Makefile:248: __sub-make] Error 2
15615: make[2]: *** [Makefile:248: __sub-make] Error 2
15617: make[1]: *** [Makefile:115: modules] Error 2
15619: make: *** [Makefile:59: modules] Error 2
```

### 580xx-open / normal / linux74-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/normal/linux74-nvidia-580xx-open`

```
15611: make[5]: *** [/usr/lib/modules/7.4.0-1-MANJARO/build/scripts/Makefile.modpost:147: Module.symvers] Error 1
15612: make[4]: *** [/usr/lib/modules/7.4.0-1-MANJARO/build/Makefile:2197: modpost] Error 2
15613: make[3]: *** [/usr/lib/modules/7.4.0-1-MANJARO/build/Makefile:248: __sub-make] Error 2
15615: make[2]: *** [Makefile:248: __sub-make] Error 2
15617: make[1]: *** [Makefile:115: modules] Error 2
15619: make: *** [Makefile:59: modules] Error 2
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
256: make[2]: *** [/usr/lib/modules/6.12.122-1-rt27-MANJARO/build/Makefile:1983: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
257: make[1]: *** [Makefile:224: __sub-make] Error 2
259: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / rt / linux612-rt-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/rt/linux612-rt-nvidia-580xx-open`

```
1574: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1578: make[4]: *** [scripts/Makefile.build:229: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1580: make[3]: *** [/usr/lib/modules/6.12.122-1-rt27-MANJARO/build/Makefile:1983: /build/sources/nvidia-580xx/rt-kernels/linux612-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1581: make[2]: *** [Makefile:224: __sub-make] Error 2
1583: make[1]: *** [Makefile:115: modules] Error 2
1585: make: *** [Makefile:59: modules] Error 2
```

### 580xx / rt / linux66-rt-nvidia-580xx — ?  (5 errors)

Path: `580xx/rt/linux66-rt-nvidia-580xx`

```
250: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.c:319:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
255: make[3]: *** [scripts/Makefile.build:243: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx/src/nvidia/580.196.11/build/nvidia/nv.o] Error 1
257: make[2]: *** [/usr/lib/modules/6.6.165-1-rt87-MANJARO/build/Makefile:1948: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx/src/nvidia/580.196.11/build] Error 2
258: make[1]: *** [Makefile:234: __sub-make] Error 2
260: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / rt / linux66-rt-nvidia-580xx-open — ?  (6 errors)

Path: `580xx-open/rt/linux66-rt-nvidia-580xx-open`

```
1574: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.c:328:15: error: implicit declaration of function ‘rdmsrq’; did you mean ‘rdmsr’? [-Wimplicit-function-declaration]
1578: make[4]: *** [scripts/Makefile.build:243: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia/nv.o] Error 1
1580: make[3]: *** [/usr/lib/modules/6.6.165-1-rt87-MANJARO/build/Makefile:1948: /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open] Error 2
1581: make[2]: *** [Makefile:234: __sub-make] Error 2
1583: make[1]: *** [Makefile:115: modules] Error 2
1585: make: *** [Makefile:59: modules] Error 2
```

## 🔁 Cross-build warning signatures

Warnings appearing in **more than one build**. Fixing the top signature fixes the most builds at once.

### 🎯 Actionable (driver source)

| # | Builds | Hits | Signature | Branches |
|---|-------:|-----:|-----------|----------|
| 1 | 10 | 30 | `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]` | 580xx-open/normal, 580xx-open/rt |
| 2 | 10 | 30 | `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]` | 580xx-open/normal, 580xx-open/rt |

### ⚙️ Informational (build system / Makefile)

_None._

## 🧩 Unique to one build

Warnings in exactly **one** build. Usually kernel- or config-specific.

_No unique-to-one-build warnings._

## 🚫 Not built (no make.log)

- `580xx / normal / linux75-nvidia-580xx`
- `580xx-open / normal / linux75-nvidia-580xx-open`

---
_End of index. Per-build detail files live in the harvest tree._
