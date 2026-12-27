import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.N1ConstMul

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `n1_bav_le`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 n1_bav_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}

/-- Averaging does not increase the `L¹` size. -/
lemma n1_bav_le (hφ : MeasurePreserving φ μ μ) (hf : AEStronglyMeasurable f μ) (n : ℕ) :
    n1 μ (bav φ n f) ≤ n1 μ f := by
  unfold bav
  rw [n1_const_mul]
  have h1 : n1 μ (fun x => ∑ k ∈ Finset.range n, f (φ^[k] x)) ≤ n * n1 μ f := by
    refine (n1_sum_le (F := fun k x => f (φ^[k] x)) _ fun k _ =>
      hf.comp_measurePreserving (hφ.iterate k)).trans (le_of_eq ?_)
    rw [Finset.sum_congr rfl fun k _ => n1_comp (hφ.iterate k) hf, Finset.sum_const,
      Finset.card_range, nsmul_eq_mul]
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  refine (mul_le_mul_left' h1 _).trans (le_of_eq ?_)
  have hn' : (0 : ℝ) < n := Nat.cast_pos.2 hn
  rw [← mul_assoc, Real.enorm_eq_ofReal (inv_nonneg.2 hn'.le), ← ENNReal.ofReal_natCast,
    ← ENNReal.ofReal_mul (inv_nonneg.2 hn'.le), inv_mul_cancel₀ hn'.ne', ENNReal.ofReal_one,
        one_mul]

end MathlibExt.KhesinClosed
