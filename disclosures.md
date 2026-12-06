---
layout: default
title: Disclosures
permalink: /disclosures/
description: Security vulnerabilities and memory-safety bugs disclosed by Marius Momeu and fixed upstream, including CVEs in Wazuh and FFmpeg and undefined behavior in Rust crates such as rust-openssl, rusqlite, mlua and git2-rs.
---

<h1 class="page-title">Disclosures</h1>
<p class="lede">Vulnerabilities and memory-safety bugs I reported that have since been
fixed upstream. Another 64 reports are still under disclosure. Most of the Rust findings come from audits with
<a href="https://github.com/crustify-rs/crustify">Crustify</a>. </p>

<div class="prose" markdown="1">

## CVEs

**[FFmpeg](https://github.com/FFmpeg/FFmpeg)**

- CVE-2026-52168 (pending): heap overflow in `filter_frame` of `vf_kerndeint` ([fix](https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/23000))
- CVE-2026-52169 (pending): heap overflow in `draw_block_rectangle` of `vf_codecview` ([fix](https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/22996))
- CVE-2026-52170 (pending): integer overflow in the ADPCM N64 decoder ([fix](https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/22999))
- CVE-2026-52171 (pending): integer overflow in `ff_pcm_read_seek` ([fix](https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/22999))
- CVE-2026-52172 (pending): integer overflow in `xwma_read_header` ([fix](https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/22999))
- CVE-2026-52173 (pending): missing error return in `decode_init` of the RALF decoder ([fix](https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/22997))

**[Wazuh](https://github.com/wazuh/wazuh)**

- [CVE-2026-41499](https://github.com/wazuh/wazuh/security/advisories/GHSA-qvqj-p8mm-r7h3): heap buffer underflows in `parse_uname_string()`
- [CVE-2026-26204](https://github.com/wazuh/wazuh/security/advisories/GHSA-j4c7-hwjw-8857): heap buffer underflow in `GetAlertData()`

## Bugs fixed upstream

**[rust-openssl](https://github.com/rust-openssl/rust-openssl)**

- Out-of-bounds write in `PkeyCtxRef::verify_recover` ([#2671](https://github.com/rust-openssl/rust-openssl/issues/2671), [fix](https://github.com/rust-openssl/rust-openssl/pull/2702))
- Aliasing violation in `aes::wrap_key` and `aes::unwrap_key` ([#2672](https://github.com/rust-openssl/rust-openssl/issues/2672), [fix](https://github.com/rust-openssl/rust-openssl/pull/2721))
- Aliasing violation in `SslStream::read_early_data` ([#2672](https://github.com/rust-openssl/rust-openssl/issues/2672), [fix](https://github.com/rust-openssl/rust-openssl/pull/2721))
- Use-after-free in `X509StoreContextRef::verify_cert` and `current_cert` ([#2680](https://github.com/rust-openssl/rust-openssl/issues/2680), [fix](https://github.com/rust-openssl/rust-openssl/pull/2703))
- NULL pointer dereference in `DsaRef::p` ([#2681](https://github.com/rust-openssl/rust-openssl/issues/2681), [fix](https://github.com/rust-openssl/rust-openssl/pull/2688))
- Out-of-bounds write in `cipher_update` ([#2682](https://github.com/rust-openssl/rust-openssl/issues/2682), [fix](https://github.com/rust-openssl/rust-openssl/pull/2704))

**[rusqlite](https://github.com/rusqlite/rusqlite)**

- Use-after-free in `trace_v2`, `busy_handler` and the hook callbacks ([fix](https://github.com/rusqlite/rusqlite/pull/1899))
- Data race in `create_aggregate_function` and `create_window_function` ([fix](https://github.com/rusqlite/rusqlite/pull/1898))
- Use-after-free in `Connection::column_metadata` ([#1950](https://github.com/rusqlite/rusqlite/issues/1950), [fix](https://github.com/rusqlite/rusqlite/pull/1960))
- Use-after-free in `vtab::InValues` ([#1951](https://github.com/rusqlite/rusqlite/issues/1951), [fix](https://github.com/rusqlite/rusqlite/pull/1958))
- Use-after-free in `ChangesetIter::start_strm` ([#1954](https://github.com/rusqlite/rusqlite/issues/1954), [fix](https://github.com/rusqlite/rusqlite/pull/1959))
- NULL pointer dereference in `Statement::clear_bindings` ([#1955](https://github.com/rusqlite/rusqlite/issues/1955), [fix](https://github.com/rusqlite/rusqlite/pull/1956))
- Type confusion in `Context::set_aux` ([#1994](https://github.com/rusqlite/rusqlite/issues/1994), [fix](https://github.com/rusqlite/rusqlite/pull/1997))

**[git2-rs](https://github.com/rust-lang/git2-rs)**

- Data race in `Diff` ([#1333](https://github.com/rust-lang/git2-rs/issues/1333), [fix](https://github.com/rust-lang/git2-rs/pull/1342))
- NULL function-pointer call in `OdbWriter::finalize` ([#1337](https://github.com/rust-lang/git2-rs/issues/1337), [fix](https://github.com/rust-lang/git2-rs/pull/1345))
- Use-after-free in `Repository::set_namespace` ([#1330](https://github.com/rust-lang/git2-rs/issues/1330), [fix](https://github.com/rust-lang/git2-rs/pull/1343))
- Use-after-free in `Repository::set_workdir` ([#1330](https://github.com/rust-lang/git2-rs/issues/1330), [fix](https://github.com/rust-lang/git2-rs/pull/1344))
- Lost error in transport factory `connect` ([#1341](https://github.com/rust-lang/git2-rs/issues/1341), [fix](https://github.com/rust-lang/git2-rs/pull/1349))

**[aws-lc-rs](https://github.com/aws/aws-lc-rs)**

- Missing key validation in `PublicKeyComponents` ([#1299](https://github.com/aws/aws-lc-rs/issues/1299), [fix](https://github.com/aws/aws-lc-rs/pull/1302))
- Weak-key check bypass in single DES ([#1300](https://github.com/aws/aws-lc-rs/issues/1300), [fix](https://github.com/aws/aws-lc-rs/pull/1303))
- Uninitialized read in `SymmetricCipherKey::aes` ([#1326](https://github.com/aws/aws-lc-rs/issues/1326), [fix](https://github.com/aws/aws-lc-rs/pull/1337))

**[rusty_v8](https://github.com/denoland/rusty_v8)**

- Out-of-bounds write in `String::write_v2` ([#2102](https://github.com/denoland/rusty_v8/issues/2102), [fix](https://github.com/denoland/rusty_v8/pull/2115))

**[zstd-rs](https://github.com/gyscos/zstd-rs)**

- Use-after-free in the block API ([#415](https://github.com/gyscos/zstd-rs/issues/415), [fix](https://github.com/gyscos/zstd-rs/pull/417))
- Out-of-bounds write in `NoOp::run` ([#416](https://github.com/gyscos/zstd-rs/issues/416), [fix](https://github.com/gyscos/zstd-rs/pull/417))

**[mlua](https://github.com/mlua-rs/mlua)**

- Use-after-free in `collect_userdata` ([#755](https://github.com/mlua-rs/mlua/issues/755), [fix](https://github.com/mlua-rs/mlua/commit/8400f85902))
- Use-after-free in `AnyUserData::destroy` ([#756](https://github.com/mlua-rs/mlua/issues/756), [fix](https://github.com/mlua-rs/mlua/commit/276db4d890))
- Out-of-bounds access in `Thread::resume` ([#758](https://github.com/mlua-rs/mlua/issues/758), [fix](https://github.com/mlua-rs/mlua/commit/1bda8eb38e))
- Use-after-free of a closed `Lua` during `lua_close` ([#759](https://github.com/mlua-rs/mlua/issues/759), [fix](https://github.com/mlua-rs/mlua/commit/e146588e32))
- Aliasing violation in `UserDataRef` ([#760](https://github.com/mlua-rs/mlua/issues/760), [fix](https://github.com/mlua-rs/mlua/commit/682fb4cd60))
- Unsound main-thread resume in `Thread::resume` ([#761](https://github.com/mlua-rs/mlua/issues/761), [fix](https://github.com/mlua-rs/mlua/commit/fbbd1ea3d4))
- Panic unwinding across FFI in `Lua::exec_raw` ([#762](https://github.com/mlua-rs/mlua/issues/762), [fix](https://github.com/mlua-rs/mlua/commit/064d210cd5))
- Use-after-free in `UserDataRef::drop` ([#763](https://github.com/mlua-rs/mlua/issues/763), [fix](https://github.com/mlua-rs/mlua/commit/682fb4cd60))
- Type confusion in `create_userdata` ([#764](https://github.com/mlua-rs/mlua/issues/764), [fix](https://github.com/mlua-rs/mlua/commit/c15d1f73cc))
- Aliasing violation in `Scope` teardown ([#765](https://github.com/mlua-rs/mlua/issues/765), [fix](https://github.com/mlua-rs/mlua/commit/e4699f2f9e))

</div>
