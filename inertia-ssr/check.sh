#!/usr/bin/env bash
set -euo pipefail

checkout=$(mktemp -d)
trap 'rm -rf -- "$checkout"' EXIT

git init --quiet "$checkout"
git -C "$checkout" fetch --quiet --depth 2 https://github.com/bosunski/rust-framework.git \
    93b03c99d8c6f4f0174caccb0d7cb64c7cdc22f8

ssr_feature() {
    graph=$(cargo tree --locked -p laravel-rust --no-default-features \
        --features inertia -e features -i inertia-laravel-rust "$@") || return
    if printf '%s\n' "$graph" | grep -q 'inertia-laravel-rust feature "ssr"'; then
        echo present
    else
        echo absent
    fi
}

cd "$checkout"
git switch --quiet --detach abdcdee392f4ab827f102318965c7d58a727ff26
printf 'Base, Wasm: '; ssr_feature --target wasm32-unknown-unknown
git switch --quiet --detach 93b03c99d8c6f4f0174caccb0d7cb64c7cdc22f8
printf 'PR, Wasm: '; ssr_feature --target wasm32-unknown-unknown
printf 'PR, native: '; ssr_feature
