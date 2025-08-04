#!/bin/bash

set -e

REPO_URL=""
ALL_ARGS=("$@")
FILTERED_ARGS=()

i=0
while [[ $i -lt ${#ALL_ARGS[@]} ]]; do
    if [[ "${ALL_ARGS[$i]}" == "--url" ]]; then
        REPO_URL="${ALL_ARGS[$((i+1))]}"
        i=$((i+2))
    else
        FILTERED_ARGS+=("${ALL_ARGS[$i]}")
        i=$((i+1))
    fi
done

if [[ -z "$REPO_URL" ]]; then
    echo "Error: --url argument is required"
    exit 1
fi

if [[ ${#FILTERED_ARGS[@]} -eq 0 ]] || [[ "${FILTERED_ARGS[0]}" != "semgrep" ]]; then
    echo "Error: First argument must be 'semgrep'"
    exit 1
fi

HAS_SUPPLY_CHAIN=false
for arg in "${FILTERED_ARGS[@]}"; do
    if [[ "$arg" == "--supply-chain" ]]; then
        HAS_SUPPLY_CHAIN=true
        break
    fi
done

if [[ "$HAS_SUPPLY_CHAIN" == false ]]; then
    echo "Adding --supply-chain to semgrep arguments"
    FILTERED_ARGS+=(--supply-chain)
fi

echo "Cloning repository: $REPO_URL"
git clone "$REPO_URL" /src

echo "Running: ${FILTERED_ARGS[@]}"
echo "Checking semgrep version..."
semgrep --version

cd /src
"${FILTERED_ARGS[@]}"