/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingTendstoRatio

set_option autoImplicit false

/-!
# Embeddings in a projective space: `exists_order_one`

Archimedean step: T3 `exists_order_one`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*}

namespace IsEmbedding

variable {F : X → X → ι → ℂ} (h : IsEmbedding F)

include h

/-- At each point some quotient of two coordinates, minus its value, is meromorphic of order `1`. -/
theorem exists_order_one (p : X) : ∃ i j, F p p j ≠ 0 ∧
    MeroAt (ratio F i j - fun _ => F p p i / F p p j) p ∧ orderAt (ratio F i j - fun _ => F p p i / F p p j) p = 1 := by
  obtain ⟨i, j, hj, hd⟩ := h.immersion p
  refine ⟨i, j, hj, mero_sub (h.mero_ratio i j p) (mero_const _ p), ?_⟩
  set A := coordFun p fun x => F p x i
  set B := coordFun p fun x => F p x j
  set z := chartAt ℂ p p
  have hA : A z = F p p i := congrArg (F p · i) ((chartAt ℂ p).left_inv (mem_chart_source ℂ p))
  have hB : B z = F p p j := congrArg (F p · j) ((chartAt ℂ p).left_inv (mem_chart_source ℂ p))
  have hB0 : B z ≠ 0 := by rwa [hB]
  have h1 : orderAt (ratio F i j - fun _ => F p p i / F p p j) p =
      meromorphicOrderAt (fun w => A w / B w - A z / B z) z := by
    refine (orderAt_congr (g := fun x => F p x i / F p x j - F p p i / F p p j) ?_).trans ?_
    · exact nhdsWithin_le_nhds ((h.ratio_eventuallyEq p i j).mono fun x hx => congrArg (· - F p p i / F p p j) hx)
    · rw [hA, hB]; rfl
  have h2 : AnalyticAt ℂ (fun w => A w / B w - A z / B z) z :=
    ((h.holo p i).div (h.holo p j) hB0).sub analyticAt_const
  have h3 : HasDerivAt (fun w => A w / B w - A z / B z) ((deriv A z * B z - A z * deriv B z) / B z ^ 2) z :=
    ((h.holo p i).differentiableAt.hasDerivAt.div (h.holo p j).differentiableAt.hasDerivAt hB0).sub_const _
  rw [h1]
  refine order_simple_zero h2 (sub_self _) ?_
  rw [h3.deriv, hA, hB]
  rw [← hA, ← hB] at hd ⊢
  exact div_ne_zero hd (pow_ne_zero 2 hB0)

end IsEmbedding

end RiemannSurfaceField
