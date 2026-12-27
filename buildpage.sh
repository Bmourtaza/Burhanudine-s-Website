#!/bin/bash

function buildpage {
    local src="$1"
    local file
    local title
    local date

    file="$(basename "$src")"
    title=$(head -n 1 "$src")
    date=$(date "+%d/%m/%Y")

    sed "s~href=\"${file}\"~& class=\"current\"~g; s~{{TITLE}}~${title}~g" layout/before.html
    tail -n +2 "$src"
    sed "s~{{DATE}}~${date}~g" layout/after.html
}

if [[ "${1}" = "" ]]; then
    echo "Usage: ${0} PAGE" >&2
    exit 1
elif test ! -f "${1}"; then
    echo "${0}: error: ${1}: no such file" >&2
    exit 1
else
    buildpage "${1}"
fi
