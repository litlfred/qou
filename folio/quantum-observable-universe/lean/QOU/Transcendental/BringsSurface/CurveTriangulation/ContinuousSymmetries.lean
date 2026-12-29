import QOU.Transcendental.BringsSurface.CurveTriangulation.KappaLaws

/-!
# The symmetries are continuous

Archimedean step: T3 `IsModel.continuous_symmetries`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The symmetries of the curve are continuous. -/
theorem IsModel.continuous_symmetries [CompactSpace X] [T2Space X] (h : IsModel E) (S : Symmetries E) :
    (∀ g, Continuous (S.act g)) ∧ Continuous S.kappa := by
  refine ⟨fun g => ?_, ?_⟩
  · refine h.continuous_of (fun v => v ∘ (g⁻¹ : Perm (Fin 5))) (by fun_prop) (fun v hv h0 => hv ?_)
      (fun c v hc => ⟨c, hc, rfl⟩) _ (S.act_spec g)
    funext i; have := congrFun h0 (g i); simpa using this
  · refine h.continuous_of conjugate (by unfold conjugate; fun_prop) (fun v hv h0 => hv ?_)
      (fun c v hc => ⟨conj c, (map_ne_zero _).2 hc, funext fun i => by simp [conjugate]⟩) _ S.kappa_spec
    funext i; have := congrFun h0 i; simpa [conjugate] using this

end QOU.Brings.CurveChambers
