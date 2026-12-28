import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmulUpper
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Topology.MetricSpace.Thickening

/-!
# A tube around an axis in an invariant open set

Archimedean step: T1 exists_axis_tube
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Metric
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **A tube around the axis.** An open set that contains the geodesic from `0` to `∞` contains a tube around it modulo a loxodromic element with
this axis: every point of the tube is moved by a power of the element to a compact part of the set. -/
theorem exists_axis_tube {O : Set (Fin 3 → ℝ)} (hO : IsOpen O) (haxis : ∀ t : ℝ, 0 < t → ![0, 0, t] ∈ O) {g : SL2C} (h10 : g 1 0 = 0) (h01 : g 0 1 = 0)
    (hg : 1 < Complex.normSq (g 0 0)) :
    ∃ κ : ℝ, 0 < κ ∧ ∃ A ⊆ O, IsCompact A ∧ ∀ p ∈ upperHalfSpace, κ * (p 0 ^ 2 + p 1 ^ 2) ≤ p 2 ^ 2 → ∃ n : ℤ, g ^ n • p ∈ A := by
  set R := Complex.normSq (g 0 0) with hR
  let K : Set (Fin 3 → ℝ) := (fun t : ℝ => ![0, 0, t]) '' Icc 1 R
  have hK : IsCompact K := isCompact_Icc.image (continuous_pi fun j => by fin_cases j <;> first | exact continuous_const | exact continuous_id)
  have hKO : K ⊆ O := by
    rintro _ ⟨t, ht, rfl⟩
    exact haxis t (one_pos.trans_le ht.1)
  obtain ⟨ρ, hρ, hρO⟩ := hK.exists_cthickening_subset_open hO hKO
  have hR0 : 0 < R := one_pos.trans hg
  refine ⟨(R / ρ) ^ 2, by positivity, _, hρO, hK.cthickening, fun p hp hκ => ?_⟩
  have hp' : 0 < p 2 := hp
  -- the action of a power
  have hstep : ∀ q ∈ upperHalfSpace, (g • q) 0 ^ 2 + (g • q) 1 ^ 2 = R ^ 2 * (q 0 ^ 2 + q 1 ^ 2) ∧ (g • q) 2 = R * q 2 := fun q hq => by
    obtain ⟨h1, h2⟩ := smul_of_upper h10 hq
    refine ⟨?_, h2⟩
    have := congrArg Complex.normSq h1
    rw [h01, add_zero, map_mul, map_mul, Complex.normSq_mk ((g • q) 0), Complex.normSq_mk (q 0)] at this
    linear_combination this
  have hpow : ∀ n : ℤ, g ^ n • p ∈ upperHalfSpace ∧ (g ^ n • p) 0 ^ 2 + (g ^ n • p) 1 ^ 2 = (R ^ n) ^ 2 * (p 0 ^ 2 + p 1 ^ 2) ∧ (g ^ n • p) 2 = R ^ n * p 2 := fun n => by
    have hm : ∀ n : ℤ, g ^ n • p ∈ upperHalfSpace := fun n => (mobiusSMul_mem_iff _ p).2 hp
    refine ⟨hm n, ?_⟩
    induction n using Int.induction_on with
    | zero => simp
    | succ n ih =>
      obtain ⟨a, b⟩ := hstep _ (hm n)
      have e : g ^ ((n : ℤ) + 1) • p = g • (g ^ (n : ℤ) • p) := by rw [← mul_smul, add_comm, zpow_one_add]
      rw [e, a, b, ih.1, ih.2, zpow_add_one₀ hR0.ne']
      constructor <;> ring
    | pred n ih =>
      obtain ⟨a, b⟩ := hstep _ (hm (-n - 1))
      have e : g ^ (-(n : ℤ)) • p = g • (g ^ (-(n : ℤ) - 1) • p) := by rw [← mul_smul, ← zpow_one_add]; congr 2; ring
      rw [e, a, b, show (R : ℝ) ^ (-(n : ℤ)) = R ^ (-(n : ℤ) - 1) * R by rw [← zpow_add_one₀ hR0.ne']; congr 1; ring] at ih
      constructor
      · have := ih.1
        exact mul_left_cancel₀ (pow_pos hR0 2).ne' (by linear_combination this)
      · exact mul_left_cancel₀ hR0.ne' (by linear_combination ih.2)
  obtain ⟨m, hm⟩ := exists_mem_Ico_zpow hp' hg
  obtain ⟨hu, h1, h2⟩ := hpow (-m)
  have hRm : 0 < R ^ m := zpow_pos hR0 m
  have hr : R ^ (-m) * R ^ m = 1 := by rw [← zpow_add₀ hR0.ne', neg_add_cancel, zpow_zero]
  have hi : 0 < R ^ (-m) := zpow_pos hR0 _
  have h3 : (g ^ (-m) • p) 2 ∈ Icc 1 R := by
    rw [h2]
    constructor
    · rw [← hr]; exact mul_le_mul_of_nonneg_left hm.1 hi.le
    · calc R ^ (-m) * p 2 ≤ R ^ (-m) * R ^ (m + 1) := mul_le_mul_of_nonneg_left hm.2.le hi.le
        _ = R := by rw [← zpow_add₀ hR0.ne']; simp
  have h4 : (g ^ (-m) • p) 0 ^ 2 + (g ^ (-m) • p) 1 ^ 2 ≤ ρ ^ 2 := by
    have a1 : (R / ρ) ^ 2 * ((g ^ (-m) • p) 0 ^ 2 + (g ^ (-m) • p) 1 ^ 2) ≤ (g ^ (-m) • p) 2 ^ 2 := by
      rw [h1, h2, mul_pow]
      nlinarith [mul_le_mul_of_nonneg_left hκ (sq_nonneg (R ^ (-m)))]
    have a2 : (g ^ (-m) • p) 2 ^ 2 ≤ R ^ 2 := pow_le_pow_left₀ (by linarith [h3.1]) h3.2 2
    have a3 := a1.trans a2
    rw [div_pow, div_mul_eq_mul_div, div_le_iff₀ (by positivity)] at a3
    exact le_of_mul_le_mul_left a3 (by positivity)
  refine ⟨-m, mem_cthickening_of_dist_le _ _ ρ _ ⟨_, h3, rfl⟩ ?_⟩
  generalize g ^ (-m) • p = q at *
  refine (dist_pi_le_iff hρ.le).2 fun i => ?_
  fin_cases i
  · show |q 0 - 0| ≤ ρ
    rw [sub_zero]; exact abs_le_of_sq_le_sq (by nlinarith [sq_nonneg (q 1)]) hρ.le
  · show |q 1 - 0| ≤ ρ
    rw [sub_zero]; exact abs_le_of_sq_le_sq (by nlinarith [sq_nonneg (q 0)]) hρ.le
  · show |q 2 - q 2| ≤ ρ
    rw [sub_self, abs_zero]; exact hρ.le

end QOU.HyperbolicVolume.Neumann
