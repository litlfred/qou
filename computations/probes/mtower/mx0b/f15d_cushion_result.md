# F15d result: the resistance network as a collision cushion

- Pre-registration: `f15d_cushion_preregistration.md` (commit 0f402ea6d, before any proof).
- Lean: `QOU/MassTheory/MTower/Cushion.lean`. No `sorry`; standard axioms only.
- No numerics. Nothing adopted (#10604). Existing text is cited, not copied (#10637).

## (0) The sub-Planck / downward-tower discussion

Cited from `docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md`, addendum:
- **P16, P17: verified.** The bilateral tower `𝓗_ℤ(q)` with far commutation, and the
  Doob-transform splitting `p_up`, `p_down`.
- **P18: refuted.** Down steps recur (`p_down → 1/(1+q₀²)`), so there is no finite-reversal
  Martin-boundary argument.
- **G8: refuted as stated.** The sub-Planck Cauer ladder is RC, which gives drag, not inertia.

In the corpus, the downward tower that exists is the Kron-exact stellar refinement tower
(`StellarRefinement.lean`, `StellarTower.lean`, `RefinementTower.lean`).

## Verdicts

| Hypothesis | Verdict | Lean |
|---|---|---|
| H1: sign, `κ ≤ 1` | **PASS.** Gluing never raises the absorbed energy. | `cushion_kappa_le_one` (uses `inv_quad_antitone`); corpus `rayleigh` |
| H2: block solution | **PASS (exact).** One-port `R_A = (R(0) + (A−1)R(A))/A`; two-port `E_B = 2R(A)`. | `glued_row_one`, `glued_row_other`, `glued_two_port_row_*` |
| H3: convexity (decisive) | **PASS.** `y ↦ e·(M + yC)⁻¹e` is convex. | `resolvent_convex` |
| H3 ⇒ ratio no-go | **REFUTED-(a) for the ratios, in both readings.** One-port: `D(3) ≤ 2D(2)`, `D(4) ≤ 3D(2)`. Two-port: `D_B(3) ≤ (3/2)D_B(2)`, `D_B(4) ≤ 2D_B(2)`. These hold for every positive definite nucleon network, PSD coupler, port and coupling. AME: `3.813`, `12.72` (comparison only). | `cushion_oneport_nogo`, `cushion_twoport_nogo` |
| H4: the downward tower is inert | **PASS (cited).** Kron-exact refinement keeps every coarse effective resistance at every level. Summing over up and down levels multiplies `E` by a common count, so every ratio is unchanged. | corpus `effRes_tower` |
| H5: braid moves are inert | **PASS (cited), with one condition.** The electrical braid relation is exactly the Y–Δ move, which preserves the response, so it changes no cushion energy (`electrical_braid`, `lp_braid_params_eq_kks_reverse`, `kennelly_is_starMesh`). In `TL₃(d)` with `d ≠ 0` it holds only on the locus `D = b`. The uniform (Hecke) crossing is `1 + da + a² = 0` (`ElectricalTL.lean`). The generators `u_i(a)` add a conductance, a PSD edge term, so H1–H3 cover them. | cited |

## Reading

The cushion picture gives the right SIGN: the absorbed energy drops on binding, `κ < 1`. Its
MAGNITUDE is sub-pairwise in every pre-registered reading. The reason is that the cushion
resistance is convex in the coupling, which makes the drop concave, so each extra contact helps
less.

Neither the downward tower nor the braid moves can change this. Refinement is Kron-exact, and
Y–Δ preserves the response.

What would escape, none of it pursued (each would be a new choice under #10604):
- a non-Kron-exact sub-q level, i.e. new conductances at finer scales;
- non-PSD (signed) couplers;
- a drive other than a fixed current. A fixed voltage gives absorbed energy `V²/R`, convex
  decreasing in `R`; not analysed.
