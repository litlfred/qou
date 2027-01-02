import QOU.Transcendental.BringsSurface.CurveTriangulation.ActLaws

/-!
# Conjugation is an involution that commutes with the permutations

Archimedean step: T3 `IsModel.kappa_laws`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- Conjugation is an involution and commutes with the permutations. -/
theorem IsModel.kappa_laws (h : IsModel E) (S : Symmetries E) : (∀ x, S.kappa (S.kappa x) = x) ∧
    ∀ g x, S.kappa (S.act g x) = S.act g (S.kappa x) := by
  have csm : ∀ (c : ℂ) (v : Fin 5 → ℂ), conjugate (c • v) = conj c • conjugate v := fun c v => by
    funext i; simp [conjugate]
  refine ⟨fun x => ?_, fun g x => ?_⟩
  · obtain ⟨c, hc, h1⟩ := S.kappa_spec x
    obtain ⟨d, hd, h2⟩ := S.kappa_spec (S.kappa x)
    rw [h1, csm, smul_smul] at h2
    have h3 : conjugate (conjugate (E x)) = E x := by funext i; simp [conjugate]
    exact h.eq_of one_ne_zero (h3 ▸ h2) (one_smul _ _).symm
  · obtain ⟨c, hc, h1⟩ := S.kappa_spec x
    obtain ⟨d, hd, h2⟩ := S.kappa_spec (S.act g x)
    obtain ⟨a, ha, h3⟩ := S.act_spec g x
    obtain ⟨b, hb, h4⟩ := S.act_spec g (S.kappa x)
    rw [h3, csm, smul_smul] at h2
    have h5 : E (S.act g (S.kappa x)) = (b * c) • conjugate (E x ∘ (g⁻¹ : Perm (Fin 5))) := by
      rw [h4, h1, mul_smul]; rfl
    exact h.eq_of (mul_ne_zero hb hc) h2 h5

end QOU.Brings.CurveChambers
