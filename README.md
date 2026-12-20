# embedded-device-rules

**Open constitution for static C device libraries** — shared Cursor agent
rules (`.mdc`) for MCU-class and host-simulated firmware libraries: core
purity, build-time ports, static memory, and power-loss-safe persistence.

Rules describe **how to code**. They do **not** contain product requirements,
product names, cloud topic catalogs, OEM facades, or RAM budget numbers —
those live in each consumer repo under `docs/specification/`.

Shared practices (fail-fast, SDD, testing tiers, logging hygiene) follow
naming from sibling packs. C and RTOS idioms are craft detail inside those
topics.

| | |
|---|---|
| **License** | [MIT](LICENSE) |
| **Version** | see [`VERSION`](VERSION) (currently **0.3.0**) · [CHANGELOG](CHANGELOG.md) |
| **Mount path** | `.cursor/rules/` (git submodule) |
| **Scaffold** | [`embedded-device-foundation`](https://github.com/drivestream-lab/embedded-device-foundation) |

**Scope boundary:** static **C device library** chassis. **Not** for Rust
device daemons, Python edge agents, or cloud services.

---

## Layout

```text
embedded-device-rules/
  VERSION
  README.md
  CHANGELOG.md
  code-guidelines-index.mdc
  architecture.mdc
  c-language.mdc
  c-tooling.mdc
  static-memory.mdc
  runtime-threads.mdc
  bounded-queues.mdc
  port-interfaces.mdc
  build-selection.mdc
  process-lifecycle.mdc
  settings.mdc
  persistence.mdc
  store-and-forward.mdc
  cloud-profile.mdc
  credential-reference.mdc
  inbound-validation.mdc
  diagnostics.mdc
  clocks.mdc
  extension-api.mdc
  ip-boundary.mdc
  fail-fast.mdc
  logging-observability.mdc
  testing-verify-flows.mdc
  spec-driven-development.mdc
  embedded-device-adr.mdc
  scripts/check_mdc_boundary.sh
```

---

## Adoption

```bash
rm -rf .cursor/rules
git submodule add https://github.com/drivestream-lab/embedded-device-rules.git .cursor/rules
cd .cursor/rules && git checkout v0.3.0 && cd ../..
git add .gitmodules .cursor/rules
git commit -m "Add embedded-device Cursor rules at .cursor/rules (v0.3.0)"
```

---

## Related repositories

| Repo | Role |
|------|------|
| `embedded-device-foundation` | Cookiecutter for a static C device library |
| `rust-device-rules` | Rust device daemon craft — do **not** mount here |
| `edge-agent-rules` | Python Edge Agent craft — do **not** mount here |

---

## License

MIT — see [LICENSE](LICENSE).
