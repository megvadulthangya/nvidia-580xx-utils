# Harvest Index — 2026-12-28 18:55:56 

## TL;DR

- **State:** ❗0 failed · 🔍0 suspicious · ⚠0 warnings · ✅0 clean · 🚫20 not-built
- **Action needed:** none — no actionable cross-build warnings
- **Since last run (`2026-12-26T01-13-30`):** ✅2 resolved · 🆕0 new · 🔀10 status changes

## 📊 Changes since 2026-12-26T01-13-30

### ✅ Resolved signatures (2)

- `warning: ignoring return value of 'refcount_sub_and_test' declared with attribute 'warn_unused_result' [-Wunused-result]`
- `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]`

### 🆕 New signatures (0)

_None._

### 🔀 Status changes (10)

- `580xx/normal/linux-next-nvidia-580xx`: ❗ failed → 🚫 not-built
- `580xx/normal/linux61-nvidia-580xx`: ✅ clean → 🚫 not-built
- `580xx/normal/linux612-nvidia-580xx`: ⚠ warnings → 🚫 not-built
- `580xx/normal/linux618-nvidia-580xx`: ⚠ warnings → 🚫 not-built
- `580xx/normal/linux66-nvidia-580xx`: ✅ clean → 🚫 not-built
- `580xx/normal/linux73-nvidia-580xx`: ⚠ warnings → 🚫 not-built
- `580xx/normal/linux74-nvidia-580xx`: ⚠ warnings → 🚫 not-built
- `580xx/rt/linux61-rt-nvidia-580xx`: ✅ clean → 🚫 not-built
- `580xx/rt/linux612-rt-nvidia-580xx`: ⚠ warnings → 🚫 not-built
- `580xx/rt/linux66-rt-nvidia-580xx`: ✅ clean → 🚫 not-built


## Overview

- **Diag root:** `/build/sources`
- **Harvest:**   `/build/harvest`
- **Branches:**  580xx
- **Builds:** 20 — ❗0 failed, 🔍0 suspicious, ⚠0 warn, ✅0 clean, 🚫20 not-built
- **Warning signatures:** 0 total — 0 actionable across multiple builds, 0 informational, 0 unique to one build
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
| 1 | 580xx | normal | linux-next-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 2 | 580xx | normal | linux-next-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 3 | 580xx | normal | linux61-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 4 | 580xx | normal | linux61-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 5 | 580xx | normal | linux612-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 6 | 580xx | normal | linux612-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 7 | 580xx | normal | linux618-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 8 | 580xx | normal | linux618-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 9 | 580xx | normal | linux66-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 10 | 580xx | normal | linux66-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 11 | 580xx | normal | linux73-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 12 | 580xx | normal | linux73-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 13 | 580xx | normal | linux74-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 14 | 580xx | normal | linux74-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 15 | 580xx | rt | linux61-rt-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 16 | 580xx | rt | linux61-rt-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 17 | 580xx | rt | linux612-rt-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 18 | 580xx | rt | linux612-rt-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 19 | 580xx | rt | linux66-rt-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 20 | 580xx | rt | linux66-rt-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |

## 🔁 Cross-build warning signatures

Warnings appearing in **more than one build**. Fixing the top signature fixes the most builds at once.

### 🎯 Actionable (driver source)

_None._

### ⚙️ Informational (build system / Makefile)

_None._

## 🧩 Unique to one build

Warnings in exactly **one** build. Usually kernel- or config-specific.

_No unique-to-one-build warnings._

## 🚫 Not built (no make.log)

- `580xx / normal / linux-next-nvidia-580xx`
- `580xx / normal / linux-next-nvidia-580xx-open`
- `580xx / normal / linux61-nvidia-580xx`
- `580xx / normal / linux61-nvidia-580xx-open`
- `580xx / normal / linux612-nvidia-580xx`
- `580xx / normal / linux612-nvidia-580xx-open`
- `580xx / normal / linux618-nvidia-580xx`
- `580xx / normal / linux618-nvidia-580xx-open`
- `580xx / normal / linux66-nvidia-580xx`
- `580xx / normal / linux66-nvidia-580xx-open`
- `580xx / normal / linux73-nvidia-580xx`
- `580xx / normal / linux73-nvidia-580xx-open`
- `580xx / normal / linux74-580xx-open`
- `580xx / normal / linux74-nvidia-580xx`
- `580xx / rt / linux61-rt-nvidia-580xx`
- `580xx / rt / linux61-rt-nvidia-580xx-open`
- `580xx / rt / linux612-rt-nvidia-580xx`
- `580xx / rt / linux612-rt-nvidia-580xx-open`
- `580xx / rt / linux66-rt-nvidia-580xx`
- `580xx / rt / linux66-rt-nvidia-580xx-open`

---
_End of index. Per-build detail files live in the harvest tree._
