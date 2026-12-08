---
# qou-rmkn
$schema: bean/1.0.0
title: Deriving persistent internal loop current I^2 & higher colour-slot k >= 2 amplification via spectral transforms & q-averaged activated eigenvalues
status: completed
type: task
priority: high
created_at: 2026-12-01T22:32:53Z
updated_at: 2026-12-02T06:10:59Z
parent: qou-ijm3
---

Assigned: **S01** (`ws1-precision`) & **S13** (`ws4-mathlib-infra`)
Parent Epic: `qou-ijm3` (under Milestone `qou-0uga`).
Follow-up to: `qou-94jv` (`PR #10804`, `whole_nucleus_weight_state_probe.py`) & `PR #10814` (`H4Blocks` / `H4Octet`).

## Scope (`0 sorry`, zero fitted parameters)
1. **Persistent internal loop current $I^2$:** Derive the non-abelian persistent loop current $I^2$ on $K_3 / K_4$ ($\beta_1 = 1, 3$ skein cycles) directly from QOU / Hecke state-space dynamics without postulated loop amplitudes.
2. **Higher colour-slot $k \ge 2$ amplification:** Formalize and test spectral transforms / $q$-averaged activated eigenvalues across higher colour-slot blocks ($k \ge 2$) for ${}^4\mathrm{He}$ super-pairwise binding (`AME2020` comparison boundary).


- **2026-12-02T01:00Z (`merge-steward`):** Landed **`PR #10827`** (Lean half of Child G `qou-rmkn`: `QOU/MassTheory/MTower/SpectralLoopCurrentBridge.lean` + `prop:spectral-loop-current-scale-bridge` in Networks §4, `9f9e0114130a` -> **`55698bba0e414be081275564b62aa8115b2de108`**, `rebase`, `run-validate.ts`, `.jsonld` delta, `negative-voice-audience-audit.ts` & `merge:guard 10827` `PASS`; `qou-rmkn` kept `in-progress` pending `S01`'s companion 80-dps $K_4$ probe PR).


- **2026-12-02T06:10Z (`merge-steward`):** Completed (companion 85-dps $K_4$ probe + `TetrahedronPlaquetteAndSpectralBindingBridge.lean` + `ACCURACY.md` `26` witnesses) and landed on `origin/main` via **`PR #10839`** (`0f93880c2eeb` -> **`dd763bc8c968ddee1b9e85987a3002224ce85611`**, `merge`).
