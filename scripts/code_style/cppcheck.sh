#!/bin/bash
set -e
CODE_STYLE_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
SCRIPTS_DIR="$(dirname "$CODE_STYLE_DIR")"
REPO_DIR="$(dirname "$SCRIPTS_DIR")"

# Cppcheck 2.13+ limits branch analysis at the default check level.
level=()
if cppcheck --help | grep -q -- '--check-level'; then
    level=(--check-level=exhaustive)
fi

cppcheck "${level[@]}" --enable=all \
         --inconclusive \
         --error-exitcode=1 \
         --std=c11 \
         --suppress=missingIncludeSystem \
         --suppress=unusedFunction \
         -I ${REPO_DIR}/include/libparams \
         -I ${REPO_DIR}/platform_specific/ubuntu/ \
         ${REPO_DIR}/src/
