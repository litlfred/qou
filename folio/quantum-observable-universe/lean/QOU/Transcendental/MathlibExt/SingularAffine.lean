import MathlibExt.SmallSingularChains
import QOU.Transcendental.MathlibExt.LinearSimplexContinuity

/-!
# Singular simplices as an affine simplicial set

The singular simplices `σ : Δⁿ → X` of a topological space form an affine simplicial set
(`MathlibExt.SingularSubdivision.AffineSimplicial`), with pullback `w^* σ = σ ∘ lin w`
(`singular`); the simplices with image in some set of a family `U` form a sieve (`inSets`). So
the subdivision, small-chain and Mayer–Vietoris results of `MathlibExt`, stated for any affine
simplicial set, apply to singular chains. The only topological input is that `lin w` is
continuous (`QOU.Transcendental.MathlibExt.LinearSimplexContinuity`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularAffine

open Set MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains

universe u

/-- The singular simplices of `X`. -/
def singular (X : Type u) [TopologicalSpace X] : AffineSimplicial.{u} where
  S n := C(Δ n, X)
  act w σ := σ.comp (linC w)
  act_vert σ := by ext t; exact congrArg σ (lin_vert _ t)
  act_act u v σ := by ext t; exact congrArg σ (lin_lin u v t)

/-- The singular simplices with image in some `U α`. -/
def inSets {X : Type u} [TopologicalSpace X] {ι : Type*} (U : ι → Set X) : Sieve (singular X) where
  P {n} (σ : C(Δ n, X)) := ∃ α, range σ ⊆ U α
  act_mem w σ h := by
    obtain ⟨α, hα⟩ := h
    exact ⟨α, fun _ ⟨t, ht⟩ => hα ⟨linC w t, ht⟩⟩

end MathlibExt.SingularAffine

end
