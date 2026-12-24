import MathlibExt.QuantumCasimir.Comparison

/-!
# A natural family together with the weight projections

`OpSystem.withP`: a natural family of operators on the finite-dimensional modules, enlarged by the projections `P_μ` to the weight spaces. An isomorphism that
carries one enlarged family to another also carries weight spaces to weight spaces.

Base ring: a field.
-/

set_option autoImplicit false

universe u

namespace QuantumWeight.QWt

variable {I J : Type} [DecidableEq I] [Fintype I] {K : Type u} [Field K] {q : Kˣ} {a : I → I → ℤ} {d : I → ℕ}

/-- The family with the weight projections. -/
def OpSystem.withP (𝒮 : OpSystem (K := K) J q a d) : OpSystem (K := K) (J ⊕ (I → ℤ)) q a d where
  T ρ t := 𝒮.T ρ (fun j => t (Sum.inl j)) ∧ ∀ μ, t (Sum.inr μ) = ρ.P μ
  nat := fun {V W _ _ _ _ _ _ ρ σ t s} ht hs f hf j x => by
    rcases j with j | μ
    · exact 𝒮.nat ht.1 hs.1 hf j x
    · rw [ht.2, hs.2]; exact hf.P μ x
  summand := fun {V W _ _ _ _ ρ σ t} ht {i p} hi hp hpi =>
    ⟨𝒮.summand ht.1 hi hp hpi, fun μ => LinearMap.ext fun x => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, ht.2, hp.P]
      exact congrArg (σ.P μ) (LinearMap.congr_fun hpi x)⟩

end QuantumWeight.QWt
