import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep

/-!
# The KZ representation is natural in the algebra

Let `f : A → B` be a continuous homomorphism of algebras that carries the residues `Ω` to `Ω'` and
the simple transpositions `P(s_j)` to `P'(s_j)`. Then it carries the KZ monodromy `θ(σ_j)` to
`θ'(σ_j)`: it carries the transport equation to the transport equation, whose solution is unique.

Archimedean step: T3 `map_kzBraidRepOf_σ`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General Set QOU.MathlibExt.Braid

variable {m : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]

/-- **Naturality of the KZ monodromy.** -/
theorem map_kzBraidRepOf_σ (f : ContinuousAlgHom ℂ A B)
    {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}
    {P' : Equiv.Perm (Fin (m + 1)) →* B} {Ω' : Fin (m + 1) → Fin (m + 1) → B}
    (hΩ : FourT Ω) (hP : Equivariant P Ω) (hΩ' : FourT Ω') (hP' : Equivariant P' Ω')
    (hfΩ : ∀ a b, f (Ω a b) = Ω' a b) (hfP : ∀ j : Fin m, f (P (adjSwap j)) = P' (adjSwap j))
    (κ : ℂ) (j : Fin m) :
    f (kzBraidRepOf hΩ κ hP (σ j) : A) = (kzBraidRepOf hΩ' κ hP' (σ j) : B) := by
  have hform (z u : Fin (m + 1) → ℂ) : f (kzFormOf Ω κ z u) = kzFormOf Ω' κ z u := by
    rw [kzFormOf_apply, kzFormOf_apply, map_smul]
    simp only [kzOpOf, map_sum, map_smul, hfΩ]
  have hU := genFundOf_spec hΩ κ j
  let F : A →L[ℝ] B :=
    ({ toLinearMap := f.toAlgHom.toLinearMap, cont := f.cont } : A →L[ℂ] B).restrictScalars ℝ
  have hF : IsTransport (kzFormOf Ω' κ) (genPath j) (genPath' j)
      (fun t => f (genFundOf hΩ κ j t)) := by
    refine ⟨(congrArg f hU.1).trans (map_one f), fun t ht => ?_⟩
    have h := F.hasFDerivAt.comp_hasDerivWithinAt t (hU.2 t ht)
    have e : F (kzFormOf Ω κ (genPath j t) (genPath' j t) * genFundOf hΩ κ j t) =
        kzFormOf Ω' κ (genPath j t) (genPath' j t) * f (genFundOf hΩ κ j t) :=
      (map_mul f _ _).trans (congrArg (· * _) (hform _ _))
    rw [e] at h
    exact h
  have h1 := IsFundSol.eqOn (continuousOn_genCoeffOf hΩ' κ j) hF (genFundOf_spec hΩ' κ j)
    (right_mem_Icc.2 zero_le_one)
  rw [kzBraidRepOf_σ, kzBraidRepOf_σ, map_mul, hfP]
  exact congrArg _ h1

end KZHolonomy.Cabling
