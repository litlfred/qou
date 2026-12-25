import HeckeTemperleyLieb.StandardMonomial.Character

/-!
# Demazure's character formula

Backs `prop:demazure-character-formula`. `demazureModule R ks w` is the span of the coefficients of
`b · e_w` in the basis `e_T` of the product of the exterior powers `Λ^{k_j}(R^{n+1})`, for the generic upper
triangular `b`; the coordinates of `b · e_w` are products of minors of `b`.
-/

set_option autoImplicit false

universe u

open MvPolynomial Equiv Function Demazure StandardMonomial

namespace QOU.MassArchimedean.DemazureCharacterFormula

/-- **Demazure's character formula over a commutative ring.** -/
theorem demazure_character {n : ℕ} (w : Perm (Fin (n + 1))) :
    (∀ (R : Type u) [CommRing R] (ks : List ℕ) (hk : ∀ k ∈ ks, 0 < k ∧ k ≤ n + 1),
      Bijective ((restr R (fun k h => (hk k h).2) w).domRestrict (demazureModule R ks w)) ∧
      (∀ v ∈ demazureModule R ks w, ∀ ν,
        proj R ks ν v ∈ demazureModule R ks w ⊓ weightPart R ks ν) ∧
      (Nontrivial R → ∀ ν : Fin (n + 1) →₀ ℕ,
        Module.Free R ↥(demazureModule R ks w ⊓ weightPart R ks ν) ∧
        (Module.finrank R ↥(demazureModule R ks w ⊓ weightPart R ks ν) : ℤ) =
          coeff ν (demPerm w (ks.map fun k => colMon (col 1 k)).prod))) ∧
    (∀ (R : Type u) [CommRing R] [Nontrivial R] (μ : YoungDiagram), μ.colLen 0 ≤ n + 1 →
      ∀ ν : Fin (n + 1) →₀ ℕ,
        (Module.finrank R ↥(demazureModule R (cols μ) w ⊓ weightPart R (cols μ) ν) : ℤ) =
          coeff ν (demChar w μ)) ∧
    ∀ (R : Type u) [CommRing R] [IsDomain R] [Infinite R] (ks : List ℕ)
      (f : (Shape n ks → R) →ₗ[R] R), (∀ v ∈ demazureModule R ks w, f v = 0) ↔
        ∀ b, Upper b → f (fun T => seqMinor T.1 (point b w)) = 0 := by
  refine ⟨fun R _ ks hk => ⟨restr_bijective R hk w,
    fun v hv ν => ⟨proj_mem ν hv, fun T hT => if_neg hT⟩, fun _ => ?_⟩,
    fun R _ _ μ hμ ν => (demazure_character_formula_partition R μ hμ w ν).2,
    fun R _ _ _ ks f => linear_form_iff ks w f⟩
  exact (demazure_character_formula R hk w).2.2

end QOU.MassArchimedean.DemazureCharacterFormula
