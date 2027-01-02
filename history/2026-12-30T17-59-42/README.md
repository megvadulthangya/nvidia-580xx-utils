# Harvest Index — 2026-12-30 17:59:42 

## TL;DR

- **State:** ❗5 failed · 🔍0 suspicious · ⚠13 warnings · ✅4 clean · 🚫0 not-built
- **Action needed (30):**
    - 14 builds · 98 hits · `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]`
    - 11 builds · 4290 hits · `warning: variable 'aggregate_mask' set but not used [-Wunused-but-set-variable=]`
    - 11 builds · 33 hits · `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]`
    - … and 27 more (see `## 🔁 Cross-build warning signatures`)
- **Since last run (`2026-12-29T10-28-19`):** ✅0 resolved · 🆕2 new · 🔀0 status changes

## 📊 Changes since 2026-12-29T10-28-19

### ✅ Resolved signatures (0)

_None._

### 🆕 New signatures (2)

- `warning:   LD [M]  /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia-peermem.o`
- `warning: o  LD [M]  /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia-peermem.o`

### 🔀 Status changes (0)

_None._

### 📉 Changed hit counts (7)

- `warning: variable 'aggregate_mask' set but not used [-Wunused-but-set-variable=]` — 3900 → 4290 (+390)
- `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]` — 84 → 98 (+14)
- `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]` — 30 → 33 (+3)
- `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]` — 30 → 33 (+3)
- `warning: variable 'DIDT10Count' set but not used [-Wunused-but-set-variable=]` — 10 → 11 (+1)
- `warning: variable 'extDTDCount' set but not used [-Wunused-but-set-variable=]` — 10 → 11 (+1)
- `warning: variable 'i' set but not used [-Wunused-but-set-variable=]` — 10 → 11 (+1)

### ➕ New builds (2)

- `580xx-open/normal`: linux75-nvidia-580xx-open
- `580xx/normal`: linux75-nvidia-580xx


## Overview

- **Diag root:** `/build/sources`
- **Harvest:**   `/build/harvest`
- **Branches:**  580xx, 580xx-open
- **Builds:** 22 — ❗5 failed, 🔍0 suspicious, ⚠13 warn, ✅4 clean, 🚫0 not-built
- **Warning signatures:** 32 total — 30 actionable across multiple builds, 0 informational, 2 unique to one build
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
| 3 | 580xx | normal | 6.18.71-2-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 4 | 580xx | normal | 6.6.166-1-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 5 | 580xx | normal | 7.3.11-2-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 6 | 580xx | normal | 7.4.0-2-MANJARO | 580.196.11 | ⚠ warnings | 0 | 2 / 8 | 0 | 47487 |  |
| 7 | 580xx | normal | linux-next-nvidia-580xx | — | ❗ failed | 6 | 1 / 7 | 0 | 0 |  |
| 8 | 580xx | normal | linux75-nvidia-580xx | — | ❗ failed | 6 | 1 / 7 | 0 | 0 |  |
| 9 | 580xx | rt | 6.1.195-1-rt75-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 138003 |  |
| 10 | 580xx | rt | 6.12.122-1-rt27-MANJARO | 580.196.11 | ⚠ warnings | 0 | 1 / 7 | 0 | 47487 |  |
| 11 | 580xx | rt | 6.6.165-1-rt87-MANJARO | 580.196.11 | ✅ clean | 0 | 0 / 0 | 0 | 47487 |  |
| 12 | 580xx-open | normal | 6.1.196-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 8 / 401 | 0 | 38731 |  |
| 13 | 580xx-open | normal | 6.12.123-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 29 / 428 | 0 | 13774 |  |
| 14 | 580xx-open | normal | 6.18.71-2-MANJARO | 580.196.11 | ⚠ warnings | 0 | 29 / 428 | 0 | 13832 |  |
| 15 | 580xx-open | normal | 6.6.166-1-MANJARO | 580.196.11 | ⚠ warnings | 0 | 7 / 400 | 0 | 13808 |  |
| 16 | 580xx-open | normal | 7.3.11-2-MANJARO | 580.196.11 | ⚠ warnings | 0 | 29 / 428 | 0 | 13807 |  |
| 17 | 580xx-open | normal | linux-next-nvidia-580xx-open | — | ❗ failed | 11 | 7 / 406 | 0 | 0 |  |
| 18 | 580xx-open | normal | linux74-nvidia-580xx-open | — | ❗ failed | 8 | 29 / 428 | 0 | 0 |  |
| 19 | 580xx-open | normal | linux75-nvidia-580xx-open | — | ❗ failed | 11 | 7 / 406 | 0 | 0 |  |
| 20 | 580xx-open | rt | 6.1.195-1-rt75-MANJARO | 580.196.11 | ⚠ warnings | 0 | 7 / 400 | 0 | 39186 |  |
| 21 | 580xx-open | rt | 6.12.122-1-rt27-MANJARO | 580.196.11 | ⚠ warnings | 0 | 29 / 428 | 0 | 10381 |  |
| 22 | 580xx-open | rt | 6.6.165-1-rt87-MANJARO | 580.196.11 | ⚠ warnings | 0 | 8 / 401 | 0 | 13518 |  |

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
6392: nvidia/nv.c:324:5: error: implicit declaration of function ‘rdmsr’; did you mean ‘rdmsrq’? [-Wimplicit-function-declaration]
6396: make[5]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv.o] Error 1
6399: nvidia/nv-dmabuf.c:1848:15: error: implicit declaration of function ‘dma_buf_map_attachment’; did you mean ‘dma_buf_attach’? [-Wimplicit-function-declaration]
6403: nvidia/nv-dmabuf.c:1848:13: error: assignment to ‘struct sg_table *’ from ‘int’ makes pointer from integer without a cast [-Wint-conversion]
6407: nvidia/nv-dmabuf.c:1924:5: error: implicit declaration of function ‘dma_buf_unmap_attachment’ [-Wimplicit-function-declaration]
6410: make[5]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv-dmabuf.o] Error 1
6411: make[4]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/Makefile:2256: .] Error 2
6412: make[3]: *** [/usr/lib/modules/7.4.0-next-20261221-1-MANJARO/build/Makefile:248: __sub-make] Error 2
6414: make[2]: *** [Makefile:248: __sub-make] Error 2
6416: make[1]: *** [Makefile:115: modules] Error 2
6418: make: *** [Makefile:59: modules] Error 2
```

### 580xx-open / normal / linux74-nvidia-580xx-open — ?  (8 errors)

Path: `580xx-open/normal/linux74-nvidia-580xx-open`

```
6601: nvidia-uvm/uvm_hmm.c:3974:29: error: ‘VM_SPECIAL’ undeclared (first use in this function)
6605: nvidia-uvm/uvm_hmm.c:3976:12: error: implicit declaration of function ‘is_vm_hugetlb_page’ [-Wimplicit-function-declaration]
6608: make[5]: *** [/usr/lib/modules/7.4.0-2-MANJARO/build/scripts/Makefile.build:290: nvidia-uvm/uvm_hmm.o] Error 1
6610: make[4]: *** [/usr/lib/modules/7.4.0-2-MANJARO/build/Makefile:2247: .] Error 2
6611: make[3]: *** [/usr/lib/modules/7.4.0-2-MANJARO/build/Makefile:248: __sub-make] Error 2
6613: make[2]: *** [Makefile:248: __sub-make] Error 2
6615: make[1]: *** [Makefile:115: modules] Error 2
6617: make: *** [Makefile:59: modules] Error 2
```

### 580xx / normal / linux75-nvidia-580xx — ?  (6 errors)

Path: `580xx/normal/linux75-nvidia-580xx`

```
272: nvidia/nv.c:315:5: error: implicit declaration of function ‘rdmsr’; did you mean ‘rdmsrq’? [-Wimplicit-function-declaration]
277: make[4]: *** [/usr/lib/modules/7.5.0-rc0-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv.o] Error 1
279: make[3]: *** [/usr/lib/modules/7.5.0-rc0-1-MANJARO/build/Makefile:2256: .] Error 2
280: make[2]: *** [/usr/lib/modules/7.5.0-rc0-1-MANJARO/build/Makefile:248: __sub-make] Error 2
282: make[1]: *** [Makefile:248: __sub-make] Error 2
284: make: *** [Makefile:115: modules] Error 2
```

### 580xx-open / normal / linux75-nvidia-580xx-open — ?  (11 errors)

Path: `580xx-open/normal/linux75-nvidia-580xx-open`

```
6392: nvidia/nv.c:324:5: error: implicit declaration of function ‘rdmsr’; did you mean ‘rdmsrq’? [-Wimplicit-function-declaration]
6396: make[5]: *** [/usr/lib/modules/7.5.0-rc0-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv.o] Error 1
6399: nvidia/nv-dmabuf.c:1848:15: error: implicit declaration of function ‘dma_buf_map_attachment’; did you mean ‘dma_buf_attach’? [-Wimplicit-function-declaration]
6403: nvidia/nv-dmabuf.c:1848:13: error: assignment to ‘struct sg_table *’ from ‘int’ makes pointer from integer without a cast [-Wint-conversion]
6407: nvidia/nv-dmabuf.c:1924:5: error: implicit declaration of function ‘dma_buf_unmap_attachment’ [-Wimplicit-function-declaration]
6410: make[5]: *** [/usr/lib/modules/7.5.0-rc0-1-MANJARO/build/scripts/Makefile.build:303: nvidia/nv-dmabuf.o] Error 1
6411: make[4]: *** [/usr/lib/modules/7.5.0-rc0-1-MANJARO/build/Makefile:2256: .] Error 2
6412: make[3]: *** [/usr/lib/modules/7.5.0-rc0-1-MANJARO/build/Makefile:248: __sub-make] Error 2
6414: make[2]: *** [Makefile:248: __sub-make] Error 2
6416: make[1]: *** [Makefile:115: modules] Error 2
6418: make: *** [Makefile:59: modules] Error 2
```

## 🔁 Cross-build warning signatures

Warnings appearing in **more than one build**. Fixing the top signature fixes the most builds at once.

### 🎯 Actionable (driver source)

| # | Builds | Hits | Signature | Branches |
|---|-------:|-----:|-----------|----------|
| 1 | 14 | 98 | `warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]` | 580xx-open/normal, 580xx-open/rt, 580xx/normal, 580xx/rt |
| 2 | 11 | 4290 | `warning: variable 'aggregate_mask' set but not used [-Wunused-but-set-variable=]` | 580xx-open/normal, 580xx-open/rt |
| 3 | 11 | 33 | `warning: 'virtual bool DisplayPort::EvoMainLink::setFlushMode()' was hidden [-Woverloaded-virtual=]` | 580xx-open/normal, 580xx-open/rt |
| 4 | 11 | 33 | `warning: 'virtual void DisplayPort::EvoMainLink::clearFlushMode(unsigned int, bool)' was hidden [-Woverloaded-virtual=]` | 580xx-open/normal, 580xx-open/rt |
| 5 | 11 | 11 | `warning: variable 'DIDT10Count' set but not used [-Wunused-but-set-variable=]` | 580xx-open/normal, 580xx-open/rt |
| 6 | 11 | 11 | `warning: variable 'extDTDCount' set but not used [-Wunused-but-set-variable=]` | 580xx-open/normal, 580xx-open/rt |
| 7 | 11 | 11 | `warning: variable 'i' set but not used [-Wunused-but-set-variable=]` | 580xx-open/normal, 580xx-open/rt |
| 8 | 9 | 9 | `warning: unused variable 'size' [-Wunused-variable]` | 580xx-open/normal, 580xx-open/rt |
| 9 | 5 | 5 | `warning: no previous prototype for 'libspdm_check_crypto_backend' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 10 | 5 | 5 | `warning: no previous prototype for 'libspdm_decode_base64' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 11 | 5 | 5 | `warning: no previous prototype for 'libspdm_ec_check_key' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 12 | 5 | 5 | `warning: no previous prototype for 'libspdm_ec_get_pub_key' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 13 | 5 | 5 | `warning: no previous prototype for 'libspdm_ec_set_pub_key' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 14 | 5 | 5 | `warning: no previous prototype for 'libspdm_encode_base64' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 15 | 5 | 5 | `warning: no previous prototype for 'libspdm_gen_x509_csr' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 16 | 5 | 5 | `warning: no previous prototype for 'libspdm_hkdf_sha256_extract_and_expand' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 17 | 5 | 5 | `warning: no previous prototype for 'libspdm_hkdf_sha384_extract_and_expand' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 18 | 5 | 5 | `warning: no previous prototype for 'libspdm_hkdf_sha512_extract_and_expand' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 19 | 5 | 5 | `warning: no previous prototype for 'libspdm_random_seed' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 20 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_construct_certificate' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 21 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_construct_certificate_stack' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 22 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_free' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 23 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_common_name' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 24 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_issuer_common_name' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 25 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_issuer_orgnization_name' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 26 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_organization_name' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 27 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_signature_algorithm' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 28 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_get_tbs_cert' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 29 | 5 | 5 | `warning: no previous prototype for 'libspdm_x509_stack_free' [-Wmissing-prototypes]` | 580xx-open/normal, 580xx-open/rt |
| 30 | 3 | 3 | `warning: ignoring return value of 'refcount_sub_and_test' declared with attribute 'warn_unused_result' [-Wunused-result]` | 580xx/normal |

### ⚙️ Informational (build system / Makefile)

_None._

## 🧩 Unique to one build

Warnings in exactly **one** build. Usually kernel- or config-specific.

| Build | Hits | Signature |
|-------|-----:|-----------|
| 580xx-open/normal/6.1.196-1-MANJARO | 1 | `warning:   LD [M]  /build/sources/nvidia-580xx/normal-kernels/linux61-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia-peermem.o` |
| 580xx-open/rt/6.6.165-1-rt87-MANJARO | 1 | `warning: o  LD [M]  /build/sources/nvidia-580xx/rt-kernels/linux66-rt-nvidia-580xx-open/src/nvidia/580.196.11/build/kernel-open/nvidia-peermem.o` |

---
_End of index. Per-build detail files live in the harvest tree._
