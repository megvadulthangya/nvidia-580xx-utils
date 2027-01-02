# Harvest Index — 2026-12-26 01:13:30 

## TL;DR

- **State:** ❗1 failed · 🔍0 suspicious · ⚠5 warnings · ✅4 clean · 🚫10 not-built
- **Action needed (2):**
    - 6 builds · 42 hits · `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]`
    - 3 builds · 3 hits · `warning: ignoring return value of 'refcount_sub_and_test' declared with attribute 'warn_unused_result' [-Wunused-result]`

## Overview

- **Diag root:** `/build/sources`
- **Harvest:**   `/build/harvest`
- **Branches:**  580xx
- **Builds:** 20 — ❗1 failed, 🔍0 suspicious, ⚠5 warn, ✅4 clean, 🚫10 not-built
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
| 1 | 580xx | normal | 6.1.196-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 138003 |  |
| 2 | 580xx | normal | 6.12.123-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 1 / 7 | 0 | 47487 |  |
| 3 | 580xx | normal | 6.18.70-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 4 | 580xx | normal | 6.6.166-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 5 | 580xx | normal | 7.3.10-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 6 | 580xx | normal | 7.4.0-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 7 | 580xx | normal | linux-next-nvidia-580xx | — | ❗ failed | 6 | 1 / 7 | 0 | 0 |  |
| 8 | 580xx | normal | linux-next-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 9 | 580xx | normal | linux61-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 10 | 580xx | normal | linux612-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 11 | 580xx | normal | linux618-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 12 | 580xx | normal | linux66-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 13 | 580xx | normal | linux73-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 14 | 580xx | normal | linux74-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 15 | 580xx | rt | 6.1.195-1-rt75-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 138003 |  |
| 16 | 580xx | rt | 6.12.122-1-rt27-MANJARO | 580.196.11 | ⚠ warnings | 0 | 1 / 7 | 0 | 47487 |  |
| 17 | 580xx | rt | 6.6.165-1-rt87-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 18 | 580xx | rt | linux61-rt-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 19 | 580xx | rt | linux612-rt-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 20 | 580xx | rt | linux66-rt-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |

## ❗ Failures — fix these first

Full error list in each build's `01-errors.txt`. Excerpt below.

### 580xx / normal / linux-next-nvidia-580xx — ?  (6 errors)

Path: `580xx/normal/linux-next-nvidia-580xx`

```
272: nvidia/nv.c:315:5: error: implicit declaration of function ‘rdmsr’; did you mean ‘rdmsrq’? [-Wimplicit-function-declaration]
278: make[4]: *** [/usr/lib/modules/7.4.0-rc7-next-20261218-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv.o] Error 1
280: make[3]: *** [/usr/lib/modules/7.4.0-rc7-next-20261218-1-MANJARO/build/Makefile:2256: .] Error 2
281: make[2]: *** [/usr/lib/modules/7.4.0-rc7-next-20261218-1-MANJARO/build/Makefile:248: __sub-make] Error 2
283: make[1]: *** [Makefile:248: __sub-make] Error 2
285: make: *** [Makefile:115: modules] Error 2
```

## 🔁 Cross-build warning signatures

Warnings appearing in **more than one build**. Fixing the top signature fixes the most builds at once.

### 🎯 Actionable (driver source)

| # | Builds | Hits | Signature | Branches |
|---|-------:|-----:|-----------|----------|
| 1 | 6 | 42 | `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]` | 580xx/normal, 580xx/rt |
| 2 | 3 | 3 | `warning: ignoring return value of 'refcount_sub_and_test' declared with attribute 'warn_unused_result' [-Wunused-result]` | 580xx/normal |

### ⚙️ Informational (build system / Makefile)

_None._

## 🧩 Unique to one build

Warnings in exactly **one** build. Usually kernel- or config-specific.

_No unique-to-one-build warnings._

## 🚫 Not built (no make.log)

- `580xx / normal / linux-next-nvidia-580xx-open`
- `580xx / normal / linux61-nvidia-580xx-open`
- `580xx / normal / linux612-nvidia-580xx-open`
- `580xx / normal / linux618-nvidia-580xx-open`
- `580xx / normal / linux66-nvidia-580xx-open`
- `580xx / normal / linux73-nvidia-580xx-open`
- `580xx / normal / linux74-580xx-open`
- `580xx / rt / linux61-rt-nvidia-580xx-open`
- `580xx / rt / linux612-rt-nvidia-580xx-open`
- `580xx / rt / linux66-rt-nvidia-580xx-open`

---
_End of index. Per-build detail files live in the harvest tree._
