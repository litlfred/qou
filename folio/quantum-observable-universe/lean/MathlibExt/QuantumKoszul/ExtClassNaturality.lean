import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExtClass
import Mathlib.Algebra.Homology.DerivedCategory.FullyFaithful

/-!
# The class of a short exact sequence is natural

For a morphism `φ : S ⟶ S'` of short exact sequences, `[S]` followed by `φ₁` is `φ₃` followed by `[S']`.
-/

set_option autoImplicit false

open CategoryTheory Abelian Category Limits Pretriangulated DerivedCategory

namespace MathlibExt.QuantumKoszul

universe w v u

variable {C : Type u} [Category.{v} C] [Abelian C] [HasExt.{w} C]

theorem extClass_naturality {S S' : ShortComplex C} (hS : S.ShortExact) (hS' : S'.ShortExact) (φ : S ⟶ S') :
    hS.extClass.comp (Ext.mk₀ φ.τ₁) (add_zero 1) = (Ext.mk₀ φ.τ₃).comp hS'.extClass (zero_add 1) := by
  letI := HasDerivedCategory.standard C
  obtain ⟨ψ, h₂, h₃⟩ := complete_distinguished_triangle_morphism _ _ hS.singleTriangle_distinguished
    hS'.singleTriangle_distinguished ((singleFunctor C 0).map φ.τ₁) ((singleFunctor C 0).map φ.τ₂) (by
      dsimp [ShortComplex.ShortExact.singleTriangle]
      rw [← Functor.map_comp, ← Functor.map_comp, φ.comm₁₂])
  have hψ : ψ = (singleFunctor C 0).map φ.τ₃ := by
    obtain ⟨u, rfl⟩ := (singleFunctor C 0).map_surjective ψ
    dsimp [ShortComplex.ShortExact.singleTriangle] at h₂
    rw [← Functor.map_comp, ← Functor.map_comp] at h₂
    have hu := (singleFunctor C 0).map_injective h₂
    haveI := hS.epi_g
    rw [φ.comm₂₃] at hu
    rw [(cancel_epi S.g).1 hu]
  ext
  simp only [Ext.comp_hom, Ext.mk₀_hom, ShortComplex.ShortExact.extClass_hom, ShiftedHom.mk₀_comp, ShiftedHom.comp_mk₀]
  subst hψ
  exact h₃

end MathlibExt.QuantumKoszul
