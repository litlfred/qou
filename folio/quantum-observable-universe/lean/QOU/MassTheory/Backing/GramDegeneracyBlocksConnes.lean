import Mathlib.Analysis.Seminorm
import Mathlib.Analysis.RCLike.Basic

/-!
# A seminorm kernel that separates two states makes the Connes supremum unbounded

Backs `prop:gram-degeneracy-blocks-connes`.  `E` is the algebra of observables, viewed
as a vector space over `𝕜 = ℝ` or `ℂ`; `L` is a seminorm on `E`; the states `φ`, `ψ`
enter only as linear functionals.  If `L k = 0` and `φ k ≠ ψ k`, then for every real
bound `M` some admissible `b` (`L b ≤ 1`) has `‖φ b - ψ b‖ > M`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/gram-degeneracy-blocks-connes.md
-/

namespace QOU.MassTheory.Backing.GramDegeneracyBlocksConnes

variable {𝕜 E : Type*} [RCLike 𝕜] [AddCommGroup E] [Module 𝕜 E]

/-- The unit ball of a seminorm is invariant under translation along its kernel
(Step 1 of the proof). -/
theorem admissible_add_smul_kernel (L : Seminorm 𝕜 E) {a k : E} (hk : L k = 0)
    (ha : L a ≤ 1) (t : 𝕜) : L (a + t • k) ≤ 1 := by
  calc L (a + t • k) ≤ L a + L (t • k) := map_add_le_add L a (t • k)
    _ = L a := by rw [map_smul_eq_mul, hk, mul_zero, add_zero]
    _ ≤ 1 := ha

/-- **Proposition (`prop:gram-degeneracy-blocks-connes`).**  If `L k = 0` while
`φ k ≠ ψ k`, the Connes supremum `sup {‖φ a - ψ a‖ : L a ≤ 1}` has no upper bound. -/
theorem connes_sup_unbounded (L : Seminorm 𝕜 E) (φ ψ : E →ₗ[𝕜] 𝕜) {k : E}
    (hk : L k = 0) (hsep : φ k ≠ ψ k) (M : ℝ) :
    ∃ b : E, L b ≤ 1 ∧ M < ‖φ b - ψ b‖ := by
  have hδ : 0 < ‖φ k - ψ k‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hsep)
  set t : ℝ := (|M| + 1) / ‖φ k - ψ k‖ with ht
  have ht0 : 0 ≤ t := div_nonneg (by positivity) hδ.le
  refine ⟨(t : 𝕜) • k, ?_, ?_⟩
  · simpa using admissible_add_smul_kernel L hk (a := 0) (by simp) (t : 𝕜)
  · have : ‖φ ((t : 𝕜) • k) - ψ ((t : 𝕜) • k)‖ = |M| + 1 := by
      rw [map_smul, map_smul, ← smul_sub, norm_smul, RCLike.norm_ofReal, abs_of_nonneg ht0,
        ht, div_mul_cancel₀ _ hδ.ne']
    rw [this]
    linarith [le_abs_self M]

end QOU.MassTheory.Backing.GramDegeneracyBlocksConnes
