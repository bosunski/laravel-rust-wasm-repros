# Inertia SSR feature selection

Run from the repository root with Rust 1.99:

```sh
bash inertia-ssr/check.sh
```

```text
Base, Wasm: present
PR, Wasm: absent
PR, native: present
```

The script checks out the pinned Laravel revisions in a temporary directory. `present` means Cargo selected `inertia-laravel-rust`'s `ssr` feature, which pulls in the built-in HTTP SSR gateway. This checks dependency selection. See [PR #769](https://github.com/laravel/rust-framework/pull/769) for the compiler errors that prompted the change.
