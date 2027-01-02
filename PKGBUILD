# Maintainer: Mark Wagie <mark at manjaro dot org>
# Contributor: Philip Mueller <philm@manjaro.org>
# Contributor: Vasiliy Stelmachenok <ventureo@cachyos.org>
# Contributor: Sven-Hendrik Haase <svenstaro@archlinux.org>
# Contributor: Peter Jung <ptr1337@archlinux.org>
# Contributor: James Rayner <iphitus@gmail.com>
# Contributor: Vasiliy Stelmachenok <ventureo@yandex.ru>
# Contributor: Thomas Baechler <thomas@archlinux.org>

# =============================================================================
# MPATCH – HORDOZHATÓ KÉZIKÖNYV A PKGBUILD-BEN
# =============================================================================
#
# MI ÉS MIÉRT
# -----------
# Az mpatch fuzzy patchelő: a patch hunks részeit hasonlósági algoritmussal
# illeszti, nem kizárólag sorszám vagy bájt-pontos kontextus alapján.
# Elavultabb patch-kontextusnál is segíthet, de a fuzzy illesztés kockázatos:
# rossz helyre is kerülhet módosítás. Ezért buildnél kötelező az --atomic.
#
# FELISMERT BEMENETI FORMÁTUMOK
# ----------------------------
# 1. Unified Diff             (--- a/... / +++ b/...)
# 2. Markdown diff blokk      (```diff ... ```)
# 3. Aider Search/Replace    (<<<<<<< SEARCH ... ======= ... >>>>>>> REPLACE)
# 4. Conflict Markers         (<<<< ==== >>>> – fájlútvonal nélkül)
#
# A jelen PKGBUILD patchfájljai Unified Diff formátumúak.
#
# FORMÁTUM-LIMITÁCIÓK
# -------------------
# Az mpatch nem alkalmazza az alábbiakat:
#   - Git rename/copy: "rename from" / "copy from"
#   - Git binary patch: "GIT binary patch"
#   - symlink/submodule módosítások
#   - context diff ("diff -c"); ezt unified diffre ("diff -u") kell alakítani
#
# Ezek nem fuzzy illesztési hibák. Ilyenkor a patch-et át kell írni vagy ki
# kell venni; a --fuzz-factor csökkentése/növelése nem oldja meg.
#
# FONTOS OPCIÓK
# -------------
# --fuzz-factor N
#   Hasonlósági küszöb 0.0–1.0 között. A tool alapértéke 0.7.
#   0.0: fuzzy illesztés kikapcsolva; az egzakt és whitespace-t toleráló
#        illesztés továbbra is működik. Nem bájt-pontos GNU patch mód.
#   0.5: laza, csak diagnosztikai célra.
#   0.7: alapértelmezett ajánlott érték.
#   0.9: szigorúbb illesztés.
#   1.0: gyakorlatilag tökéletes egyezés szükséges.
#
# -a / --atomic / --all-or-nothing
#   Egyetlen mpatch híváson belül minden-vagy-semmi írási garancia.
#   Buildnél kötelező: ha bármelyik hunk elbukik, az adott hívás nem ír
#   részleges módosítást a célfájlokba.
#   Az atomicitás és a fuzz-factor egymástól független beállítások.
#   A teljes patch-sorozat nem egyetlen tranzakció: a korábban sikeresen
#   alkalmazott külön patch-ek megmaradnak, ha egy későbbi patch elbukik.
#
# -R
#   A patch megfordítása (add <-> remove).
#
# --dry-run
#   Előnézet: nem írja át a fájlokat.
#
# -c / --clipboard
#   Vágólapról olvas; buildhez nem szükséges.
#
# - / stdin
#   Standard bemenetről olvas; buildhez nem szükséges.
#
# -v / --verbose
#   Ismételhető részletesség:
#     -v     info
#     -vv    debug
#     -vvv   trace
#     -vvvv  trace + debug riport
#
# -h / --help
#   Súgó.
#
# EXIT KÓDOK ÉS ÜRES PATCH
# ------------------------
# Siker: exit 0. Hiba: exit 1.
# Üres vagy nem felismert patch figyelmeztetéssel exit 0 értékkel is
# visszatérhet, ezért a _mpatch_apply külön ellenőrzi a fájl létezését
# és nem üres tartalmát.
#
# DEBUG WORKFLOW HIBA ESETÉN
# --------------------------
# A _mpatch_apply sikertelenség esetén automatikusan újrafuttatja a patchet
# -vvvv --dry-run módban, a kimenetet és a riportot ide mentve:
#   ${srcdir}/mpatch-debug/
#
# Elsőként mindig a formátum-limitációkat kell ellenőrizni:
#   grep -E 'rename from|copy from|GIT binary patch|^diff -c ' <patch>
# Csak ezután érdemes a fuzz-factort diagnosztikai célból lazítani.
#
# Hasznos kézi tesztelés a zárt kernelmodul forrásán:
#   mpatch --dry-run --fuzz-factor 0.7 \
#     ${srcdir}/<patch> ${srcdir}/${_pkg}/kernel/
#
# =============================================================================

pkgbase=nvidia-580xx-utils
pkgname=('nvidia-580xx-utils' 'opencl-nvidia-580xx' 'nvidia-580xx-dkms' 'nvidia-580xx-open-dkms' 'nvidia-580xx-settings' 'mhwd-nvidia-580xx')
pkgver=580.196.11
pkgrel=1
arch=('x86_64')
url="https://www.nvidia.com/"
license=('LicenseRef-NVIDIA-Driver-License-Agreement')
makedepends=('desktop-file-utils' 'nvidia-driver-assistant' 'mpatch-git')
options=('!strip')
_pkg="NVIDIA-Linux-x86_64-${pkgver}"
_pkg_open="NVIDIA-kernel-module-source-${pkgver}"

# =============================================================================
# MPATCH KONFIGURÁCIÓ
# =============================================================================

_mpatch_opts=(
    --atomic
)

_mpatch_debug_opts=(
    -vvvv
    --dry-run
)

_mpatch_debug_on_failure=1

source=(
        '99-ignore-abi.conf'
        'nvidia-drm-outputclass.conf'
        'nvidia-utils.sysusers'
        'nvidia.rules'
        'systemd-homed-override.conf'
        'systemd-suspend-override.conf'
        'nvidia-utils.conf'
        "https://us.download.nvidia.com/XFree86/Linux-x86_64/${pkgver}/${_pkg}.run"
        "https://download.nvidia.com/XFree86/NVIDIA-kernel-module-source/${_pkg_open}.tar.xz"
        '0001-Enable-atomic-kernel-modesetting-by-default.patch'
        '0002-Add-IBT-support.patch'
        'limit-vram-usage'
        'fix-hw-cursor-kde.patch'
        '0005-uvm-Guard-bottom-half-queue-flush-on-suspend.patch'
        'Fix-build-on-Linux-7.4.patch'
        'warning-aggregate-mask.patch'
        'fix-unused-edid-counters.patch'
        'fix-unused-nvkms-evo-assert-index.patch'
        'fix-nv-imp-defined-warning.patch'
        'linux74-uvm-vma-conftest.patch'
        'linux74-uvm-vma-kbuild.patch'
        'linux74-uvm-vma-predicates.patch'
        'linux-next-rdmsrq-conftest.patch'
        'linux-next-rdmsrq-kbuild.patch'
        'linux-next-rdmsrq-nv-c.patch'
        'linux-next-procfs-conftest.patch'
        'linux-next-procfs-kbuild.patch'
        'linux-next-pat-rdmsrq.patch'
        'linux-next-procfs-utils.patch'
        'linux-next-procfs.patch'
        'linux-next-procfs-caps.patch'
        'linux-next-dmabuf-sgt.patch'
        'linux-next-drm-connector-conftest.patch'
        'linux-next-drm-connector-kbuild.patch'
        'linux-next-drm-connector-create-state.patch'
        'linux-next-dma-fence-init-closed-conftest.patch'
        'linux-next-dma-fence-init-closed-kbuild.patch'
        'linux-next-dma-fence-init-closed-calls.patch'
        'linux-next-dma-fence-init-open-conftest.patch'
        'linux-next-dma-fence-init-open-kbuild.patch'
        'linux-next-dma-fence-init-open-calls.patch'
        'linux-next-procfs-release-noop.patch'
        'linux-next-nv-mmap-refcount-result.patch'
        'linux-next-libspdm-check-crypto-backend-prototype.patch'
        'linux-next-libspdm-extension-prototypes.patch'
        'linux-next-libspdm-rand-prototype-include.patch'
        'linux-next-libspdm-hkdf-prototype-include.patch'
        'linux-next-libspdm-ec-prototype-include.patch'
        'linux-next-libspdm-x509-warning-cleanup.patch'
        'linux-next-displayport-overloaded-virtual.patch'
        'series.resolved')
sha256sums=('f770d2741f01bc12cd7a48adb9c2ee9340724b90ef65fea793ed39f6c3e88266'
            'be99ff3def641bb900c2486cce96530394c5dc60548fc4642f19d3a4c784134d'
            'f77a5247a3ba63e9fad3a3b2822d0fcfa51e0f79b5a90bd79bf08ea34b64ab07'
            'e30714f9b473d810c28763d067e0b85c75f86f23618d968b49b9d1fced9a1dd6'
            'c5aa7b8abe69e72bfdc6b9ee8afbfd350bcc557e894558f2e6e4087fa9aa0dd8'
            '1d053c5078387021338cfc3a732bed61be1a20a549775573788e9134775c8149'
            'edf8418e3965e42f004583ec2c6fc1207f468aac4d064f6e7d1fa5f4020ee193'
            'ffc99e852d31cc0d01d246a35374c8ff18035b4adb328ead4cd06ef878dac57e'
            '9294efc38f0eda91b42cd226ecc7eab0f7ad6781970435592695f6b97dac031b'
            '163c57160cc1033020680f638b44ebd94b496152dcd8951e87d5077d4d5c2009'
            '40a520b34d55807e6fae54567f41f582235f1a4b22538795a38253ea9df9791d'
            'b14f7a65359c05c373ddfc750cd4cf086a48e815489d93ad5cbe1dbf84bf8f5a'
            'c1a1cf05dd12efd67858180461ad97a6ebe206b55b56df207854b322ce734613'
            'e5ed3b47e03065115b1dcb82f45b7f4f64fa7739570e563ceaf1338f5835c564'
            '44bf77b6575b6e4cd8a1736e477d897322c4d02c5fa95fc9937ddeaf29905532'
            '59ac82d7303add6fda622b1993c00e61459e603ec1a434b42f36b4c816d64291'
            '4224d61caea2b711e755a1de582dbf2d2867c8b41668971524cda86088d59b92'
            '2bf035274d99edbf9d7775e11d04dd5f5284028f9dd4fcfe334022dfc7a8ea53'
            '45e8e92071955995217d42568279838c7a6c8955721b4e3d64da9d3a1af81b9c'
            '17f62196b9d1f6dbb424e53a0edbadcf9d6be148792d1697f4aae8fafb9625f7'
            '9e7644b9808d3106cb108391c51b6f7be430d27e812099985b47de034a4999d3'
            '29712c5ae9b181ca183ae5cc3f2cd7234fbe0369d297c5426c45523eb686f10d'
            '3ef415114a560f27ac0d9574dd56ee202f142155543fa30a9f607cec55a33f60'
            '6f75d6079926ad05bf9d4e9c4df3510ade43539b7e0087537dd5761bf0a804f5'
            'efe48fd0217566b78ab7e41d5a836346aff6ce00f39a1cfefdd4927a9144e804'
            '1c625366ba28f6b363475753785bbafaaa1fe92a4cb751cdb9ab4637acd1a6d8'
            'b0c7b52ffadb3e5a615a1bd21e6935864561b89847e04033bf11b28460507141'
            '2e4bebc568f0a955110ba42aee48d288bd6cec341c4c4cf3fa5072d24e211218'
            '3f3a6192930ca9620edf91ffb879b253a8d931a0065d83ab04887aac13fb972d'
            '9c57369aba9830cddf79705db087fc03d3fc575fc5dbab792879056c8b7ed89e'
            '27e0f59e9bdbbdae078efc32da5a5b33086640c7008c845c67090a5237659529'
            'ef5e000f7952821213e260d3f510705a190d8a9e9bb4e9508ab6331665dfa4ca'
            '9c99278399d86ca588dcdfb2b7acf82e56f24c0a05916032cff838372893f70a'
            'e6aa04c61b398ad10dad3e9d84bd6372fd7fdf14b88fec67cf5180207e7510db'
            '31c9a0b78c6f42752b622a291b308cf3dec0a4d5bbda43a82dc93cd5b4efc175'
            'fde130472c25e0a4b23c397bbcb88985ad8bd1d25b6d68009d404e557b43f380'
            '56fdf3f30a870ea93fdcb43d9c84b1d06f9738a61fdb482751d0d989795aed71'
            '4f8255210730be6aa09aaa710435182f934bdb8929b4d48d9d0357a9c946bccc'
            'fde130472c25e0a4b23c397bbcb88985ad8bd1d25b6d68009d404e557b43f380'
            '56fdf3f30a870ea93fdcb43d9c84b1d06f9738a61fdb482751d0d989795aed71'
            '4f8255210730be6aa09aaa710435182f934bdb8929b4d48d9d0357a9c946bccc'
            '80afa4ef093e58c431de893f143af7c6ae907562909d3a54aeba4a9aaa1287d5'
            '9d334c540223fb7976b6e5c2bbfed6c9dad7d910da8237386caca0f005351a9d'
            '28f494673f761263bd4c780ded197f28359aedbb2287b3cbb4ab89a912e6b510'
            'bee2b0d67d6837e42aab7b34685db48a70ab88f73d50a18aa1ba62746767be14'
            '4d0706f04a30b2c78f2c2d0d869482e22e035f70f5a8f30dec5848a8e3e01cbd'
            'b33bc5aa34f06b2bcf69baf9e3e27d9a7292caebd696ada3ce119a3e45c65bfe'
            'f80221dedcf8bd494f6855cfa24d5efb6646266c3419376434ada6ec5c3546c0'
            'ab5edbe0d869a7752e6609459a790581c58e52c15d386b81b2ffc8fd3ffe4c96'
            '945196e7a250b1113a1f864eed5486eef8ace7f98d96567139629ad9cad7d1db'
            '10f2c8ddf40c6cbc065d5c18530f2142bbb1d1cf440c96c8505e44849e938b76')

# =============================================================================
# MPATCH WRAPPER
# =============================================================================

_mpatch_apply() {
    local _patchfile="$1"
    local _targetdir="$2"
    local _patchname
    local _rc

    _patchname=$(basename "$_patchfile")

    if [ ! -s "$_patchfile" ]; then
        echo "!!! HIBA: üres patchfájl: $_patchname" >&2
        return 1
    fi

    mpatch "${_mpatch_opts[@]}" "$_patchfile" "$_targetdir"
    _rc=$?

    if [ "$_rc" -eq 0 ]; then
        return 0
    fi

    echo "!!! mpatch FAILED (rc=$_rc): $_patchname" >&2

    if [ "${_mpatch_debug_on_failure}" = "1" ]; then
        local _dbgdir="${srcdir}/mpatch-debug"

        mkdir -p "$_dbgdir"

        (
            cd "$_targetdir" &&
            mpatch "${_mpatch_debug_opts[@]}" "$_patchfile" .
        ) > "$_dbgdir/${_patchname}.stdout" 2>&1 || true

        find "${_targetdir}" -maxdepth 1 \
            -name 'mpatch-debug-report-*.md' \
            -exec mv {} "$_dbgdir/${_patchname}.report.md" \
            2>/dev/null || true

        echo ">>> Debug riport: $_dbgdir/${_patchname}.report.md" >&2
    fi

    return "$_rc"
}

create_links() {
    # create soname links
    find "$pkgdir" -type f -name '*.so*' ! -path '*xorg/*' -print0 | while read -d $'\0' _lib; do
        _soname=$(dirname "${_lib}")/$(readelf -d "${_lib}" | grep -Po 'SONAME.*: \[\K[^]]*' || true)
        _base=$(echo ${_soname} | sed -r 's/(.*)\.so.*/\1.so/')
        [[ -e "${_soname}" ]] || ln -s $(basename "${_lib}") "${_soname}"
        [[ -e "${_base}" ]] || ln -s $(basename "${_soname}") "${_base}"
    done
}

prepare() {
    sh "${_pkg}.run" --extract-only
    cd "${_pkg}"
    bsdtar -xf nvidia-persistenced-init.tar.bz2

    # Apply the patch series from series.resolved.
    if [ ! -f "${srcdir}/series.resolved" ]; then
        echo "!!! HIBA: hiányzik a series.resolved"
        exit 1
    fi

    local -a _patches_to_apply=()
    local -a _patch_targets_to_apply=()
    local _line
    local _target
    local _patch
    local _extra
    local _targetdir
    local _patchfile
    local _n=0
    local _total
    local _i

    while IFS= read -r _line || [ -n "$_line" ]; do
        _line="${_line%$'\r'}"
        _line="${_line#"${_line%%[![:space:]]*}"}"
        _line="${_line%"${_line##*[![:space:]]}"}"

        [[ -z "$_line" || "$_line" == \#* ]] && continue

        IFS='|' read -r _target _patch _extra <<< "$_line"
        _target="${_target#"${_target%%[![:space:]]*}"}"
        _target="${_target%"${_target##*[![:space:]]}"}"
        _patch="${_patch#"${_patch%%[![:space:]]*}"}"
        _patch="${_patch%"${_patch##*[![:space:]]}"}"

        if [[ -z "$_target" || -z "$_patch" || -n "$_extra" ]]; then
            echo "!!! HIBA: hibás series.resolved sor: $_line"
            exit 1
        fi

        case "$_target" in
            closed-kernel)
                _targetdir="${srcdir}/${_pkg}/kernel"
                ;;
            open-kernel)
                _targetdir="${srcdir}/${_pkg_open}/kernel-open"
                ;;
            open-root)
                _targetdir="${srcdir}/${_pkg_open}"
                ;;
            *)
                echo "!!! HIBA: ismeretlen patch cél: $_target"
                exit 1
                ;;
        esac

        _patches_to_apply+=("$_patch")
        _patch_targets_to_apply+=("$_targetdir")
    done < "${srcdir}/series.resolved"

    _total=${#_patches_to_apply[@]}

    if [ "$_total" -eq 0 ]; then
        echo "!!! HIBA: a series.resolved nem tartalmaz aktív patchet"
        exit 1
    fi

    echo ">>> Kernel patch-sorozat alkalmazása mpatch-csel"
    echo ">>> Aktív patchek száma: $_total"
    echo ">>> Opciók: ${_mpatch_opts[*]}"

    for (( _i = 0; _i < _total; _i++ )); do
        _n=$((_n + 1))
        _patch="${_patches_to_apply[$_i]}"
        _targetdir="${_patch_targets_to_apply[$_i]}"
        _patchfile="${srcdir}/${_patch}"

        if [ ! -f "$_patchfile" ]; then
            echo "!!! HIBA: hiányzó patch: $_patchfile"
            exit 1
        fi

        if [ ! -s "$_patchfile" ]; then
            echo "!!! HIBA: üres patch: $_patch"
            exit 1
        fi

        if [ ! -d "$_targetdir" ]; then
            echo "!!! HIBA: hiányzó patch célkönyvtár: $_targetdir"
            exit 1
        fi

        printf '[%3d/%d] %s -> %s\n' "$_n" "$_total" "$_patch" "$_targetdir"

        _mpatch_apply "$_patchfile" "$_targetdir" || {
            echo "!!! PATCH FAILED: $_patch"
            exit 1
        }
    done

    echo ">>> Mind a $_n patch sikeresen alkalmazva."


    # Attempt to make builds reproducible
    sed -i "s/^NV_BUILD_HOST.*/NV_BUILD_HOST ?= manjaro/" "${srcdir}/${_pkg_open}/utils.mk"
    sed -i "s/^NV_BUILD_USER.*/NV_BUILD_USER ?= manjaro-builder/" "${srcdir}/${_pkg_open}/utils.mk"

    shopt -s globstar
    for conf in "${srcdir}"/**/dkms.conf; do
        sed -i "s/__VERSION_STRING/${pkgver}/" "$conf"
        sed -i 's/__JOBS/`nproc`/' "$conf"
        sed -i 's/__EXCLUDE_MODULES//' "$conf"
        sed -i 's/__DKMS_MODULES//' "$conf"
        sed -i 's/NV_EXCLUDE_BUILD_MODULES/IGNORE_PREEMPT_RT_PRESENCE=1 NV_EXCLUDE_BUILD_MODULES/' "$conf"
        sed -i '$i\
BUILT_MODULE_NAME[0]="nvidia"\
DEST_MODULE_LOCATION[0]="/kernel/drivers/video"\
BUILT_MODULE_NAME[1]="nvidia-uvm"\
DEST_MODULE_LOCATION[1]="/kernel/drivers/video"\
BUILT_MODULE_NAME[2]="nvidia-modeset"\
DEST_MODULE_LOCATION[2]="/kernel/drivers/video"\
BUILT_MODULE_NAME[3]="nvidia-drm"\
DEST_MODULE_LOCATION[3]="/kernel/drivers/video"\
BUILT_MODULE_NAME[4]="nvidia-peermem"\
DEST_MODULE_LOCATION[4]="/kernel/drivers/video"' "$conf"
    done
    shopt -u globstar

    # Additional parameters for open kernel modules
    cat <<EOF >>"${srcdir}/${_pkg_open}/kernel-open/dkms.conf"
BUILT_MODULE_LOCATION[0]="kernel-open"
BUILT_MODULE_LOCATION[1]="kernel-open"
BUILT_MODULE_LOCATION[2]="kernel-open"
BUILT_MODULE_LOCATION[3]="kernel-open"
BUILT_MODULE_LOCATION[4]="kernel-open"
EOF

    # nvidia-settings desktop file Exec & hardcoded icon
    desktop-file-edit --set-key=Exec --set-value=nvidia-settings \
      --set-icon=nvidia-settings nvidia-settings.desktop
}

package_opencl-nvidia-580xx() {
    pkgdesc="OpenCL implemention for NVIDIA 580xx"
    depends=('zlib')
    optdepends=('opencl-headers: headers necessary for OpenCL development')
    provides=("opencl-nvidia=${pkgver}" 'opencl-driver')
    conflicts=('opencl-nvidia' 'opencl-nvidia-570xx' 'opencl-nvidia-575xx')
    replaces=('opencl-nvidia-570xx' 'opencl-nvidia-575xx')

    cd "$_pkg"

    # OpenCL
    install -Dm644 nvidia.icd "${pkgdir}/etc/OpenCL/vendors/nvidia.icd"
    install -Dm755 "libnvidia-opencl.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-opencl.so.${pkgver}"

    create_links

    mkdir -p "${pkgdir}/usr/share/licenses"
    ln -s nvidia-utils "${pkgdir}/usr/share/licenses/opencl-nvidia"
}

package_nvidia-580xx-dkms() {
    pkgdesc="NVIDIA 580 kernel modules - module sources"
    depends=('dkms' "nvidia-utils=${pkgver}" 'libglvnd')
    provides=('NVIDIA-MODULE' "nvidia=${pkgver}")
    conflicts=('NVIDIA-MODULE' 'nvidia' 'nvidia-570xx-dkms' 'nvidia-575xx-dkms')
    replaces=('nvidia-570xx-dkms' 'nvidia-575xx-dkms')

    cd "${_pkg}"

    install -dm 755 "${pkgdir}/usr/src"
    cp -dr --no-preserve='ownership' kernel "${pkgdir}/usr/src/nvidia-${pkgver}"

    install -Dm644 "${srcdir}/${_pkg}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}

package_nvidia-580xx-utils() {
    pkgdesc="NVIDIA 580 drivers utilities"
    depends=('libglvnd' 'egl-wayland' 'egl-wayland2' 'egl-gbm' 'egl-x11')
    optdepends=(
        'nvidia-580xx-settings: configuration tool'
        'xorg-server: Xorg support'
        'xorg-server-devel: nvidia-xconfig'
        "opencl-nvidia=${pkgver}: OpenCL support"
    )
    provides=('vulkan-driver' 'opengl-driver' 'nvidia-libgl' "nvidia-utils=${pkgver}")
    conflicts=('nvidia-libgl' 'nvidia-570xx-utils' 'nvidia-575xx-utils')
    replaces=('nvidia-libgl' 'nvidia-570xx-utils' 'nvidia-575xx-utils')
    install="${pkgname}.install"

    cd "${_pkg}"

    # Check https://us.download.nvidia.com/XFree86/Linux-x86_64/${pkgver}/README/installedcomponents.html
    # or "${_pkg}/html/installedcomponents.html" for hints on what needs to be installed where.

    # X driver
    install -Dm755 nvidia_drv.so "${pkgdir}/usr/lib/xorg/modules/drivers/nvidia_drv.so"

    # Wayland/GBM
    mkdir -p "${pkgdir}/usr/lib/gbm"
    ln -sr "${pkgdir}/usr/lib/libnvidia-allocator.so.${pkgver}" "${pkgdir}/usr/lib/gbm/nvidia-drm_gbm.so"

    # firmware
    install -Dm644 -t "${pkgdir}/usr/lib/firmware/nvidia/${pkgver}/" firmware/*.bin

    # GLX extension module for X
    install -Dm755 "libglxserver_nvidia.so.${pkgver}" "${pkgdir}/usr/lib/nvidia/xorg/libglxserver_nvidia.so.${pkgver}"
    # Ensure that X finds glx
    ln -s "libglxserver_nvidia.so.${pkgver}" "${pkgdir}/usr/lib/nvidia/xorg/libglxserver_nvidia.so.1"
    ln -s "libglxserver_nvidia.so.${pkgver}" "${pkgdir}/usr/lib/nvidia/xorg/libglxserver_nvidia.so"

    install -Dm755 "libGLX_nvidia.so.${pkgver}" "${pkgdir}/usr/lib/libGLX_nvidia.so.${pkgver}"

    # OpenGL libraries
    install -Dm755 "libEGL_nvidia.so.${pkgver}" "${pkgdir}/usr/lib/libEGL_nvidia.so.${pkgver}"
    install -Dm755 "libGLESv1_CM_nvidia.so.${pkgver}" "${pkgdir}/usr/lib/libGLESv1_CM_nvidia.so.${pkgver}"
    install -Dm755 "libGLESv2_nvidia.so.${pkgver}" "${pkgdir}/usr/lib/libGLESv2_nvidia.so.${pkgver}"
    install -Dm644 "10_nvidia.json" "${pkgdir}/usr/share/glvnd/egl_vendor.d/10_nvidia.json"

    # OpenGL core library
    install -Dm755 "libnvidia-glcore.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-glcore.so.${pkgver}"
    install -Dm755 "libnvidia-eglcore.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-eglcore.so.${pkgver}"
    install -Dm755 "libnvidia-glsi.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-glsi.so.${pkgver}"

    # misc
    install -Dm755 "libnvidia-api.so.1" "${pkgdir}/usr/lib/libnvidia-api.so.1"
    install -Dm755 "libnvidia-fbc.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-fbc.so.${pkgver}"
    install -Dm755 "libnvidia-encode.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-encode.so.${pkgver}"
    install -Dm755 "libnvidia-cfg.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-cfg.so.${pkgver}"
    install -Dm755 "libnvidia-ml.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-ml.so.${pkgver}"
    install -Dm755 "libnvidia-glvkspirv.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-glvkspirv.so.${pkgver}"
    install -Dm755 "libnvidia-allocator.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-allocator.so.${pkgver}"
    install -Dm755 "libnvidia-gpucomp.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-gpucomp.so.${pkgver}"

    # Vulkan ICD
    install -Dm644 "nvidia_icd.json" "${pkgdir}/usr/share/vulkan/icd.d/nvidia_icd.json"
    install -Dm644 "nvidia_layers.json" "${pkgdir}/usr/share/vulkan/implicit_layer.d/nvidia_layers.json"

    # VulkanSC
    install -D -m755 nvidia-pcc -t "${pkgdir}/usr/bin"
    install -D -m755 "libnvidia-vksc-core.so.${pkgver}" -t "${pkgdir}/usr/lib"
    install -D -m644 nvidia_icd_vksc.json -t "${pkgdir}/usr/share/vulkansc/icd.d"

    # VDPAU
    install -Dm755 "libvdpau_nvidia.so.${pkgver}" "${pkgdir}/usr/lib/vdpau/libvdpau_nvidia.so.${pkgver}"

    # nvidia-tls library
    install -Dm755 "libnvidia-tls.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-tls.so.${pkgver}"

    # CUDA
    install -Dm755 "libcuda.so.${pkgver}" "${pkgdir}/usr/lib/libcuda.so.${pkgver}"
    install -Dm755 "libnvcuvid.so.${pkgver}" "${pkgdir}/usr/lib/libnvcuvid.so.${pkgver}"
    install -Dm755 "libcudadebugger.so.${pkgver}" "${pkgdir}/usr/lib/libcudadebugger.so.${pkgver}"

    # NVVM Compiler library loaded by the CUDA driver to do JIT link-time-optimization
    install -Dm644 "libnvidia-nvvm.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-nvvm.so.${pkgver}"
    install -Dm755 "libnvidia-nvvm70.so.4" "${pkgdir}/usr/lib/libnvidia-nvvm70.so.4"

    # PTX JIT Compiler (Parallel Thread Execution (PTX) is a pseudo-assembly language for CUDA)
    install -Dm755 "libnvidia-ptxjitcompiler.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-ptxjitcompiler.so.${pkgver}"

    # raytracing
    install -Dm755 "nvoptix.bin" "${pkgdir}/usr/share/nvidia/nvoptix.bin"
    install -Dm755 "libnvoptix.so.${pkgver}" "${pkgdir}/usr/lib/libnvoptix.so.${pkgver}"
    install -Dm755 "libnvidia-rtcore.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-rtcore.so.${pkgver}"

    # NGX
    install -Dm755 nvidia-ngx-updater "${pkgdir}/usr/bin/nvidia-ngx-updater"
    install -Dm755 "libnvidia-ngx.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-ngx.so.${pkgver}"
    install -Dm755 _nvngx.dll "${pkgdir}/usr/lib/nvidia/wine/_nvngx.dll"
    install -Dm755 nvngx.dll "${pkgdir}/usr/lib/nvidia/wine/nvngx.dll"
    install -Dm755 nvngx_dlssg.dll "${pkgdir}/usr/lib/nvidia/wine/nvngx_dlssg.dll"

    # Optical flow
    install -Dm755 "libnvidia-opticalflow.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-opticalflow.so.${pkgver}"

    # Cryptography library wrapper
    ls libnvidia-pkcs*
    ls *openssl*
    install -Dm755 "libnvidia-pkcs11.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-pkcs11.so.${pkgver}"
    install -Dm755 "libnvidia-pkcs11-openssl3.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-pkcs11-openssl3.so.${pkgver}"

    # Sandboxhelper
    install -Dm755 "libnvidia-sandboxutils.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-sandboxutils.so.${pkgver}"

    # Present Helper
    install -Dm755 "libnvidia-present.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-present.so.${pkgver}"

    # Debug
    install -Dm755 nvidia-debugdump "${pkgdir}/usr/bin/nvidia-debugdump"

    # nvidia-xconfig
    install -Dm755 nvidia-xconfig "${pkgdir}/usr/bin/nvidia-xconfig"
    install -Dm644 nvidia-xconfig.1.gz "${pkgdir}/usr/share/man/man1/nvidia-xconfig.1.gz"

    # nvidia-bug-report
    install -Dm755 nvidia-bug-report.sh "${pkgdir}/usr/bin/nvidia-bug-report.sh"

    # nvidia-smi
    install -Dm755 nvidia-smi "${pkgdir}/usr/bin/nvidia-smi"
    install -Dm644 nvidia-smi.1.gz "${pkgdir}/usr/share/man/man1/nvidia-smi.1.gz"

    # nvidia-cuda-mps
    install -Dm755 nvidia-cuda-mps-server "${pkgdir}/usr/bin/nvidia-cuda-mps-server"
    install -Dm755 nvidia-cuda-mps-control "${pkgdir}/usr/bin/nvidia-cuda-mps-control"
    install -Dm644 nvidia-cuda-mps-control.1.gz "${pkgdir}/usr/share/man/man1/nvidia-cuda-mps-control.1.gz"

    # nvidia-modprobe
    # This should be removed if nvidia fixed their uvm module!
    install -Dm4755 nvidia-modprobe "${pkgdir}/usr/bin/nvidia-modprobe"
    install -Dm644 nvidia-modprobe.1.gz "${pkgdir}/usr/share/man/man1/nvidia-modprobe.1.gz"

    # nvidia-persistenced
    install -Dm755 nvidia-persistenced "${pkgdir}/usr/bin/nvidia-persistenced"
    install -Dm644 nvidia-persistenced.1.gz "${pkgdir}/usr/share/man/man1/nvidia-persistenced.1.gz"
    install -Dm644 nvidia-persistenced-init/systemd/nvidia-persistenced.service.template "${pkgdir}/usr/lib/systemd/system/nvidia-persistenced.service"
    sed -i 's/__USER__/nvidia-persistenced/' "${pkgdir}/usr/lib/systemd/system/nvidia-persistenced.service"

    # application profiles
    install -Dm644 "nvidia-application-profiles-${pkgver}-rc" "${pkgdir}/usr/share/nvidia/nvidia-application-profiles-${pkgver}-rc"
    install -Dm644 "nvidia-application-profiles-${pkgver}-key-documentation" "${pkgdir}/usr/share/nvidia/nvidia-application-profiles-${pkgver}-key-documentation"
    # Application profiles to fix vram usage for electron applications
    install -Dm644 "$srcdir"/limit-vram-usage "${pkgdir}/etc/nvidia/nvidia-application-profiles-rc.d/limit-vram-usage"

    install -Dm644 LICENSE "${pkgdir}/usr/share/licenses/nvidia-utils/LICENSE"
    install -Dm644 README.txt "${pkgdir}/usr/share/doc/nvidia/README"
    install -Dm644 NVIDIA_Changelog "${pkgdir}/usr/share/doc/nvidia/NVIDIA_Changelog"
    cp -r html "${pkgdir}/usr/share/doc/nvidia/"
    ln -s nvidia "${pkgdir}/usr/share/doc/nvidia-utils"

    # new power management support
    install -Dm644 systemd/system/*.service -t "${pkgdir}/usr/lib/systemd/system"
    install -Dm755 systemd/system-sleep/nvidia "${pkgdir}/usr/lib/systemd/system-sleep/nvidia"
    install -Dm755 systemd/nvidia-sleep.sh "${pkgdir}/usr/bin/nvidia-sleep.sh"
    install -Dm755 nvidia-powerd "${pkgdir}/usr/bin/nvidia-powerd"
    install -Dm644 nvidia-dbus.conf "${pkgdir}/usr/share/dbus-1/system.d/nvidia-dbus.conf"
    install -Dm644 "${srcdir}/systemd-homed-override.conf" "${pkgdir}/usr/lib/systemd/system/systemd-homed.service.d/10-nvidia-no-freeze-session.conf"
    install -Dm644 "${srcdir}/systemd-suspend-override.conf" "${pkgdir}/usr/lib/systemd/system/systemd-suspend.service.d/10-nvidia-no-freeze-session.conf"
    install -Dm644 "${srcdir}/systemd-suspend-override.conf" "${pkgdir}/usr/lib/systemd/system/systemd-suspend-then-hibernate.service.d/10-nvidia-no-freeze-session.conf"
    install -Dm644 "${srcdir}/systemd-suspend-override.conf" "${pkgdir}/usr/lib/systemd/system/systemd-hibernate.service.d/10-nvidia-no-freeze-session.conf"
    install -Dm644 "${srcdir}/systemd-suspend-override.conf" "${pkgdir}/usr/lib/systemd/system/systemd-hybrid-sleep.service.d/10-nvidia-no-freeze-session.conf"

    # distro specific files must be installed in /usr/share/X11/xorg.conf.d
    install -Dm644 "${srcdir}/nvidia-drm-outputclass.conf" "${pkgdir}/usr/share/X11/xorg.conf.d/10-nvidia-drm-outputclass.conf"

    # xorg-server 26.1.0: Ignore ABI version until NVIDIA rebuilds driver on new ABI version
    install -Dm644 "${srcdir}/99-ignore-abi.conf" "${pkgdir}/etc/X11/xorg.conf.d/99-ignore-abi.conf"

    install -Dm644 "${srcdir}/nvidia-utils.sysusers" "${pkgdir}/usr/lib/sysusers.d/$pkgname.conf"

    install -Dm644 "${srcdir}/nvidia.rules" "$pkgdir"/usr/lib/udev/rules.d/60-nvidia.rules

    # Blacklist nouveau and nova
    # Enable PreserveVideoMemoryAllocations and TemporaryFilePath
    # Fixes Wayland Sleep, when restoring the session
    install -Dm644 "${srcdir}/nvidia-utils.conf" "${pkgdir}/usr/lib/modprobe.d/nvidia-utils.conf"

    # Lists NVIDIA driver files for container runtimes like nvidia-container-toolkit
    install -Dm644 sandboxutils-filelist.json "${pkgdir}/usr/share/nvidia/files.d/sandboxutils-filelist.json"

    create_links
}

package_nvidia-580xx-open-dkms() {
  pkgdesc="NVIDIA 580 open kernel modules - module sources"
  depends+=('dkms' "nvidia-utils=${pkgver}" 'libglvnd')
  license=('MIT AND GPL-2.0-only')
  provides=('nvidia-open' 'NVIDIA-MODULE')
  conflicts=('nvidia-open' 'NVIDIA-MODULE' 'nvidia-570xx-open-dkms' 'nvidia-575xx-open-dkms')
  replaces=('nvidia-570xx-open-dkms' 'nvidia-575xx-open-dkms')

  install -dm 755 "${pkgdir}/usr/src"
  cp -dr --no-preserve='ownership' "${srcdir}/${_pkg_open}" "${pkgdir}/usr/src/nvidia-$pkgver"
  mv "${pkgdir}/usr/src/nvidia-$pkgver/kernel-open/dkms.conf" "${pkgdir}/usr/src/nvidia-$pkgver/dkms.conf"

  install -Dm644 "${srcdir}/${_pkg_open}/COPYING" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}

package_nvidia-580xx-settings() {
    pkgdesc="Tool for configuring the NVIDIA 580 graphics driver"
    depends=('nvidia-580xx-utils' 'gtk3')

    cd "$_pkg"

    install -Dm755 "nvidia-settings" "${pkgdir}/usr/bin/nvidia-settings"
    install -Dm644 "nvidia-settings.1.gz" "${pkgdir}/usr/share/man/man1/nvidia-settings.1.gz"
    install -Dm644 "nvidia-settings.png" "${pkgdir}/usr/share/pixmaps/nvidia-settings.png"
    install -Dm644 "nvidia-settings.desktop" "${pkgdir}/usr/share/applications/nvidia-settings.desktop"
    install -Dm755 "libnvidia-gtk3.so.${pkgver}"  "${pkgdir}/usr/lib/libnvidia-gtk3.so.${pkgver}"
    install -Dm755 "libnvidia-wayland-client.so.${pkgver}" "${pkgdir}/usr/lib/libnvidia-wayland-client.so.${pkgver}"

    install -Dm644 LICENSE "${pkgdir}/usr/share/licenses/nvidia-settings/LICENSE"
}

package_mhwd-nvidia-580xx() {
    pkgdesc="MHWD module-ids for nvidia ${pkgver}"
    arch=('any')
    depends=('mhwd')
    conflicts=('mhwd-nvidia-570xx' 'mhwd-nvidia-575xx')
    replaces=('mhwd-nvidia-570xx' 'mhwd-nvidia-575xx')

    install -d "$pkgdir/var/lib/mhwd/ids/pci/"

    nvidia-driver-assistant --generate-ids 580 \
        > "${pkgdir}/var/lib/mhwd/ids/pci/nvidia-580xx.ids"
}
