import QOU.Observations.AetherQuadraticExtension
import QOU.Core.ReebStepReadings

/-!
# QOU.Observations.CoulombReebReturn — the Reeb and the Wick return of the Coulomb coupling

The round trip of the Coulomb coupling can return by the bar map `q ↦ q⁻¹` (the backscatter,
which is complex conjugation only on the unit circle, the Wick-rotated side) or by the Reeb
conjugation, which fixes a real `q`.  The two are related by the thermal step of
`def:reeb-thermal-circle`, the imaginary-time continuation of the Reeb flow:

1. `alpha_bar_eq`: if `[9][10] α = q⁻¹` and `[9][10] ᾱ = q`, then `[9][10] (ᾱ − q² α) = 0`;
   so `ᾱ = q² α` wherever `[9][10]` is a non-zero-divisor.
2. `thermalStep_weight_neg_one`: on Reeb weight `−1` the thermal step `σ_q = φ_{q⁻²}` multiplies
   by `q²`.  So the bar (Wick) return is the Reeb return followed by one thermal step at
   weight `−1`: `wick_return_eq_thermal`.
3. `bar_ne_reeb_at_real_q`: at a real evaluation `q > 1` the bar map moves `α` (`ᾱ ≠ α`), so the
   bar return is not the conjugation of the evaluated coupling; the Reeb return fixes it, and
   the Reeb round trip of `κ = α ħ c` is `α² (ħ c)²` with no `q²` (`reeb_round_trip`).

No measured value; the evaluation is any ring map to an ordered field.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombReebReturn

open QOU.Observations.AetherQuadraticExtension QOU.Core.ReebStepReadings

variable {k : Type*} [CommRing k] (δ : k)

/-- `ᾱ = q² α` after clearing `[9][10]`. -/
theorem alpha_bar_eq {L : Type*} [CommRing L] [Algebra (Ks δ) L] (α αbar : L)
    (hα : algebraMap (Ks δ) L (qint δ 9 * qint δ 10) * α = algebraMap (Ks δ) L (qinv δ))
    (hαbar : algebraMap (Ks δ) L (qint δ 9 * qint δ 10) * αbar = algebraMap (Ks δ) L (q δ)) :
    algebraMap (Ks δ) L (qint δ 9 * qint δ 10) * (αbar - algebraMap (Ks δ) L (q δ) ^ 2 * α) = 0 := by
  have hqq : algebraMap (Ks δ) L (q δ) * algebraMap (Ks δ) L (qinv δ) = 1 := by
    rw [← map_mul, q_mul_qinv, map_one]
  linear_combination hαbar - algebraMap (Ks δ) L (q δ) ^ 2 * hα
    - algebraMap (Ks δ) L (q δ) * hqq

/-- The thermal step multiplies Reeb weight `−1` by `q²`. -/
theorem thermalStep_weight_neg_one {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {a : A} (ha : a ∈ 𝒜 (-1)) :
    thermalStep 𝒜 qU a = ((qU : R) ^ 2) • a := by
  rw [thermalStep_of_mem 𝒜 qU ha]
  congr 1
  simp [zpow_neg, zpow_one, inv_inv]

/-- **The Wick return is one thermal step of the Reeb return.**  If a Reeb-weight `−1` element
`a` has bar image `ā = q² a` (as `α` has, `alpha_bar_eq`), then `ā = σ_q a`. -/
theorem wick_return_eq_thermal {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {a abar : A} (ha : a ∈ 𝒜 (-1))
    (hbar : abar = ((qU : R) ^ 2) • a) : abar = thermalStep 𝒜 qU a := by
  rw [thermalStep_weight_neg_one 𝒜 qU ha, hbar]

/-- At a real evaluation with `q > 1`, the bar map moves `α`: `ev ᾱ ≠ ev α` when `ev α ≠ 0`. -/
theorem bar_ne_reeb_at_real_q {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (ev : Ks δ →+* K) (hq : 1 < ev (q δ)) (a abar : K) (ha : a ≠ 0)
    (hbar : abar = ev (q δ) ^ 2 * a) : abar ≠ a := by
  intro h
  have h1 : (ev (q δ) ^ 2 - 1) * a = 0 := by linear_combination hbar.symm.trans h
  rcases mul_eq_zero.mp h1 with h2 | h2
  · have : ev (q δ) ^ 2 = 1 := by linear_combination h2
    nlinarith
  · exact ha h2

/-- **The Reeb round trip has no `q²`.**  For `κ = α ħ c` evaluated in an ordered field, the
round trip by the Reeb conjugation, which fixes the evaluated coupling, is `α² (ħ c)²`, while the
bar round trip is `q² α² (ħ c)²`. -/
theorem reeb_round_trip {K : Type*} [Field K] (κ α hbarc qv : K) (hκ : κ = α * hbarc) :
    κ * κ = α ^ 2 * hbarc ^ 2 ∧ κ * ((qv ^ 2 * α) * hbarc) = qv ^ 2 * (α ^ 2 * hbarc ^ 2) := by
  subst hκ; constructor <;> ring

end QOU.Observations.CoulombReebReturn
