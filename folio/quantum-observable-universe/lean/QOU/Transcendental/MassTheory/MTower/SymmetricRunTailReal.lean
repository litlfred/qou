import QOU.MassTheory.MTower.SymmetricRunTail
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Premise A3 — Infinite Colour Limit (`ℝ`, `Tendsto` / `tsum`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SymmetricRunTail.lean`.
-/

set_option autoImplicit false

namespace QOU.MTower.SymmetricRunTail

open Finset QOU.MTower.ColourTailBound QOU.Core.QStepIdentities Filter Topology

variable {q : ℝ}

/-- Over `ℝ` with `q > 1`, the unit hypotheses of the ring core hold. -/
private theorem real_units (hq : 1 < q) :
    IsUnit q ∧ IsUnit (q ^ 2 - 1) ∧ IsUnit (q ^ 2 + 1) ∧
      ∀ j : ℕ, IsUnit (bal (q + Ring.inverse q) (j + 1)) := by
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr (by linarith)
  have hm : IsUnit (q ^ 2 - 1) := isUnit_iff_ne_zero.mpr (by nlinarith)
  have hp : IsUnit (q ^ 2 + 1) := isUnit_iff_ne_zero.mpr (by positivity)
  exact ⟨hu, hm, hp, fun j => isUnit_iff_ne_zero.mpr (bal_pos hq hu hm hp (by omega)).ne'⟩

/-- `Σ τ_k g_k` converges absolutely for bounded `g`. -/
theorem summable_tau_mul (hq : 1 < q) (g : ℕ → ℝ) (C : ℝ) (hg : ∀ k, |g k| ≤ C) :
    Summable fun k => tau q k * g k := by
  obtain ⟨hu, hm, hp, -⟩ := real_units hq
  obtain ⟨hr0, hr1⟩ := ratio_lt_one hq hu hm hp
  have hgeom : Summable fun k => C * (q * Ring.inverse (q - Ring.inverse q) *
      (q * Ring.inverse (q + Ring.inverse q)) ^ k) :=
    ((summable_geometric_of_lt_one hr0 hr1).mul_left _).mul_left _
  refine Summable.of_norm_bounded hgeom fun k => ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (tau_nonneg' hq hu hm hp k)]
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hg 0)
  calc tau q k * |g k| ≤ tau q k * C := mul_le_mul_of_nonneg_left (hg k) (tau_nonneg' hq hu hm hp k)
    _ ≤ (q * Ring.inverse (q - Ring.inverse q) * (q * Ring.inverse (q + Ring.inverse q)) ^ k) * C :=
        mul_le_mul_of_nonneg_right (tau_le_geom hq hu hm hp k) hC
    _ = C * (q * Ring.inverse (q - Ring.inverse q) * (q * Ring.inverse (q + Ring.inverse q)) ^ k) := by
        ring

/-- **The boundary term vanishes:** `τ_K Σ_{k≤K} g_k → 0`. -/
theorem boundary_tendsto_zero (hq : 1 < q) (g : ℕ → ℝ) (C : ℝ) (hg : ∀ k, |g k| ≤ C) :
    Tendsto (fun K => tau q K * ∑ k ∈ range (K + 1), g k) atTop (𝓝 0) := by
  obtain ⟨hu, hm, hp, -⟩ := real_units hq
  obtain ⟨hr0, hr1⟩ := ratio_lt_one hq hu hm hp
  set r := q * Ring.inverse (q + Ring.inverse q)
  have hbound : ∀ K : ℕ, ‖tau q K * ∑ k ∈ range (K + 1), g k‖ ≤
      C * (q * Ring.inverse (q - Ring.inverse q)) * (((K : ℝ) * r ^ K) + r ^ K) := by
    intro K
    rw [Real.norm_eq_abs]
    exact boundary_term_abs_le hq hu hm hp g C hg K
  refine squeeze_zero_norm hbound ?_
  have h1 : Tendsto (fun K : ℕ => (K : ℝ) * r ^ K) atTop (𝓝 0) :=
    tendsto_self_mul_const_pow_of_lt_one hr0 hr1
  have h2 : Tendsto (fun K : ℕ => r ^ K) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1
  have := (h1.add h2).const_mul (C * (q * Ring.inverse (q - Ring.inverse q)))
  simpa using this

/-- **The infinite limit of the tail-sum identity:** the expected accumulated cost along the
symmetric run converges to `Σ'_k τ_k g_k`. -/
theorem tail_sum_limit (hq : 1 < q) (g : ℕ → ℝ) (C : ℝ) (hg : ∀ k, |g k| ≤ C) :
    Tendsto (fun Kn => ∑ m ∈ range Kn, (tau q m * pDown q m) * ∑ k ∈ range (m + 1), g k) atTop
      (𝓝 (∑' k, tau q k * g k)) := by
  have hS := (summable_tau_mul hq g C hg).hasSum.tendsto_sum_nat
  have hS1 : Tendsto (fun Kn => ∑ k ∈ range (Kn + 1), tau q k * g k) atTop
      (𝓝 (∑' k, tau q k * g k)) := hS.comp (tendsto_add_atTop_nat 1)
  have hB := boundary_tendsto_zero hq g C hg
  have := hS1.sub hB
  rw [sub_zero] at this
  refine this.congr fun Kn => ?_
  obtain ⟨hu, hm, hp, hb⟩ := real_units hq
  rw [expected_run_cost hu hm hp hb g Kn]; ring

end QOU.MTower.SymmetricRunTail
