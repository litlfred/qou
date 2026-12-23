import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Integrals that depend smoothly on a parameter

`p ↦ ∫ k(z) (Φ p (φ z)) dμ(z)` is of class `Cⁿ` when `Φ` is, for an integrable operator-valued `k` and `Φ` with compact support in the
second variable.

Archimedean step: T3 smooth dependence on a parameter

-- Ref: [0406276v1] D. DeTurck, H. Gluck, §§5–7 (used there without proof).
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology
open scoped Convolution

namespace QOU.FluidDynamics

variable {M : Type*} [MeasurableSpace M] {μ : Measure M}
variable {P G E F : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [NormedAddCommGroup G] [NormedSpace ℝ G] [MeasurableSpace G]
  [BorelSpace G] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- **Smooth dependence on a parameter.** -/
theorem contDiffOn_integral {φ : M → G} (hφ : MeasurableEmbedding φ) {k : M → E →L[ℝ] F} (hk : Integrable k μ) {n : ℕ∞} {s : Set P}
    (hs : IsOpen s) {K : Set G} (hK : IsCompact K) {Φ : P → G → E} (h0 : ∀ p x, p ∈ s → x ∉ K → Φ p x = 0)
    (hΦ : ContDiffOn ℝ n (Function.uncurry Φ) (s ×ˢ univ)) : ContDiffOn ℝ n (fun p => ∫ z, k z (Φ p (φ z)) ∂μ) s := by
  let f : G → E →L[ℝ] F := Function.extend φ k 0
  have hf : LocallyIntegrable f (μ.map φ) := by
    refine Integrable.locallyIntegrable ((hφ.integrable_map_iff).2 (hk.congr (Eventually.of_forall fun z => ?_)))
    exact (hφ.injective.extend_apply k 0 z).symm
  have h := contDiffOn_convolution_right_with_param (𝕜 := ℝ) (μ := μ.map φ) (n := n) (ContinuousLinearMap.id ℝ (E →L[ℝ] F))
    (g := fun p x => Φ p (-x)) hs hK.neg (fun p x hp hx => h0 p _ hp (by simpa using hx)) hf
    (hΦ.comp (ContDiff.contDiffOn (s := s ×ˢ univ) (f := fun q : P × G => (q.1, -q.2)) (by fun_prop)) fun q hq => ⟨hq.1, mem_univ _⟩)
  have h2 := h.comp (contDiff_id.prodMk (contDiff_const (c := (0 : G)))).contDiffOn fun p hp => (⟨hp, mem_univ _⟩ : (p, (0 : G)) ∈ s ×ˢ univ)
  refine h2.congr fun p _ => ?_
  simp only [Function.comp, convolution_def, ContinuousLinearMap.id_apply, zero_sub, neg_neg, id]
  rw [hφ.integral_map]
  exact integral_congr_ae (Eventually.of_forall fun z => by simp only [f, hφ.injective.extend_apply])

end QOU.FluidDynamics
