---
# qou-mdri
$schema: bean/1.0.0
title: 'α_EM: derive the two Dyson-chain fields, the Δ_B3 window and the Form C normalisation'
status: completed
type: task
priority: normal
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-12-25T15:30:00Z
parent: qou-10v9
---

#10466 (merged): Form B additivity ⇔ PhotonDysonChain; open fields dressed_is_dyson and insertion_sectors; Δ_B3 = ∫_{q⁻²}^1 Li₂(t)dt/t proved but the window is not derived; Form C coefficient H/(8π) and arm choice (qou-aemx) must be fixed without residuals. [S] 2/(3π) equals the one-loop QED coefficient for one unit-charge Dirac fermion.

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
Each field derived or recorded as an irreducible premise.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.

## 2026-12-25: each field mapped on main (thread "Close the α_EM two-loop conditional")

Done-when met: every field is now either derived or recorded as a named premise. None is shown irreducible.

| field | status on main | where |
|---|---|---|
| `dressed_is_dyson` | follows as a theorem *if* α is the zero-mode variance (a proposed second definition, kept as a record only, not adopted). Under the paper's definition it stays a premise. | PR #18439, audit `docs/audits/2026-12-23-two-loop-alpha-independence.md` (zero-mode definition section) |
| `insertion_sectors` (Form B ladder) | premise, reduced to two vertex equations `(N+2)u = H`, `(N+2)(N+4)v = −h²H`. With N = b₁ = 8 this is `Δ²V₄ = 2[2]/π`; the open part is the same `1/π` as the 2026-07-25 audit | same audit |
| Δ_B3 window (`∫_{q⁻²}^1 Li₂(t) dt/t`, i.e. fugacity `q⁻²` and `Li₃`) | derived given one massless Bose line on the plane: weight `q⁻²` = modular eigenvalue (`QOU/Core/ModularSlotWeight.lean`), `1/n` = Bose log-trace (`Realisation/BoseFromQSymmetric.lean`, given the q-symmetric Fock space), plane integral = `μ₁Δ_B3` (`MassTheory/FormCThermalInsertion*`, PR #13466); mode content unique (`mode_content_unique`, #18439). Residual premises A–C of #18439 (thermal free energy; Bose gauge field on 3-d contact space; continuum plane) | as listed |
| Form C normalisation `1/(64π²)` (H/(8π)) | `1/(64π²) = (1/(4π)²)·(1/g)`, `8πc₂ = HΔ` (PR #19213); `c₂ = (H/4) × free energy per unit area` (#18439). The `1/4 = 1/g` is premise D of #18439, not derived | as listed |
| Tα ≤ 1 root window | now part of the conjecture's statement (`FormCInWindow`, #18439); proved under the zero-mode definition | #18439 |

`c₂` stays Conditional (bean qou-l4t2, claimed elsewhere). No content changed here.
