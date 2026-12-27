import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.ExistsTendstoBav

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `integral_bav`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 integral_bav
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}
variable [IsFiniteMeasure μ]

omit [IsFiniteMeasure μ] in
/-- Averaging keeps the integral. -/
lemma integral_bav (hφ : MeasurePreserving φ μ μ) (hf : Integrable f μ) {n : ℕ} (hn : 0 < n) :
    ∫ x, bav φ n f x ∂μ = ∫ x, f x ∂μ := by
  have h1 : ∀ k, ∫ x, f (φ^[k] x) ∂μ = ∫ x, f x ∂μ := fun k => by
    have hk := hφ.iterate k
    conv_rhs => rw [← hk.map_eq]
    rw [integral_map hk.measurable.aemeasurable (by rw [hk.map_eq]; exact hf.1)]
  have h2 : ∀ k ∈ Finset.range n, Integrable (fun x => f (φ^[k] x)) μ := fun k _ =>
    (hφ.iterate k).integrable_comp_of_integrable hf
  unfold bav
  rw [integral_const_mul, integral_finset_sum _ h2]
  simp only [h1]
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← mul_assoc,
    inv_mul_cancel₀ (Nat.cast_ne_zero.2 hn.ne'), one_mul]

end MathlibExt.KhesinClosed
