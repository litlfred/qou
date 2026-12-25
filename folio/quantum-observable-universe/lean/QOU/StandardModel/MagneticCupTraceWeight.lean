import Mathlib.Tactic

/-!
# Muon g−2: where the sign and the factor 2 of the one-cup magnetic coefficient come from

Ring-first: `[CommRing R]`; the order is used only in the no-go (`[LinearOrderedCommRing R]`
is replaced by `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`). No `ℝ`, no division.

Setting (as in attack V1, `VacuumMagneticVertex.lean`): a braid letter is
`σ^{±1} = α^{±1} + β_± e` with `e` a cup–cap (TL) generator, `e² = d e`. Weight each cup term by a
first-order `ε`. For the magnetic vertex `V = σ₀σ₁⁻¹` and any additive, `R`-linear trace `t`
with `t e₀ = t e₁ = tₑ`, the first-order response coefficient of every lepton is `C·t 1 = t(first V)`
(V1, `cupWeighted_response_universal`), and `t(first V) = (αβ' + βα')·tₑ`.

* `cup_sum_eq_neg_d` : under the braid relation and `σσ⁻¹ = 1`, `αβ' + βα' = −d` (every rank).
  So `C·t 1 = −d·tₑ`: the whole sign and size sit in the single number `tₑ / t 1`.
* `coeff_markov` : the Markov value `d·tₑ = t 1` gives `C = −1` (V1's result).
* Under the owner's convention `δ = q + q⁻¹` the per-cup value is `−[2]` (`per_cup_delta`); every
  readout above is then negative.
* `coeff_spin_half_block` : the trace of the spin-½ cell module of `TL₃` (`2 tₑ = d·t 1`)
  gives `2·C = −d²`, so `C = −2` at `d² = 4` (q = 1): the Schwinger magnitude, wrong sign.
* `coeff_nonpos_of_pair_weight_nonneg` (**sign no-go**): writing `tₑ = d·π` (`π` = trace of the
  pair projection `e/d`), `C·t 1 = −d²·π`. Every trace that weights the pair channel non-negatively
  (every non-negative combination of irreducible characters, in particular the Markov trace at
  real q and every single block) gives `C ≤ 0`. No choice of positive trace or normalisation
  can produce the positive Schwinger sign.
-/

namespace QOU.StandardModel.MagneticCupTraceWeight

variable {R : Type*} [CommRing R]

/-- The one-cup letter sum of `V = σ₀σ₁⁻¹` is `−d`, from the braid relation alone. -/
theorem cup_sum_eq_neg_d (α α' β β' d c' : R) (hα : α * α' = 1)
    (hbr : α ^ 2 + α * β * d + β ^ 2 = 0) (hβ' : β' * (α + β * d) = -(β * α'))
    (hc : (α + β * d) * c' = 1) :
    α * β' + β * α' = -d := by
  have key : (α * β' + β * α') * (α + β * d) = -d * (α + β * d) := by
    have hb2 : β ^ 2 = -(α * (α + β * d)) := by linear_combination hbr
    linear_combination α * hβ' + (α' * d) * hb2 + (-(α + β * d) * d) * hα
  have := congrArg (· * c') key
  simpa [mul_assoc, hc] using this

/-- **General trace**: `t(first V) = −d·tₑ`. -/
theorem firstV_trace_eq (α α' β β' d c' tₑ : R) (hα : α * α' = 1)
    (hbr : α ^ 2 + α * β * d + β ^ 2 = 0) (hβ' : β' * (α + β * d) = -(β * α'))
    (hc : (α + β * d) * c' = 1) :
    (α * β' + β * α') * tₑ = -d * tₑ := by
  rw [cup_sum_eq_neg_d α α' β β' d c' hα hbr hβ' hc]

/-- **Markov trace** (`d·tₑ = t 1`): `C·t 1 = −t 1`, i.e. `C = −1`. -/
theorem coeff_markov (α α' β β' d c' tₑ t₁ : R) (hα : α * α' = 1)
    (hbr : α ^ 2 + α * β * d + β ^ 2 = 0) (hβ' : β' * (α + β * d) = -(β * α'))
    (hc : (α + β * d) * c' = 1) (hτ : d * tₑ = t₁) :
    (α * β' + β * α') * tₑ = -t₁ := by
  rw [firstV_trace_eq α α' β β' d c' tₑ hα hbr hβ' hc]; linear_combination -hτ

/-- **Spin-½ cell module of `TL₃`** (each cup has rank 1 and eigenvalue `d`, the module has
dimension 2: `2·tₑ = d·t 1`): `2·(C·t 1) = −d²·t 1`, i.e. `C = −d²/2`. -/
theorem coeff_spin_half_block (α α' β β' d c' tₑ t₁ : R) (hα : α * α' = 1)
    (hbr : α ^ 2 + α * β * d + β ^ 2 = 0) (hβ' : β' * (α + β * d) = -(β * α'))
    (hc : (α + β * d) * c' = 1) (hblk : 2 * tₑ = d * t₁) :
    2 * ((α * β' + β * α') * tₑ) = -(d ^ 2) * t₁ := by
  rw [firstV_trace_eq α α' β β' d c' tₑ hα hbr hβ' hc]; linear_combination -d * hblk

/-- At the classical point `d = −2` (q = 1) the spin-½ block gives `C·t 1 = −2·t 1`. -/
theorem coeff_spin_half_classical (α α' β β' c' tₑ t₁ : R) (hα : α * α' = 1)
    (hbr : α ^ 2 + α * β * (-2) + β ^ 2 = 0) (hβ' : β' * (α + β * (-2)) = -(β * α'))
    (hc : (α + β * (-2)) * c' = 1) (hblk : 2 * tₑ = (-2) * t₁) :
    (α * β' + β * α') * tₑ = -2 * t₁ := by
  rw [firstV_trace_eq α α' β β' (-2) c' tₑ hα hbr hβ' hc]; linear_combination hblk

/-- **Sign no-go.** In an ordered commutative ring, if the cup trace is `tₑ = d·π` with
`π ≥ 0` (the pair projection `e/d` is weighted non-negatively), then `t(first V) ≤ 0`. -/
theorem coeff_nonpos_of_pair_weight_nonneg {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (α α' β β' d c' π : S) (hα : α * α' = 1)
    (hbr : α ^ 2 + α * β * d + β ^ 2 = 0) (hβ' : β' * (α + β * d) = -(β * α'))
    (hc : (α + β * d) * c' = 1) (hπ : 0 ≤ π) :
    (α * β' + β * α') * (d * π) ≤ 0 := by
  rw [firstV_trace_eq α α' β β' d c' (d * π) hα hbr hβ' hc]
  have : -d * (d * π) = -(d ^ 2 * π) := by ring
  rw [this, neg_nonpos]
  exact mul_nonneg (sq_nonneg d) hπ

/-! ### Per-cup readout and two-block traces (owner card "A B C", 2026-12-18) -/

/-- **Per-cup readout is trace-independent.** For every trace, the first-order part of `V`
measured against the weight `tₑ` of one cup is `−d`: `t(first V) = (−d)·tₑ`, whatever `t` is.
In the Kauffman-sign normalisation `α = q, β = β' = 1, d = −(q + q⁻¹)` this is `q + q⁻¹ = [2]`.
That normalisation is superseded: the owner fixed `δ = q + q⁻¹` (card, 2026-12-18 23:21Z), and
there the per-cup value is `−[2]` (`per_cup_delta`), so the per-cup candidate gives the wrong sign. -/
theorem per_cup_corpus (q qi tₑ : R) :
    (q * 1 + 1 * qi) * tₑ = -(-(q + qi)) * tₑ := by ring

/-- **Per-cup value under the owner's convention `δ = q + q⁻¹`.** The braid relation with `α = q`
and `qi` the inverse of `q` forces `β = β' = −1`, and the letter sum is `−δ = −[2]`. -/
theorem per_cup_delta (q qi : R) (hq : q * qi = 1) :
    q ^ 2 + q * (-1) * (q + qi) + (-1) ^ 2 = 0 ∧ (q * (-1) + (-1) * qi) = -(q + qi) := by
  constructor
  · linear_combination (-1 : R) * hq
  · ring

/-- **Two-block traces on `TL₃`.** A trace `t = w₃·χ_{3/2} + w₁·χ_{1/2}` has `t 1 = w₃ + 2 w₁`
and `tₑ = w₁ d` (cups vanish on the spin-3/2 block). Then `C·t 1 = −d²·w₁`. -/
theorem coeff_two_block (α α' β β' d c' w₁ : R) (hα : α * α' = 1)
    (hbr : α ^ 2 + α * β * d + β ^ 2 = 0) (hβ' : β' * (α + β * d) = -(β * α'))
    (hc : (α + β * d) * c' = 1) :
    (α * β' + β * α') * (w₁ * d) = -(d ^ 2) * w₁ := by
  rw [firstV_trace_eq α α' β β' d c' (w₁ * d) hα hbr hβ' hc]; ring

/-- At `d² = 4` (q = 1) a two-block trace gives `C·t 1 = 2·t 1` exactly when
`2·(w₃ + 4 w₁) = 0`: the spin-3/2 weight must be `−4` times the spin-½ weight. -/
theorem coeff_two_block_classical_eq_two (C w₃ w₁ : R)
    (hC : C * (w₃ + 2 * w₁) = -4 * w₁) :
    C * (w₃ + 2 * w₁) = 2 * (w₃ + 2 * w₁) ↔ 2 * (w₃ + 4 * w₁) = 0 := by
  rw [hC]; constructor <;> intro h <;> linear_combination -h

end QOU.StandardModel.MagneticCupTraceWeight
