# Harvest Index — 2026-12-30 20:43:02 

## TL;DR

- **State:** ❗3 failed · 🔍0 suspicious · ⚠13 warnings · ✅4 clean · 🚫2 not-built
- **Action needed (26):**
    - 12 builds · 84 hits · `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]`
    - 10 builds · 30 hits · `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]`
    - 10 builds · 30 hits · `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]`
    - … and 23 more (see `## 🔁 Cross-build warning signatures`)
- **Since last run (`2026-12-30T17-59-42`):** ✅6 resolved · 🆕0 new · 🔀2 status changes

## 📊 Changes since 2026-12-30T17-59-42

### ✅ Resolved signatures (6)

- `warning:   LD [M]  /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia-peermem.o`
- `warning: o  LD [M]  /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia-peermem.o`
- `warning: variable 'DIDT10Count' set but not used [-Wunused-but-set-variable=]`
- `warning: variable 'aggregate_mask' set but not used [-Wunused-but-set-variable=]`
- `warning: variable 'extDTDCount' set but not used [-Wunused-but-set-variable=]`
- `warning: variable 'i' set but not used [-Wunused-but-set-variable=]`

### 🆕 New signatures (0)

_None._

### 🔀 Status changes (2)

- `580xx-open/normal/linux75-nvidia-580xx-open`: ❗ failed → 🚫 not-built
- `580xx/normal/linux75-nvidia-580xx`: ❗ failed → 🚫 not-built

### 📉 Changed hit counts (3)

- `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]` — 98 → 84 (-14)
- `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]` — 33 → 30 (-3)
- `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]` — 33 → 30 (-3)


## Overview

- **Diag root:** `/build/sources`
- **Harvest:**   `/build/harvest`
- **Branches:**  580xx, 580xx-open
- **Builds:** 22 — ❗3 failed, 🔍0 suspicious, ⚠13 warn, ✅4 clean, 🚫2 not-built
- **Warning signatures:** 26 total — 26 actionable across multiple builds, 0 informational, 0 unique to one build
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
| 1 | 580xx | normal | 6.1.196-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 138002 |  |
| 2 | 580xx | normal | 6.12.123-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 1 / 7 | 0 | 47487 |  |
| 3 | 580xx | normal | 6.18.70-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 4 | 580xx | normal | 6.6.166-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 5 | 580xx | normal | 7.3.10-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 6 | 580xx | normal | 7.4.0-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 7 | 580xx | normal | linux-next-nvidia-580xx | — | ❗ failed | 6 | 1 / 7 | 0 | 0 |  |
| 8 | 580xx | normal | linux75-nvidia-580xx | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 9 | 580xx | rt | 6.1.195-1-rt75-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 138003 |  |
| 10 | 580xx | rt | 6.12.122-1-rt27-MANJARO | 580.196.11 | ⚠ warnings | 0 | 1 / 7 | 0 | 47487 |  |
| 11 | 580xx | rt | 6.6.165-1-rt87-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 12 | 580xx-open | normal | 6.1.196-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 3 / 7 | 0 | 39185 |  |
| 13 | 580xx-open | normal | 6.12.123-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 25 / 35 | 0 | 13405 |  |
| 14 | 580xx-open | normal | 6.18.70-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 25 / 35 | 0 | 13800 |  |
| 15 | 580xx-open | normal | 6.6.166-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 3 / 7 | 0 | 13807 |  |
| 16 | 580xx-open | normal | 7.3.10-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 25 / 35 | 0 | 13786 |  |
| 17 | 580xx-open | normal | linux-next-nvidia-580xx-open | — | ❗ failed | 11 | 3 / 13 | 0 | 0 |  |
| 18 | 580xx-open | normal | linux74-nvidia-580xx-open | — | ❗ failed | 8 | 25 / 35 | 0 | 0 |  |
| 19 | 580xx-open | normal | linux75-nvidia-580xx-open | — | 🚫 not-built | 0 | 0 / 0 | 0 | 0 |  |
| 20 | 580xx-open | rt | 6.1.195-1-rt75-MANJARO | 580.196.11 | ⚠ warnings | 0 | 3 / 7 | 0 | 39186 |  |
| 21 | 580xx-open | rt | 6.12.122-1-rt27-MANJARO | 580.196.11 | ⚠ warnings | 0 | 25 / 35 | 0 | 13732 |  |
| 22 | 580xx-open | rt | 6.6.165-1-rt87-MANJARO | 580.196.11 | ⚠ warnings | 0 | 3 / 7 | 0 | 13808 |  |

## ❗ Failures — fix these first

Full error list in each build's `01-errors.txt`. Excerpt below.

### 580xx / normal / linux-next-nvidia-580xx — ?  (6 errors)

Path: `580xx/normal/linux-next-nvidia-580xx`

```
272: nvidia/nv.c:315:5: error: implicit declaration of function ‘rdmsr’; did you mean ‘rdmsrq’? [-Wimplicit-function-declaration]
277: make[4]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv.o] Error 1
279: make[3]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/Makefile:2256: .] Error 2
280: make[2]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/Makefile:248: __sub-make] Error 2
282: make[1]: *** [Makefile:248: __sub-make] Error 2
284: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / normal / linux-next-nvidia-580xx-open — ?  (11 errors)

Path: `580xx-open/normal/linux-next-nvidia-580xx-open`

```
1594: nvidia/nv.c:324:5: error: implicit declaration of function ‘rdmsr’; did you mean ‘rdmsrq’? [-Wimplicit-function-declaration]
1599: nvidia/nv-dmabuf.c:1848:15: error: implicit declaration of function ‘dma_buf_map_attachment’; did you mean ‘dma_buf_attach’? [-Wimplicit-function-declaration]
1603: nvidia/nv-dmabuf.c:1848:13: error: assignment to ‘struct sg_table *’ from ‘int’ makes pointer from integer without a cast [-Wint-conversion]
1606: make[5]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv.o] Error 1
1609: nvidia/nv-dmabuf.c:1924:5: error: implicit declaration of function ‘dma_buf_unmap_attachment’ [-Wimplicit-function-declaration]
1612: make[5]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv-dmabuf.o] Error 1
1613: make[4]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/Makefile:2256: .] Error 2
1614: make[3]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/Makefile:248: __sub-make] Error 2
1616: make[2]: *** [Makefile:248: __sub-make] Error 2
1618: make[1]: *** [Makefile:115: modules] Error 2
1620: make: *** [Makefile:59: modules] Error 2
```

### 580xx-open / normal / linux74-nvidia-580xx-open — ?  (8 errors)

Path: `580xx-open/normal/linux74-nvidia-580xx-open`

```
1802: nvidia-uvm/uvm_hmm.c:3974:29: error: ‘VM_SPECIAL’ undeclared (first use in this function)
1806: nvidia-uvm/uvm_hmm.c:3976:12: error: implicit declaration of function ‘is_vm_hugetlb_page’ [-Wimplicit-function-declaration]
1810: make[5]: *** [/usr/lib/modules/7.4.0-1-MANJARO/build/scripts/Makefile.build:290: nvidia-uvm/uvm_hmm.o] Error 1
1812: make[4]: *** [/usr/lib/modules/7.4.0-1-MANJARO/build/Makefile:2247: .] Error 2
1813: make[3]: *** [/usr/lib/modules/7.4.0-1-MANJARO/build/Makefile:248: __sub-make] Error 2
1815: make[2]: *** [Makefile:248: __sub-make] Error 2
1817: make[1]: *** [Makefile:115: modules] Error 2
1819: make: *** [Makefile:59: modules] Error 2
```

## 🔁 Cross-build warning signatures

Warnings appearing in **more than one build**. Fixing the top signature fixes the most builds at once.

### 🎯 Actionable (driver source)

| # | Builds | Hits | Signature | Branches |
|---|-------:|-----:|-----------|----------|
| 1 | 12 | 84 | `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]` | 580xx-open/normal, 580xx-open/rt, 580xx/normal, 580xx/rt |
| 2 | 10 | 30 | `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]` | 580xx-open/normal, 580xx-open/rt |
| 3 | 10 | 30 | `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]` | 580xx-open/normal, 580xx-open/rt |
| 4 | 9 | 9 | `warning: unused variable 'size' [-Wunused-variable]` | 580xx-open/normal, 580xx-open/rt |
| 5 | 5 | 5 | `warning: no previous prototype for 'libspdm_check_crypto_backend' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 6 | 5 | 5 | `warning: no previous prototype for 'libspdm_decode_base64' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 7 | 5 | 5 | `warning: no previous prototype for 'libspdm_ec_check_key' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 8 | 5 | 5 | `warning: no previous prototype for 'libspdm_ec_get_pub_key' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 9 | 5 | 5 | `warning: no previous prototype for 'libspdm_ec_set_pub_key' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 10 | 5 | 5 | `warning: no previous prototype for 'libspdm_encode_base64' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 11 | 5 | 5 | `warning: no previous prototype for 'libspdm_gen_x509_csr' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 12 | 5 | 5 | `warning: no previous prototype for 'libspdm_hkdf_sha256_extract_and_expand' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 13 | 5 | 5 | `warning: no previous prototype for 'libspdm_hkdf_sha384_extract_and_expand' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 14 | 5 | 5 | `warning: no previous prototype for 'libspdm_hkdf_sha512_extract_and_expand' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 15 | 5 | 5 | `warning: no previous prototype for 'libspdm_random_seed' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 16 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_construct_certificate' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 17 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_construct_certificate_stack' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 18 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_free' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 19 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_common_name' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 20 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_issuer_common_name' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 21 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_issuer_orgnization_name' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 22 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_organization_name' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 23 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_signature_algorithm' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 24 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_tbs_cert' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 25 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_stack_free' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 26 | 3 | 3 | `warning: ignoring return value of 'refcount_sub_and_test' declared with attribute 'warn_unused_result' [-Wunused-result]` | 580xx/normal |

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
