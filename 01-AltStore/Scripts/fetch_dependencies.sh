#!/usr/bin/env bash
set -euo pipefail

# Idempotently fetches the 6 upstream AltStore git submodules pinned at their
# exact upstream commits into Dependencies/<name> for CI and local Xcode builds.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
DEPS_DIR="${ROOT_DIR}/Dependencies"

fetch_pinned_repo() {
    local name="$1"
    local url="$2"
    local commit="$3"
    local target="${DEPS_DIR}/${name}"

    if [[ -d "${target}/.git" ]]; then
        local current
        current="$(git -C "${target}" rev-parse HEAD 2>/dev/null || true)"
        if [[ "${current}" == "${commit}" ]]; then
            echo "[OK] ${name} already at pinned commit ${commit}"
            return 0
        fi
        echo "[UPDATE] ${name}: fetching pinned commit ${commit}..."
        git -C "${target}" fetch --depth 1 origin "${commit}" 2>/dev/null || git -C "${target}" fetch origin
        git -C "${target}" checkout --detach "${commit}"
        if [[ -f "${target}/.gitmodules" ]]; then
            git -C "${target}" submodule update --init --recursive --depth 1 || git -C "${target}" submodule update --init --recursive
        fi
        echo "[OK] ${name} updated to ${commit}"
        return 0
    fi

    # Skip if directory is already populated with non-git source files
    if [[ -d "${target}" ]] && [[ -n "$(ls -A "${target}" 2>/dev/null)" ]]; then
        echo "[SKIP] ${name} is already populated at ${target}"
        return 0
    fi

    echo "[FETCH] ${name} @ ${commit} from ${url}..."
    mkdir -p "${target}"
    git -C "${target}" init -q
    git -C "${target}" remote add origin "${url}"
    if git -C "${target}" fetch --depth 1 origin "${commit}" 2>/dev/null; then
        git -C "${target}" checkout -q --detach FETCH_HEAD
    else
        echo "[FALLBACK] Full clone fetch for ${name}..."
        git -C "${target}" fetch origin
        git -C "${target}" checkout -q --detach "${commit}"
    fi

    if [[ -f "${target}/.gitmodules" ]]; then
        git -C "${target}" submodule update --init --recursive --depth 1 || git -C "${target}" submodule update --init --recursive
    fi

    echo "[OK] ${name} checked out at ${commit}"
}

mkdir -p "${DEPS_DIR}"

fetch_pinned_repo "Roxas" "https://github.com/rileytestut/Roxas.git" "0c7d89f6314b7e3a5de9dd5a75457818f11b8f33"
fetch_pinned_repo "AltSign" "https://github.com/rileytestut/AltSign.git" "790b9ccdaf2cec831689395c527e80f1f2838041"
fetch_pinned_repo "MarkdownAttributedString" "https://github.com/chockenberry/MarkdownAttributedString.git" "ec0d1eff57133f2a56ec1d0260be6d3f725f4e77"
fetch_pinned_repo "libimobiledevice" "https://github.com/rileytestut/libimobiledevice.git" "9b98387dd8c78a3db388f10d0ac9bf980bbab777"
fetch_pinned_repo "libplist" "https://github.com/libimobiledevice/libplist.git" "17546f53ac1377b0d4f45a800aaec7366ba5b6a0"
fetch_pinned_repo "libusbmuxd" "https://github.com/libimobiledevice/libusbmuxd.git" "8b82ef166eb2ac12bc5228cf06a883ec86d520ca"

echo "All 6 AltStore dependencies are ready in ${DEPS_DIR}."
