# Laravel Rust Wasm reproductions

Two local reproductions for Laravel Rust on `wasm32-unknown-unknown`. Both use Rust 1.99. The clock reproduction also uses Node.js 24 and `worker-build` 0.9.0. Neither needs a Cloudflare account.

- [Portable clocks](wasm-clocks/README.md) reproduces the standard-library clock panic in workerd and tests the replacement from [Laravel Rust PR #766](https://github.com/laravel/rust-framework/pull/766).
- [Inertia SSR](inertia-ssr/README.md) compares Cargo's native SSR gateway feature before and after [Laravel Rust PR #769](https://github.com/laravel/rust-framework/pull/769), with a native-target check.
