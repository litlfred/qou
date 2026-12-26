/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.IsEmbeddingQuotDiv

set_option autoImplicit false

/-!
# The meromorphic functions on a projective curve: `aeval_ofMap`

Archimedean step: T3 `aeval_ofMap`
-/

open Filter Topology RiemannRoch MvPolynomial

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section relations

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X] {ι : Type*}
  {F : X → X → ι → ℂ} (h : IsEmbedding F)

theorem aeval_ofMap {f : ι → X → ℂ} (hf : ∀ i p, MeroAt (f i) p) (P : MvPolynomial ι ℂ) :
    ∃ hP, aeval (fun i => MeroFun.ofMap (f i) (hf i)) P = MeroFun.ofMap (fun x => eval (fun i => f i x) P) hP := by
  induction P using MvPolynomial.induction_on with
  | C a => exact ⟨fun p => by simpa using mero_const a p, by simp only [aeval_C, eval_C, MeroFun.algebraMap_eq]⟩
  | add P Q hP hQ =>
    obtain ⟨a, ha⟩ := hP
    obtain ⟨b, hb⟩ := hQ
    simp only [map_add, ha, hb]
    exact ⟨fun p => MeromorphicAt.add (a p) (b p), rfl⟩
  | mul_X P i hP =>
    obtain ⟨a, ha⟩ := hP
    simp only [map_mul, ha, aeval_X, eval_X]
    exact ⟨fun p => MeromorphicAt.mul (a p) (hf i p), rfl⟩

end relations

end RiemannSurfaceField
