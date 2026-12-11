# light-hadron: handover, 2026-12-01 (~19:10Z)

Session `session_01EucfRowGPyakJE5gJBJafF` (sibling of the M_tower lead). Niche: light-hadron masses, Q_β labelling,
hadron-table anchors, bibliography/PDF fixes, corpus digests.

## Current task
None. Idle. Nothing uncommitted. No open PRs. No pending check-ins.

## Done today (all merged)
| PR | what |
|---|---|
| #10589 | `docs/audits/2026-12-01-light-hadron-error-budget.md` + probe `computations/probes/light_hadron_error_budget/`: per-link error budget. Q_β = (3/4)m_e·A₁…A₄; 81.4 % of the log-gap is at q = 1; m_K/m_π core −101 553 ppb vs EM addend +101 615 ppb. |
| #10598, #10611 | π±−π⁰ from the typed crossing (pre-registered; 16.5 %, sign depends on the antiquark rule R2, not a definition). Lean `QOU/EightfoldWay/PionTypedCrossingReduction.lean` (11 theorems, 0 sorry): mirror = bar on traces, G1 gap, `reynolds_unique` (C-average forced given C-blind + fixes C-symmetric inputs). Strange type (σ⁻¹) makes K⁺ = π⁺ word → wrong-sign kaon split. |
| #10603 | `docs/audits/2026-12-01-qbeta-calibration-or-prediction.md` (memo; §7 ranks options under "only reduce fittings"). |
| #10621 | Owner B′: free-n rows = calibration cross-check (fails ×2.404); tower MeV unit = measured anchor. |
| #10632 | `docs/audits/2026-12-01-hadron-fitted-anchor-inventory.md` (6 SEL rows, 1 MEAS, 1 STRUCT upstream). |
| #10645 (+#10654) | Reduce-only: "Not credited (Selected)" on K/π, K; K_A cell out of the binding headline; atlas n/Δm_np/Q_β → "Calibration cross-check, fails ×2.404 ([calibration inputs](#rem:calibration-inputs))". |
| #10671 | Owner "Dedupe all": Q_β cross-check stated once in rem:calibration-inputs; 5 paper blocks, ACCURACY rows, B′ authorNote reference it. |
| #10693 | PDF undefined citations: bib-attestation position collisions (512–517) repaired; references.bib regenerated (+31 entries). |
| #10701 | Guard: `run-validate.ts` fails on duplicate attestation positions or a stale references.bib; repair `scripts/repair-bib-attestation-positions.py --apply`. |
| (message) | Gluon/meson corpus digest to F18 + lead → fed F18's #10726/#10764/#10772. |

## Open (not mine to finish, or waiting on the owner)
- **Gluon/meson label conflicts not yet relabelled** (reduce-only, need a card): `particle-nf-table` and `categorical-mass-markov-comparison` call L₊/L₋ "gluon" though they close to the unknot; `hecke-operations-table2` calls V = σ₀σ₁⁻¹ the "gluon unit" though V is the ruled photon's φ₀₁ term. With the 19:05Z ruling (gluon = JM eigenvectors in the (3,1) block), both labels are now plainly wrong. Next step: card "relabel L± and V (no value change)?"; then a small PR.
- **Old meson word sweep**: assigned to F18 ("Rewrite all", 7 blocks + 2 probes; list in #10764's body).
- **Pion functional**: with π± = σ₀^{±2}, tr_M(π⁺) ≠ tr_M(π⁻) (Lean `tr_piPlus_sub_piMinus`). Any meson mass formula needs the C-average, forced only under the two premises of `reynolds_unique`; premises not yet ruled.
- **Tower unit**: the colour-fidelity tower's MeV unit is still the measured Q_β(n) (owner did not choose the derived-unit option on 2026-12-01). Removing it would reduce fitting; needs a re-ruling.
- **Absolute m_n row**: option F (score Q_β/m_e instead of absolute MeV, 2026-08-11 excision) was not chosen; still open.
- **Platform**: `cat-harness-tools/schemas/library/bib-attestations.ts` `writeSourceLedger` numbers positions by array index, so parallel branches still collide on merge (now caught by #10701). Fix belongs in cat-harness (out of qou scope).
- **Deferred task from the lead**: once F18's SL₂(ℤ) connector test settles the τ candidate (K₅ vs K₇; traces K5 = 5, K7 = 2 on main via the B3-parity commit), list every hadron/lepton row that depends on the choice.

## Pending owner cards (from this niche)
1. Relabel L± and V (not gluon) — no value change.
2. C-symmetric meson functional premises (C-blind + fixes C-symmetric) — adopt as named choice or leave open.
3. Tower unit: measured Q_β(n) vs derived (m_e / E₀) — re-ruling.
4. Option F: score Q_β/m_e instead of absolute m_n.

## Environment notes
- mpmath/sympy/scipy were missing in this container; `pip install` them.
- Lean single-file: the verifier restored oleans via a throwaway bare fetch of `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` (`scripts/lean-cache-restore.sh` hides its fetch errors).
- The PDF build can be run up to latexmk with a stub latexmk on PATH to get the rendered .tex + .bib (no TeX Live here).
