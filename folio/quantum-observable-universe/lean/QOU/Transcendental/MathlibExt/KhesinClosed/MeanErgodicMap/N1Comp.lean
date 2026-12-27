import QOU.Transcendental.MathlibExt.AsymptoticLinking.MeanErgodicFlow

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `n1_comp`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 n1_comp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}

/-- The average `n⁻¹ ∑_{k<n} f (φᵏ x)`. -/
noncomputable def bav (φ : Ω → Ω) (n : ℕ) (f : Ω → ℝ) (x : Ω) : ℝ :=
  (n : ℝ)⁻¹ * ∑ k ∈ Finset.range n, f (φ^[k] x)

lemma n1_comp (hφ : MeasurePreserving φ μ μ) (hf : AEStronglyMeasurable f μ) :
    n1 μ (fun x => f (φ x)) = n1 μ f := by
  unfold n1
  conv_rhs => rw [← hφ.map_eq]
  rw [lintegral_map' (by rw [hφ.map_eq]; exact hf.enorm) hφ.measurable.aemeasurable]

end MathlibExt.KhesinClosed
