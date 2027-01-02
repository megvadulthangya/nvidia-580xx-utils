# Harvest Index — 2027-01-02 03:24:52 

## TL;DR

- **State:** ❗0 failed · 🔍0 suspicious · ⚠1 warnings · ✅19 clean · 🚫2 not-built
- **Action needed:** none — no actionable cross-build warnings

## Overview

- **Diag root:** `/build/sources`
- **Harvest:**   `/build/harvest`
- **Branches:**  580xx, 580xx-open
- **Builds:** 22 — ❗0 failed, 🔍0 suspicious, ⚠1 warn, ✅19 clean, 🚫2 not-built
- **Warning signatures:** 1 total — 0 actionable across multiple builds, 0 informational, 1 unique to one build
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
| 1 | 580xx | normal | 6.1.197-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 138003 |  |
| 2 | 580xx | normal | 6.12.124-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 3 | 580xx | normal | 6.18.71-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 4 | 580xx | normal | 6.6.167-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 5 | 580xx | normal | 7.3.11-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 6 | 580xx | normal | 7.4.0-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 7 | 580xx | normal | 7.5.0-rc0-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 8 | 580xx | normal | linux-next-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 9 | 580xx | rt | 6.1.196-1-rt76-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 138003 |  |
| 10 | 580xx | rt | 6.12.123-1-rt28-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 11 | 580xx | rt | 6.6.166-1-rt88-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 12 | 580xx-open | normal | 6.1.197-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 1 / 1 | 0 | 31646 |  |
| 13 | 580xx-open | normal | 6.12.124-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 13774 |  |
| 14 | 580xx-open | normal | 6.18.71-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 13832 |  |
| 15 | 580xx-open | normal | 6.6.167-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 8609 |  |
| 16 | 580xx-open | normal | 7.3.11-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 13832 |  |
| 17 | 580xx-open | normal | 7.4.0-2-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 13832 |  |
| 18 | 580xx-open | normal | 7.5.0-rc0-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 13793 |  |
| 19 | 580xx-open | normal | linux-next-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 20 | 580xx-open | rt | 6.1.196-1-rt76-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 39186 |  |
| 21 | 580xx-open | rt | 6.12.123-1-rt28-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 13780 |  |
| 22 | 580xx-open | rt | 6.6.166-1-rt88-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 13808 |  |

## 🔁 Cross-build warning signatures

Warnings appearing in **more than one build**. Fixing the top signature fixes the most builds at once.

### 🎯 Actionable (driver source)

_None._

### ⚙️ Informational (build system / Makefile)

_None._

## 🧩 Unique to one build

Warnings in exactly **one** build. Usually kernel- or config-specific.

| Build | Hits | Signature |
|-------|-----:|-----------|
| 580xx-open/normal/6.1.197-1-MANJARO | 1 | `warning:   LD [M]  /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia-peermem.o` |

## 🚫 Not built (no make.log)

- `580xx / normal / linux-next-nvidia-580xx`
- `580xx-open / normal / linux-next-nvidia-580xx-open`

---
_End of index. Per-build detail files live in the harvest tree._
