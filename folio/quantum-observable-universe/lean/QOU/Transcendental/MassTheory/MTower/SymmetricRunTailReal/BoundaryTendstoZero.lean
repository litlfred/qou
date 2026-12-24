import QOU.Transcendental.MassTheory.MTower.SymmetricRunTailReal.SummableTauMul

/-!
# `SymmetricRunTailReal`, step 2 of 3: `boundary_tendsto_zero`

Split from `QOU.Transcendental.MassTheory.MTower.SymmetricRunTailReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SymmetricRunTailReal.lean`.

Archimedean step: T2 boundary_tendsto_zero
-/

set_option autoImplicit false
namespace QOU.MTower.SymmetricRunTail

open Finset QOU.MTower.ColourTailBound QOU.Core.QStepIdentities Filter Topology

variable {q : ℝ}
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

end QOU.MTower.SymmetricRunTail
