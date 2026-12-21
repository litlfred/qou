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

/-! ### The Wick step goes down the `q^k` tower in sub-Planck steps

`def:q-step`: `ħ_q = Δ₋ = 1 − q⁻¹` (the backward step, `t_P = 1/Δ₋`) and `Δ₊ = q − 1 = q Δ₋`.
The thermal (Wick) step is the Reeb step at `q⁻²`; its `k`-th iterate is the Reeb step at
`q^{-2k}`, the inverse of `k` Reeb steps up at `q²` (`thermalStep_iterate`,
`thermalStep_up_cancel`).  Its unit is two backward Planck steps, `q⁻² = (1 − ħ_q)²`
(`thermal_unit_eq`).  Going down the tower from `q^{-j}` to `q^{-(j+1)}` moves by `q^{-j} ħ_q`, which
is below the Planck step `ħ_q` for every `j ≥ 1` when `q > 1` (`down_step_sub_planck`); going up
from `q^j` to `q^{j+1}` moves by `q^{j+1} ħ_q ≥ q ħ_q = Δ₊ > ħ_q` (`up_step_super_planck`). -/

theorem thermalStep_iterate {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) (j : ℕ) (a : A) :
    (⇑(thermalStep 𝒜 qU))^[j] a = QOU.Core.ReebWeightGrading.step 𝒜 ((qU ^ 2)⁻¹ ^ j) a :=
  step_iterate 𝒜 _ j a

theorem thermalStep_up_cancel {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) (a : A) :
    thermalStep 𝒜 qU (QOU.Core.ReebWeightGrading.step 𝒜 (qU ^ 2) a) = a := by
  rw [thermalStep, QOU.Core.ReebWeightGrading.step_comp, inv_mul_cancel,
    QOU.Core.ReebWeightGrading.step_one_unit]

/-- The thermal unit is two backward Planck steps: `q⁻² = (1 − ħ_q)²`. -/
theorem thermal_unit_eq {K : Type*} [Field K] (qv : K) (hq : qv ≠ 0) :
    (qv ^ 2)⁻¹ = (1 - (1 - qv⁻¹)) ^ 2 := by
  rw [sub_sub_cancel, inv_pow]

/-- Going down the tower: the step from `q^{-j}` to `q^{-(j+1)}` is `q^{-j} ħ_q`, below the
Planck step `ħ_q = 1 − q⁻¹` for `j ≥ 1` and `q > 1`. -/
theorem down_step_sub_planck {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (qv : K) (hq : 1 < qv) (j : ℕ) (hj : 1 ≤ j) :
    (qv⁻¹) ^ j - (qv⁻¹) ^ (j + 1) = (qv⁻¹) ^ j * (1 - qv⁻¹) ∧
      (qv⁻¹) ^ j * (1 - qv⁻¹) < 1 - qv⁻¹ := by
  have hq0 : 0 < qv := by linarith
  have hi : qv⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hi0 : 0 < qv⁻¹ := inv_pos.mpr hq0
  refine ⟨by ring, ?_⟩
  have hpow : (qv⁻¹) ^ j < 1 := pow_lt_one₀ hi0.le hi (by omega)
  have hh : 0 < 1 - qv⁻¹ := by linarith
  nlinarith

/-- Going up the tower: the step from `q^j` to `q^{j+1}` is `q^{j+1} ħ_q`, at least the forward
step `Δ₊ = q ħ_q`, which exceeds `ħ_q` for `q > 1`. -/
theorem up_step_super_planck {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (qv : K) (hq : 1 < qv) (j : ℕ) :
    qv ^ (j + 1) - qv ^ j = qv ^ (j + 1) * (1 - qv⁻¹) ∧
      qv * (1 - qv⁻¹) ≤ qv ^ (j + 1) * (1 - qv⁻¹) ∧ 1 - qv⁻¹ < qv * (1 - qv⁻¹) := by
  have hq0 : qv ≠ 0 := by positivity
  have hi : qv⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hh : 0 < 1 - qv⁻¹ := by linarith
  refine ⟨?_, ?_, ?_⟩
  · field_simp; ring
  · have : qv ≤ qv ^ (j + 1) := by
      calc qv = qv ^ 1 := (pow_one qv).symm
        _ ≤ qv ^ (j + 1) := pow_le_pow_right₀ hq.le (by omega)
    exact mul_le_mul_of_nonneg_right this hh.le
  · nlinarith

/-! ### Route 2: the `q⁻¹` of `α` is two same-direction crossings on the singlet

Let `T` be the braiding on `A ⊗ A` in the half-power Hecke normalisation,
`T² = (s − s̄) T + 1`, in any `k_s`-algebra `B`.  The singlet vector `v₋ = s − T` (which is
`δ e₋`) is an eigenvector of `T` with eigenvalue `−s̄ = −s⁻¹` (`singlet_eigen`).  Two crossings
in the same direction, `T²`, act on it by `s̄² = q⁻¹` (`singlet_full_twist`), the chiral
numerator of `α`; a crossing followed by its inverse `T⁻¹ = T − (s − s̄)` acts by `1`
(`singlet_round_trip`), the observable round trip. -/

section Singlet

variable {B : Type*} [Ring B] [Algebra (Ks δ) B]

local notation "σ" => algebraMap (Ks δ) B (s δ)
local notation "σbar" => algebraMap (Ks δ) B (sbar δ)

theorem singlet_eigen (T : B) (hT : T * T = (σ - σbar) * T + 1) :
    T * (σ - T) = -σbar * (σ - T) := by
  have hc : σ * σbar = 1 := by rw [← map_mul, s_mul_sbar, map_one]
  have hcomm : T * σ = σ * T := (Algebra.commutes (s δ) T).symm
  have hcomm' : T * σbar = σbar * T := (Algebra.commutes (sbar δ) T).symm
  calc T * (σ - T) = T * σ - T * T := by rw [mul_sub]
    _ = σ * T - ((σ - σbar) * T + 1) := by rw [hcomm, hT]
    _ = σbar * T - σ * σbar := by rw [hc]; noncomm_ring
    _ = -σbar * (σ - T) := by
        have : σbar * σ = σ * σbar := by
          rw [← map_mul, ← map_mul, mul_comm]
        rw [mul_sub, neg_mul, neg_mul, this]; noncomm_ring

theorem singlet_full_twist (T : B) (hT : T * T = (σ - σbar) * T + 1) :
    (T * T) * (σ - T) = algebraMap (Ks δ) B (qinv δ) * (σ - T) := by
  have hcomm' : T * σbar = σbar * T := (Algebra.commutes (sbar δ) T).symm
  have h1 := singlet_eigen δ T hT
  have hq : algebraMap (Ks δ) B (qinv δ) = σbar * σbar := by
    rw [qinv, pow_two, map_mul]
  calc (T * T) * (σ - T) = T * (T * (σ - T)) := mul_assoc _ _ _
    _ = T * (-σbar * (σ - T)) := by rw [h1]
    _ = -σbar * (T * (σ - T)) := by
        simp only [neg_mul, mul_neg, ← mul_assoc, hcomm']
    _ = -σbar * (-σbar * (σ - T)) := by rw [h1]
    _ = algebraMap (Ks δ) B (qinv δ) * (σ - T) := by rw [hq]; noncomm_ring

theorem singlet_round_trip (T : B) (hT : T * T = (σ - σbar) * T + 1) :
    (T - (σ - σbar)) * (T * (σ - T)) = σ - T := by
  have hinv : (T - (σ - σbar)) * T = 1 := by
    rw [sub_mul, hT]; noncomm_ring
  rw [← mul_assoc, hinv, one_mul]

end Singlet

/-! ### The chart coordinate has the weight the Wick return needs

`thm:reeb-u1-chart-swap` (heuristic there) gives the torus weights `x : +½`, `y : −½`, so the
chart coordinate `Z = y x⁻¹` of the contact affine chart has weight `−1`.  In doubled units
(`x` weight `1`, `y` and `x⁻¹` weight `−1`), `Z` has weight `−2`, and the thermal step
`σ_q = φ_{q⁻²}` per unit of true weight is the step at `q⁻¹` per doubled unit.  So
`σ_q Z = q² Z` (`chart_coordinate_thermal`): the chart coordinate is an exchange element of the
kind `wick_return_eq_thermal` needs.  What stays a premise: that the Coulomb exchange is carried
by `Z`, and the quantum torus weights themselves. -/

theorem chart_coordinate_thermal {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {y xinv : A}
    (hy : y ∈ 𝒜 (-1)) (hx : xinv ∈ 𝒜 (-1)) :
    QOU.Core.ReebWeightGrading.step 𝒜 qU⁻¹ (y * xinv) = ((qU : R) ^ 2) • (y * xinv) := by
  have hZ : y * xinv ∈ 𝒜 (-2) := by
    have := SetLike.GradedMul.mul_mem hy hx
    simpa using this
  rw [QOU.Core.ReebWeightGrading.step_apply, QOU.Core.ReebWeightGrading.stepMap_of_mem 𝒜 _ hZ]
  congr 1

/-! ### Colour bar parities (`RESULTS-colour`, C4 and C5) -/

/-- C4: the colour Markov parameter `z`, `z (q² + 1) = q³`, and its bar image
`z̄ (q⁻² + 1) = q⁻³` have round trip `z z̄ (q + q⁻¹)² = 1`. -/
theorem markov_round_trip {L : Type*} [CommRing L] [Algebra (Ks δ) L] (z zbar : L)
    (hz : z * (algebraMap (Ks δ) L (q δ) ^ 2 + 1) = algebraMap (Ks δ) L (q δ) ^ 3)
    (hzbar : zbar * (algebraMap (Ks δ) L (qinv δ) ^ 2 + 1) = algebraMap (Ks δ) L (qinv δ) ^ 3) :
    z * zbar * (algebraMap (Ks δ) L (q δ) + algebraMap (Ks δ) L (qinv δ)) ^ 2 = 1 := by
  set Q := algebraMap (Ks δ) L (q δ)
  set P := algebraMap (Ks δ) L (qinv δ)
  have hQP : Q * P = 1 := by simp only [Q, P, ← map_mul, q_mul_qinv, map_one]
  have e : (Q + P) ^ 2 = (Q ^ 2 + 1) * (P ^ 2 + 1) := by
    linear_combination (1 - Q * P) * hQP
  rw [e]
  calc z * zbar * ((Q ^ 2 + 1) * (P ^ 2 + 1))
      = (z * (Q ^ 2 + 1)) * (zbar * (P ^ 2 + 1)) := by ring
    _ = Q ^ 3 * P ^ 3 := by rw [hz, hzbar]
    _ = 1 := by rw [← mul_pow, hQP, one_pow]

/-- C5: the half-twist eigenvalues `s` and `−s̄` on `3 ⊗ 3` multiply to `−1`, and their sum
`s − s̄` is bar-odd. -/
theorem half_twist_eigen_parity :
    s δ * (-sbar δ) = -1 ∧ bar δ (s δ - sbar δ) = -(s δ - sbar δ) := by
  refine ⟨by rw [mul_neg, s_mul_sbar], ?_⟩
  rw [map_sub, bar_root, bar_sbar]; ring

/-- Round trip of `α` (`RESULTS-roundtrip`, T1 and T2): `([9][10])² α ᾱ = 1` and
`[9][10] (α + ᾱ) = δ² − 2`, both in the vacuum ring. -/
theorem alpha_norm_trace {L : Type*} [CommRing L] [Algebra (Ks δ) L] (α αbar : L)
    (hα : algebraMap (Ks δ) L (qint δ 9 * qint δ 10) * α = algebraMap (Ks δ) L (qinv δ))
    (hαbar : algebraMap (Ks δ) L (qint δ 9 * qint δ 10) * αbar = algebraMap (Ks δ) L (q δ)) :
    algebraMap (Ks δ) L (qint δ 9 * qint δ 10) ^ 2 * (α * αbar) = 1 ∧
      algebraMap (Ks δ) L (qint δ 9 * qint δ 10) * (α + αbar)
        = algebraMap (Ks δ) L (ι δ (δ ^ 2 - 2)) := by
  set d := algebraMap (Ks δ) L (qint δ 9 * qint δ 10)
  constructor
  · calc d ^ 2 * (α * αbar) = (d * α) * (d * αbar) := by ring
      _ = 1 := by rw [hα, hαbar, ← map_mul, mul_comm, q_mul_qinv, map_one]
  · rw [mul_add, hα, hαbar, ← map_add, add_comm, q_add_qinv]

end QOU.Observations.CoulombReebReturn
