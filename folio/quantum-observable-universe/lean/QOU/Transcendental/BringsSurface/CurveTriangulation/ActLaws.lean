import QOU.Transcendental.BringsSurface.CurveTriangulation.InvariantKappa

/-!
# The permutations act as a group

Archimedean step: T3 `IsModel.act_laws`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The permutations act as a group, and a permutation that fixes a point rescales its coordinates. -/
theorem IsModel.act_laws (h : IsModel E) (S : Symmetries E) : (∀ x, S.act 1 x = x) ∧
    (∀ g k x, S.act (g * k) x = S.act g (S.act k x)) ∧ (∀ g x, S.act g⁻¹ (S.act g x) = x) ∧
    ∀ g x, S.act g x = x → ∃ l : ℂ, l ≠ 0 ∧ E x ∘ g = l • E x := by
  have h1 : ∀ x, S.act 1 x = x := fun x => by
    obtain ⟨c, hc, h1⟩ := S.act_spec 1 x
    exact h.eq_of (v := E x) one_ne_zero h1 (one_smul _ _).symm
  have h2 : ∀ g k x, S.act (g * k) x = S.act g (S.act k x) := fun g k x => by
    obtain ⟨c, hc, h1⟩ := S.act_spec (g * k) x
    obtain ⟨d, hd, h2⟩ := S.act_spec k x
    obtain ⟨e, he, h3⟩ := S.act_spec g (S.act k x)
    refine h.eq_of (v := E x ∘ ((g * k)⁻¹ : Perm (Fin 5))) (d := e * d) (mul_ne_zero he hd) h1 (h3.trans ?_)
    rw [h2, mul_smul]; rfl
  refine ⟨h1, h2, fun g x => by rw [← h2, inv_mul_cancel, h1], fun g x hg => ?_⟩
  obtain ⟨c, hc, h3⟩ := S.act_spec g x
  rw [hg] at h3
  refine ⟨c, hc, funext fun i => ?_⟩
  have := congrFun h3 (g i)
  simpa using this

end QOU.Brings.CurveChambers
