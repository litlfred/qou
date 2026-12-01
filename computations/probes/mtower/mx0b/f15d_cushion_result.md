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

## Addendum: the resistance drop as the mechanism

The owner asked whether the drop in effective resistance is needed "to jump out of local
minimal". Pre-registration: `f15d_addendum_preregistration.md` (b98e6ed05). Lean:
`CushionDrives.lean`. No `sorry`; standard axioms only.

- **Current drive (C1), PASS.** The energy released on joining is `I²(R_sep − R_joined) ≥ 0` in
  both the one-port and the two-port reading. It has the binding sign, and the sign is derived.
  The release is nondecreasing in the coupling. Lean: `released_current_oneport`,
  `released_current_twoport`, `released_mono` (from `R_antitone`).
- **Voltage drive (V2), PASS.** The absorbed power `V²/R` rises on joining, which is the opposite
  sign. Lean: `absorbed_voltage_rises`.
- **Voltage ratio (V3), PASS for rank-one couplers.** The steps are:
  - Sherman–Morrison: `R(y) = R(0) − y(g·M⁻¹e)²/(1 + y g·M⁻¹g)` (`sherman_morrison_R`).
  - Cauchy–Schwarz: `(g·M⁻¹e)² ≤ (e·M⁻¹e)(g·M⁻¹g)` (`cauchy_schwarz_inv`).
  - Together these give `Δ_A ≤ (A − 1)Δ_2`, i.e. `≤ 2` and `≤ 3` (`voltage_ratio_rank_one`).

  An exploratory scan had suggested this bound; it ran before the pre-registration and is
  disclosed there.
- **Chart mapping (M), structural; not adopted.** The stretch / S chart rules that binding RAISES
  the bound resistance `R̂`. Rayleigh forces the cushion's `R_eff` DOWN on joining
  (`cushion_kappa_le_one`). So the cushion matches the opposite orientation, the D-type sign, and
  `R̂` cannot be the cushion's `R_eff`.
- **Size.** Under either drive every ratio stays far below AME `12.72`. No unit takes ⁴He to
  28.3 MeV while ²H stays at 2.22 MeV. The cap here is the cushion's own convexity bound;
  `cluster_binding_le` belongs to a different chart and is not used.
- **Barrier reading (B), interpretation, not adopted.** The corpus discussion the owner cites is
  `docs/audits/2026-11-28-collision-tunnelling-landscape.md` (`CollisionBarrier.lean`): a
  transition is allowed iff `E ≥ gap` (`allowed_iff_gap_le`), and more energy never forbids one
  (`allowed_mono`). Read the released energy `E_rel(c)` as the collision energy. Since `E_rel` is
  monotone in the coupling (`released_mono`), more coupling never forbids a metastable-to-bound
  transition. The observable is then a transition threshold or allowedness, not the binding
  energy. `CollisionBarrier`'s heights are integers, so bridging a real `E_rel` to them needs a
  unit, which is a choice. No observable is derived.
- **"brings vs/ surface".** Bring's curve `Σ₄` versus a planar surface (the lead's corrected
  reading). The corpus Bring-volume discussion is
  `docs/audits/2026-11-29-bring-icosahedral-volume-options.md` ("go up and down to lower levels of
  q... Expanding outward at the same time as we refine inward").
