import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsUnitPsiAt

/-!
# The KZ form on a corner

Let `f : B → A` be linear and let `ι` be an increasing map of `r` points into `N` points. If `Ω_{ab} f(1) = f(Ω'_{st})` for
`a = ι(s)`, `b = ι(t)`, and `Ω_{ab} f(1) = 0` if one of the points is not in the image of `ι`, then on the corner `f(1)`
the KZ form on `N` points is the KZ form on the `r` points `z ∘ ι`.

Archimedean step: T3 `corner_kzFormOf`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set

variable {N r : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormedRing B] [NormedAlgebra ℂ B]
  [CompleteSpace B]

omit [CompleteSpace A] [CompleteSpace B] in
theorem corner_kzFormOf (f : B →ₗ[ℂ] A) {ι : Fin r → Fin N} (hι : StrictMono ι) {Ω : Fin N → Fin N → A}
    {Ω' : Fin r → Fin r → B} (h1 : ∀ s t, Ω (ι s) (ι t) * f 1 = f (Ω' s t))
    (h0 : ∀ a b, (a ∉ range ι ∨ b ∉ range ι) → Ω a b * f 1 = 0) (κ : ℂ) (z u : Fin N → ℂ) :
    kzFormOf Ω κ z u * f 1 = f (kzFormOf Ω' κ (z ∘ ι) (u ∘ ι)) := by
  rw [kzFormOf_apply, kzFormOf_apply, map_smul, smul_mul_assoc]
  refine congrArg (κ • ·) ?_
  simp only [General.kzOpOf, map_sum, map_smul, Finset.sum_mul, smul_mul_assoc]
  refine (Fintype.sum_of_injective ι hι.injective _ _ (fun a ha => ?_) fun s => ?_).symm
  · exact Finset.sum_eq_zero fun b _ => by rw [h0 a b (Or.inl ha), smul_zero]
  · refine Fintype.sum_of_injective ι hι.injective _ _ (fun b hb => ?_) fun t => ?_
    · rw [h0 _ b (Or.inr hb), smul_zero]
    · rw [h1]; rfl

end KZHolonomy.Cabling
