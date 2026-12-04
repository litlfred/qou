import QOU.MassTheory.MTower.ContactSpectralFunctional
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Construction B: `Real.log` & `tsum` Slot Spectral Bounds (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/ContactSpectralFunctional.lean`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ContactSpectralFunctional

/-- `k · ln x = ln (xᵏ)` with a numeral `k`. -/
theorem nat_mul_log (k : ℕ) (x : ℝ) : (k : ℝ) * Real.log x = Real.log (x ^ k) :=
  (Real.log_pow x k).symm

theorem triangle_sub_pairwise {z : ℝ} (hz : 0 < z) :
    2 * Real.log (1 + 3 * z) < 3 * Real.log (1 + 2 * z) := by
  have e1 := nat_mul_log 2 (1 + 3 * z)
  have e2 := nat_mul_log 3 (1 + 2 * z)
  push_cast at e1 e2
  rw [e1, e2]
  exact Real.log_lt_log (by positivity) (triangle_poly_sub_pairwise hz)

theorem tetra_sub_pairwise {z : ℝ} (hz : 0 < z) :
    3 * Real.log (1 + 4 * z) < 6 * Real.log (1 + 2 * z) := by
  have h : Real.log (1 + 4 * z) < 2 * Real.log (1 + 2 * z) := by
    have e2 := nat_mul_log 2 (1 + 2 * z)
    push_cast at e2
    rw [e2]
    exact Real.log_lt_log (by positivity) (tetra_poly_sub_pairwise hz)
  linarith

theorem four_body_pos {z : ℝ} (hz : 0 < z) :
    8 * Real.log (1 + 3 * z) < 3 * Real.log (1 + 4 * z) + 6 * Real.log (1 + 2 * z) := by
  have e1 := nat_mul_log 8 (1 + 3 * z)
  have e2 := nat_mul_log 3 (1 + 4 * z)
  have e3 := nat_mul_log 6 (1 + 2 * z)
  push_cast at e1 e2 e3
  rw [e1, e2, e3, ← Real.log_mul (by positivity) (by positivity)]
  exact Real.log_lt_log (by positivity) (four_body_poly_pos hz)

theorem sum_triangle_sub_pairwise {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 2 * Real.log (1 + 3 * z i) < 3 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hS (fun i hi => triangle_sub_pairwise (hz i hi))

theorem sum_tetra_sub_pairwise {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 3 * Real.log (1 + 4 * z i) < 6 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hS (fun i hi => tetra_sub_pairwise (hz i hi))

private theorem slot_units {q s : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (m : ℕ) :
    IsUnit q ∧ IsUnit (1 + slotEps q m * s) := by
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr (by linarith)
  have he := slotEps_pos hq hu m
  exact ⟨hu, isUnit_iff_ne_zero.mpr (by positivity)⟩

private theorem slotZ_pos_real {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (m : ℕ) :
    0 < slotZ q s c m :=
  slotZ_pos hq (slot_units hq hs m).1 hs hc m (slot_units hq hs m).2

private theorem slotZ_le_real {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 ≤ c) (m : ℕ) :
    slotZ q s c m ≤ c * slotEps q m :=
  slotZ_le hq (slot_units hq hs m).1 hs hc m (slot_units hq hs m).2

theorem summable_slotEps {q : ℝ} (hq : 1 < q) : Summable (slotEps q) := by
  have hq0 : 0 < q⁻¹ := inv_pos.mpr (by linarith)
  have hq1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg : Summable (fun m : ℕ => q⁻¹ * (q⁻¹ ^ 2) ^ m) :=
    (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
  convert hg using 1
  funext m
  unfold slotEps
  rw [Ring.inverse_eq_inv', pow_succ, pow_mul]; ring

theorem summable_log_level {q s c k : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (hk : 0 ≤ k) :
    Summable (fun m => Real.log (1 + k * slotZ q s c m)) := by
  refine Summable.of_nonneg_of_le (fun m => ?_) (fun m => ?_)
    ((summable_slotEps hq).mul_left (k * c))
  · have := slotZ_pos_real hq hs hc m
    exact Real.log_nonneg (by nlinarith)
  · have hz := slotZ_pos_real hq hs hc m
    have hle := slotZ_le_real hq hs hc.le m
    have h1 := Real.log_le_sub_one_of_pos (show 0 < 1 + k * slotZ q s c m by positivity)
    nlinarith

/-- **B3, infinite sum.** `Σ'_m 2 ln(1 + 3z_m) < 3 Σ'_m ln(1 + 2z_m)`: `B(K₃) < 3 B(K₂)`. -/
theorem tsum_triangle_sub_pairwise {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) :
    ∑' m, 2 * Real.log (1 + 3 * slotZ q s c m) <
      3 * ∑' m, Real.log (1 + 2 * slotZ q s c m) := by
  rw [← tsum_mul_left]
  exact Summable.tsum_lt_tsum (i := 0)
    (fun m => (triangle_sub_pairwise (slotZ_pos_real hq hs hc m)).le)
    (triangle_sub_pairwise (slotZ_pos_real hq hs hc 0))
    ((summable_log_level hq hs hc (by norm_num)).mul_left 2)
    ((summable_log_level hq hs hc (by norm_num)).mul_left 3)

/-- **B3, infinite sum.** `Σ'_m 3 ln(1 + 4z_m) < 6 Σ'_m ln(1 + 2z_m)`: `B(K₄) < 6 B(K₂)`. -/
theorem tsum_tetra_sub_pairwise {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) :
    ∑' m, 3 * Real.log (1 + 4 * slotZ q s c m) <
      6 * ∑' m, Real.log (1 + 2 * slotZ q s c m) := by
  rw [← tsum_mul_left]
  exact Summable.tsum_lt_tsum (i := 0)
    (fun m => (tetra_sub_pairwise (slotZ_pos_real hq hs hc m)).le)
    (tetra_sub_pairwise (slotZ_pos_real hq hs hc 0))
    ((summable_log_level hq hs hc (by norm_num)).mul_left 3)
    ((summable_log_level hq hs hc (by norm_num)).mul_left 6)

end QOU.MassTheory.MTower.ContactSpectralFunctional
