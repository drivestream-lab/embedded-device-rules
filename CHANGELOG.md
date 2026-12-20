# Changelog

All notable changes to `embedded-device-rules` are documented here.

---

## v0.3.0

### Summary

Close the constitution gaps against JPL C, Zephyr's public C subset, the
nine adapter points, caller-owned context, fail-closed tooling, and CI.

### Changes

- Expand `c-language.mdc` to the remaining checkable JPL / Zephyr / CERT rules
- Require caller-owned context and forbid core file-scope mutable state
- Treat `volatile` as not a substitute for synchronization
- Name the nine adapter points; port failures return errors
- Fail `make check` when clang-format or cppcheck is missing
- Unit tests cover context, settings, stop budget, and clock failure
- Boundary script rejects product names and licensed MISRA paste
- Add CI for the MDC boundary check

## v0.2.0

### Summary

Adopt the reviewed C craft subset: JPL / BARR-C / Zephyr / CERT rules in
our wording, named open tools, host sanitizers, MCU heap-off, ISR and
watchdog rules, and a MISRA C:2012 subset without pasting licensed text.

### Changes

- Sourcing principle and "where to start" in `code-guidelines-index.mdc`
- Expanded `c-language.mdc`, `c-tooling.mdc`, `static-memory.mdc`,
  `runtime-threads.mdc`, `inbound-validation.mdc`,
  `testing-verify-flows.mdc`, `embedded-device-adr.mdc`

## v0.1.0

### Summary

Initial constitution for static C device libraries — core vs ports vs profile
vs OEM binding, C17, static memory, build-time port selection, library
lifecycle, atomic persistence, credential references, and shared practice
names aligned with sibling packs (fail-fast, SDD, testing tiers).

### Changes

- Initial module set (see `code-guidelines-index.mdc`)
- MIT license, versioned submodule adoption pattern
- `scripts/check_mdc_boundary.sh` skill-catalog guard
