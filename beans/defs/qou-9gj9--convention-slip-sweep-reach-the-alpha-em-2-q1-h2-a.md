---
# qou-9gj9
$schema: bean/1.0.0
title: 'Convention-slip sweep: reach the alpha_EM = [2]_q(1-h^2 alpha) / EM self-energy sign surface and the gravity+information channels (not reached in 2026-08-08 sweep)'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-08T13:05:02Z
updated_at: 2026-12-15T12:56:45Z
parent: qou-3l2l
---

## Progress (2026-11-16, PR `litlfred/qou#8156` — `status: in-progress`)
- **Lean 4 formalization (`0` `sorry`, `0` custom axioms):** Added Part IV of `folio/quantum-observable-universe/lean/QOU/AlphaEM/PropagatorHodgeH3GreenAssembly.lean` (complementing `QOU.Archimedean.EmCouplingBringZeroMode` and `QOU.MassTheory.NeutronProtonEMSign`, wired into `QOU.lean`, verified with Lean v4.24.0 `-DautoImplicit=false`), proving:
  - `balanced_two_q_sq_sub_h_sq`: `(q² + 1)² - (q² - 1)² = 4 q²` (`[2]_q² - h² = 4`), confirming that `[2]_q = q + q⁻¹` and `h = q - q⁻¹` in `H = [2]_q/(8π)` and `(1 - h²α)` both live in the balanced Hecke presentation (`σ² = h σ + 1`) with no balanced/unbalanced convention slip.
  - `hecke_h_eq_q_plus_one_mul_hbar_q`: `q² - 1 = (q + 1)(q - 1)`, proving the exact ratio `h / ℏ_q = q + 1` (`= 2` at `q = 1`, `≈ 2.105` at `q₀`) separating the Hecke constant `h = q - q⁻¹` from the mass-chain parameter `ℏ_q = 1 - q⁻¹`.
  - `np_em_sign_convention_immune`: proves that the cleared pairwise quark Coulomb factor `9 ∑_{i<j} qᵢ qⱼ` is `0` on proton `uud` (`2, 2, -1`) and `-3` on neutron `udd` (`2, -1, -1`), with gap `+3 > 0`, which depends only on the signed writhe `Q = ½(n₊ - n₋)` (the sound half of `coulomb-charge.md`) and is completely immune to the negative-crossing energy sign slip.
- **50-dps / Exact Probe + Witness:** `computations/probes/h3_green_coth_saturation_probe.py` and `.witness.json` (11/11 assertions passed).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Sweep not re-run since PR #8156 (closed). Convention-D migration (owner 2026-11-27) changed the surface; a fresh sweep is a non-math audit chore. Grouped under non-math chore.


## 2026-12-15 — milestone drain round 2, manager call (thread "Probe lattice stiffness and anisotropy")
Scrapped as superseded (not deleted). The 2026-08-08 balanced/unbalanced convention-slip sweep surface was replaced by the convention-D migration (owner 2026-11-27, owner-rulings row 471) and its audit tooling on main: scripts/convention-c-*-audit.py, scripts/convention-d-sweep-triage.py, scripts/lean-markov-convention-audit.py. The only work on this bean, PR #8156, was closed unmerged. Card C3 option A (manager call). Reopen if a slip is found that those audits miss.
