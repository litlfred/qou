---
# qou-aspu
$schema: bean/1.0.0
title: Bovier-Doyle-Snell state-space effective resistance to minimax saddle, parameter-free exact penalty rho_star, d+d Coulomb mirror splitting & fair-use literature ingest
status: completed
type: task
priority: high
created_at: 2026-12-01T21:05:11Z
updated_at: 2026-12-01T22:32:52Z
parent: qou-ijm3
---

Assigned: **S15**
Parent Epic: `qou-ijm3` (under Milestone `qou-0uga`).
Related Beans: `qou-8kr1`, `qou-mx0b`.

## Scope
1. **Bovier-Doyle-Snell effective resistance $\to$ minimax saddle (`0 sorry`):** Formalize the Thomson / Dirichlet dual variational principles on reversible Markov / electrical state networks and their exact minimax saddle equivalence for collision/transition barriers.
2. **Parameter-free exact penalty $\rho_\star$:** Derive the exact constraint penalty threshold $\rho_\star$ from dual shadow prices without ad-hoc penalty tuning.
3. **`d+d` Coulomb mirror branch splitting:** Account for the ${}^2\mathrm{H}+{}^2\mathrm{H} \to n+{}^3\mathrm{He}$ vs. $p+{}^3\mathrm{H}$ mirror branch splitting (`qou-8kr1`).
4. **Literature ingest (`check:l1-complete`):** Ingest Bovier / Doyle-Snell / network-resistance sources via `qou-private` / fair-use snapshots with full L1 provenance.


- **2026-12-01T22:28Z (`merge-steward`):** Completed and landed on `origin/main` via **`PR #10822`** (`16b6735abccf` -> **`f5e98e9b0446f520ca8384fb6cfc4b33e40c3de9`**, `merge` — Child B: `BovierKramersResistanceAndCanonicalPenalty.lean` + 70-dps witness + 5 L1 KG packages + `litlfred/qou-private#6` (`37f1a6428ecc`)).
