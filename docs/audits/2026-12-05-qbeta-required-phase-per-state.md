# Per-state base lifts the Q_β ladder's cap obstruction, but the phase it then needs is 0.60 rad

**Date:** 2026-12-05 · **Beans:** `qou-cds1`, `qou-pdix`, `qou-iagg` (stays open) · **Follows:** [`2026-09-13-formb-probe-adjudication-and-cds1-state.md`](2026-09-13-formb-probe-adjudication-and-cds1-state.md) §5.1
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/qbeta_required_phase_per_state/PREREGISTRATION.md), committed before the probe. **Probe/witness:** `required_phase_probe.py`, `required-phase.witness.json` (mpmath 40 dps, proton pin). Nothing wired; CODATA Q_β is a comparison only.

## Literature
No new literature: the ladder form `Q_N1 = Q_A·cos(α − u/2)`, `Q_N2 = Q_N1(1 + c₂u²)` and the inversion for the required phase are those of `qbeta_ladder_required_phase_probe.py` and the audit above. The per-state normalisation is the owner's 2026-12-05 ruling (owner-rulings.md), Lean `QOU.Nuclear.SectorStateNormalisation`.

## Result (scope a: this ladder, this phase ansatz)
| quantity | value |
|---|---|
| per-state scored base (z_D, tower E₀) | 0.948344 MeV |
| F_required = Q_codata / base | 0.82495 |
| N=2 cap 1 − u² (u = 0.0085172) | 0.99993 |
| required phase α_req (negative branch) | −0.5963 rad |
| (z−1)h/2 at z_D / z = q / z = 1 | −0.0405 / +0.0115 / 0 rad |

* **P1 holds.** F_required < 1 − u². The 2026-09-14 statement that "no α unblocks the ladder on the ruled base" was about the pre-per-state cell (F_required 1.200 > 1); it does not hold on the per-state base.
* **P2 holds.** |α_req| = 0.596 rad is 14.7× the largest derived candidate (z_D, 0.0405 rad).
* **P3 fails narrowly on its c₃ clause.** The u-power rungs would need |c₂| = 2413 (≥ 2000, holds) and |c₃| = 2.83e5 (below the preregistered 3e5, fails). Either way the registry values (|c_k| ≤ 3) are three to five orders short.

## Reading
The per-state base overshoots CODATA by 21 %, so what the ladder must supply is a **reduction** of 17.5 %, which a cosine can in principle give, unlike the +20 % it had to supply before. But the amount sits entirely in the phase (α ≈ −0.60 rad), not in the u-power rungs, and no corpus formula for α gets within a factor 14 of it. So `qou-pdix` (derive α) is again the live blocker for `qou-cds1`, with a concrete target: any derivation of the N=1 phase must produce ≈ −0.596 rad on this base, or the 17.5 % must be located elsewhere (base normalisation or the E₀ tower). I did not search for a closed form hitting 0.596: that would be selection against the target. `qou-iagg` stays open as the owner tapped; its re-score remains a no-op until a ladder exists.
