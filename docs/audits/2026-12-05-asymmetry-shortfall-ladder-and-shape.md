# The asymmetry shortfall after the derived Pauli ladder (issue 12270, bean qou-o16c)

Scope (a), diagnostic. Nothing wired, no Lean class, no empirical input in a derivation (AME2020 is the comparison side).
Preregistration (committed before any residual): `computations/probes/asymmetry_shortfall/PREREGISTRATION.md`.
Probe and witness: `computations/probes/asymmetry_shortfall/` (mpmath, 30 dps, no float64 arithmetic; shell term excluded, as in PR for o16c).
Coulomb column: corpus `coulomb_energy_mev(Z, A)` at its default cell (q0^2), added back to AME for the strong-part comparison.
Rows: 2484 AME2020 nuclei with A >= 16; odd A only (no pairing); 121 isobar chains with >= 4 members; 30 straddling chains (A <= 80).
Builds on the contact-base measurement (`2026-12-05-asymmetry-term-on-the-contact-budget-base.md`) and the derived Pauli ladder
a_kin = eps_F/3 = 8.025 MeV (PR 11262). Not repeated: dim_q(27) scale sharing with pairing (withdrawn, units), placement levers (PR 12110).

> **Correction (2026-12-06, issue 12274 / PR 12275).** This audit used a_kin = 8.025 MeV (the earlier lambda_pi radius law). The production
> ladder, `binding_pauli_ladder` in `computations/pauli_ladder_conditional.py`, uses the FCC radius law: eps_F = 35.0196 MeV, **a_kin = 11.673 MeV**
> (owner tap 2026-12-04). With it the ladder adds -4 a_kin = -46.7 (not -32.1) to c2*A, so the post-ladder fractions and leftovers below are for the
> older value and understate the wired ladder; the qualitative findings (base A-shape wrong, model cusp ~5.5x AME's, nothing derived closes it) do not depend on it.
> Combined results with the production value: `2026-12-05-ladder-plus-edge-share.md`.

## Literature first
Weizsaecker 1935, Bethe-Bacher 1936 (a_A (N-Z)^2/A); Wigner 1937, Franzini-Radicati 1963 (SU(4) Casimir, cusp); Jensen-Hansen-Jonson 1984,
Danielewicz-Lee 2009 (a_A(A) = a_V/(1 + k A^(-1/3)), growing with A). Context only. The corpus already holds all of these
(`2026-12-05-literature-and-gaps-table.md`, the two-coupling class, nucleon SU(4) characters); nothing here is new literature.

## Results (preregistered predictions scored; failures first)

**Failed**
* **P3, monotone half.** Predicted: the post-ladder residual curvature grows in magnitude with A across the four bands. Measured band medians of
  c2*A residual (AME minus model-with-ladder, MeV): +6.3 (A 16-40), -24.1 (41-90), -39.1 (91-150), -37.5 (151-250). It grows to A ~ 120 and then
  **saturates** (slightly decreases), and the lightest band has the **opposite sign**. The correlation half held (r = 0.966 against A^(-1/3) on the four band medians),
  but four points with a saturation is not a shape test; I do not read it as support for a surface-symmetry form.

**Held**
* **P1** Ladder raises the median captured fraction of AME curvature from 0.281 to **0.663** (preregistered window 0.45 to 0.75); no band at A >= 91 reaches 0.9 (0.51, 0.59).
* **P2** Over-capture at A 16-40 (1.094 > 0.9) and under-capture at A >= 91 (0.51, 0.59 < 0.65). The model's own c2*A falls with A (-44.2, -30.3, -13.2, -16.1) while AME's rises (-75.2, -78.8, -86.6, -102.7), so the A-shape of the base is wrong, not only the scale.
* **P4** The ladder is a T_z^2 term and does not touch the cusp. Model cusp / AME cusp (median over 30 straddling chains) = **5.49** (>= 4 predicted). Model cusp / c2 = 18.9; AME cusp / c2 = 1.10.
* **P5** AME cusp/c2 in [0.5, 2] for **70 %** of straddling chains (threshold 70 %, borderline; a miss by one chain would flip it). The single-Casimir shape (ratio 1) is closer to AME than the S = 0 two-coupling shape (5.36, `spinZero_form` at mu/kappa = -0.786).
* **P6** No derived mechanism closes the shortfall: post-ladder median fraction 0.663 < 0.8; criterion [0.9, 1.1] in every band is met by none (bands 1.09, 0.71, 0.51, 0.59).

## Reading
1. The derived ladder is worth about 0.38 of AME curvature, from 0.28 to 0.66, with no free parameter. It is a correct sign and nearly the right size at light A (over by 9 %).
2. What is left is **not a scale problem alone**: at A >= 65 the leftover is a roughly constant -24 to -39 MeV in c2*A (a_miss about 6 to 10 MeV) while at A <= 40 there is nothing left. A single A-independent coefficient cannot fix both; the missing piece switches on between A 40 and A 90 and then saturates. A surface-symmetry form (k A^(-1/3)) would grow, not saturate, so the preregistered shape test does not favour it either.
3. Separately, the model's cusp is 5.5 times AME's and the ladder cannot remove it. In the same chains AME has cusp ~ c2, the T(T+1) form. Any repair has to remove the model's own |T_z| piece, which is what the contact-base note already recommended; this probe adds the measurement that the cusp survives the ladder unchanged.
4. Not claimed: the leftover about -38 against the ladder's -32.1 (ratio 1.18) is numerology until a mechanism supplies it. Nothing was chosen by closeness.

## Not tested, and why
M2 (surface form with k), M5 (placement lever) are not scored as mechanisms: k would be fitted, and PR 12110 already settled placement. The two-coupling SU(4) scale g is still underived (N-14 gap 122x short, PR 12092), so no scale-bearing SU(4) mechanism exists to test; only its scale-free shape ratio (5.36 versus 1) was scored (P5).

## Next derivable steps (none started)
* Derive why the base's own curvature falls with A (cells -21.5 of -25.6 at light A, nearly nothing at heavy): a placement/cell-count question on the contact base, owner thread for bean qou-o16c.
* Remove or derive the model's |T_z| cusp (5.5x AME); an Lean class would be needed before any Conditional row.
