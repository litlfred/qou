# Open premises of the Reeb/Wick results, 2026-12-21: torus weights, singlet = unit object, no colour twist

Owner 2026-12-21 21:04Z, verbatim: *"Keep pushing"*, after #16848 and #16939 merged. The premises left open by those two PRs, and what is now proved. No content block or N-table row is changed here; the rewordings wait for the owner's card.

| premise | used by | status now | Lean |
|---|---|---|---|
| Quantum torus weights `x : +½`, `y : −½` (the chart coordinate `Z = y x⁻¹` has Reeb weight `−1`) | `conj:reeb-u1-chart-swap` heuristic ("uses the classical torus weights without deriving them for the quantum group"); `chart_coordinate_thermal` (#16848) | **derived** from the q-determinant: in any ℤ-grading with homogeneous rows (`a, b` weight `m`; `c, d` weight `n`) and `a d − ρ b c = 1` (`ρ` of weight 0; the q-determinant is the volume form `Λ²V ≅ 𝟙` of the axioms), `m + n = 0`; the inverse of a homogeneous unit has the negative weight; so `Z = c a⁻¹` has weight `−2m`. With the torus generator normalised to `m = 1` (doubled units) the thermal step multiplies `Z` by `q²` with no weight premise. `m = 0` is the trivial flow; the sign of `m` is the retired orientation gauge N29. | `QOU.Core.QuantumTorusWeights`: `qdet_weights`, `inv_mem_neg`, `chart_coordinate_weight`, `chart_coordinate_weight_doubled` (feeds `ReebStepReadings.chart_coordinate_thermal`), `qdet_weight_zero` |
| `tr_τ(e₋) = 1`, i.e. the singlet summand `V₋` is the unit object | `thm:em-coupling-projection` (numerator `q⁻¹` of `α_EM`); `rem:em-spectral-singlet-unit-object` ("this paper does not prove the identification") | **proved** from: `e₋` idempotent with `δ e₋ = s − T`; the cup–cap `P = coev ∘ ev` of the volume pairing with `P² = δP` and the braiding acting on cup and cap by the antisymmetric eigenvalue `−s̄`; `End(V₋) = R` (`thm:em-spectral-completeness` item 1); `P ≠ 0`. Then `P = δ e₋`: the singlet idempotent factors through `coev : 𝟙 → A ⊗ A`, so `V₋ ≅ 𝟙`; and for any trace with loop value `tr P = δ` (pivotal cyclicity), `tr e₋ = 1`. Had the volume form sat in the symmetric channel, `e₋ P = 0`, and the result would be `tr e₊ = 1` instead: the channel of the volume form is the one bit, and `Λ²` names it antisymmetric. | `QOU.PreTranscription.T2SingletUnitObject`: `singlet_absorbs_cup`, `singlet_eq_cup`, `trace_singlet_eq_one`, `cup_symmetric_alternative` |
| N44 cell factors carry no colour twist | `n44_aether_split_forced` (#16939) | **one direction proved**: no element of the aether ring `ℤ[s, s⁻¹]` has cube `s^{2k}` with `3 ∤ 2k`, so `q^{1/3}`, `q^{2/3}` (the colour twists of `RESULTS-colour.md`) are not in it; a factor in the aether ring carries no fractional colour twist. Still a premise: that the N44 cell factors lie in the aether ring at all (nucleons are colour singlets, which is the case for it). | `QOU.PreTranscription.T2ThermalStepRegister.n44_no_colour_twist` |
| The Coulomb exchange is carried by `Z` | `CoulombScaleGap` route 1, N43 (b) | **still a premise** (a modelling identification). What changed: once it is granted, nothing else is assumed about `Z`; its weight is now derived. | — |

## Rewordings these would allow (owner's card)

1. `rem:em-spectral-singlet-unit-object` and the sentence of `thm:em-coupling-projection` that calls `tr_τ(e₋) = 1` pending: state it as proved from the volume pairing, with the Lean above.
2. `conj:reeb-u1-chart-swap` heuristic: the torus weights are derived from the q-determinant, not assumed classically.
3. N44 row: "cell factors in the aether ring" may be glossed "no colour twist".

## Literature

- Torus coaction on `O_q(SL₂)`, row/column weights, q-determinant: Klimyk–Schmüdgen, *Quantum Groups and Their Representations* (1997) §4.1–4.2; Woronowicz, *Comm. Math. Phys.* 111 (1987).
- The antisymmetric square of the fundamental of `U_q(sl₂)` is trivial; Temperley–Lieb idempotent `e/δ`: Kauffman–Lins, *Temperley–Lieb Recoupling Theory* (1994) ch. 3; Turaev, *Quantum Invariants* (1994) ch. I.
- Trace of an idempotent factoring through `𝟙` equals the loop over the loop: pivotal cyclicity, Turaev ch. I §1.

## Checks

See the PR body.
