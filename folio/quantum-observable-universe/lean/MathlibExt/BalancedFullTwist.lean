import MathlibExt.Ribbon

/-!
# The full twist in a balanced braided category

Let `C` be a braided monoidal category with a balancing twist `θ`
(`MathlibExt.BalancedCategory`). For an object `X` write `X^{⊗n}` for the left-nested tensor
power (`X^{⊗0} = 𝟙`, `X^{⊗(n+1)} = X^{⊗n} ⊗ X`), and define

* the **full twist** `Δ²_n : X^{⊗n} ⟶ X^{⊗n}` recursively by `Δ²_0 = 𝟙` and
  `Δ²_{n+1} = (Δ²_n ▷ X) ≫ β_{X^{⊗n}, X} ≫ β_{X, X^{⊗n}}`: the new strand goes once round all the
  earlier ones;
* the **strandwise twist** `θ_X^{⊗n}`, the tensor power of `θ_X`.

**Main statement** (`fullTwist_comp_twistPow`): `Δ²_n ≫ θ_X^{⊗n} = θ_{X^{⊗n}}`.

So the full twist is the twist of the whole tensor power, corrected by one twist per strand. Two
consequences follow with no further structure:

* `fullTwist_comm`: `Δ²_n` commutes with every endomorphism of `X^{⊗n}` that commutes with the
  strandwise twist. If `θ_X` is a scalar (for example `X` simple in a linear category), that is
  every endomorphism, so `Δ²_n` is central in `End(X^{⊗n})`.
* On any summand `V` of `X^{⊗n}` the full twist acts as `θ_V` times the inverse strandwise twist. In
  the Hecke setting `θ_{V_λ} = q^{C(λ)}` and `θ_X = q^{C(□)}`, which gives the scalar `q^{2c(λ)}`
  of `HeckeTemperleyLieb.MurphyProductScalar` on every channel `λ`.

Everything is stated over a generic Mathlib braided category; nothing is chosen.

Refs: [joyal1993] (the balancing axiom); [turaev1994] (twists on tensor powers).
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory

namespace BalancedCategory

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [BalancedCategory C]

/-- The left-nested tensor power `X^{⊗n}`. -/
def tensorPow (X : C) : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => tensorPow X n ⊗ X

/-- The **full twist** on `X^{⊗n}`: each new strand goes once round all the earlier ones. -/
def fullTwist (X : C) : (n : ℕ) → (tensorPow X n ⟶ tensorPow X n)
  | 0 => 𝟙 _
  | n + 1 => (fullTwist X n ▷ X) ≫ (β_ (tensorPow X n) X).hom ≫ (β_ X (tensorPow X n)).hom

/-- The **strandwise twist** `θ_X^{⊗n}`. -/
def twistPow (X : C) : (n : ℕ) → (tensorPow X n ⟶ tensorPow X n)
  | 0 => 𝟙 _
  | n + 1 => twistPow X n ⊗ₘ twist X

omit [BalancedCategory C] in
/-- The double braiding is natural in its first argument. -/
@[reassoc]
theorem doubleBraiding_naturality_left {P P' : C} (f : P ⟶ P') (X : C) :
    (f ▷ X) ≫ (β_ P' X).hom ≫ (β_ X P').hom = (β_ P X).hom ≫ (β_ X P).hom ≫ (f ▷ X) := by
  rw [braiding_naturality_left_assoc, braiding_naturality_right]

/-- **The full twist is the twist of the tensor power, corrected by one twist per strand**:
`Δ²_n ≫ θ_X^{⊗n} = θ_{X^{⊗n}}`. -/
theorem fullTwist_comp_twistPow (X : C) :
    ∀ n : ℕ, fullTwist X n ≫ twistPow X n = twist (tensorPow X n)
  | 0 => by simp [fullTwist, twistPow, tensorPow, twist_unit]
  | n + 1 => by
      have ih := fullTwist_comp_twistPow X n
      show ((fullTwist X n ▷ X) ≫ (β_ (tensorPow X n) X).hom ≫ (β_ X (tensorPow X n)).hom)
          ≫ (twistPow X n ⊗ₘ twist X) = twist (tensorPow X n ⊗ X)
      rw [twist_tensor, ← ih, Category.assoc, ← Category.assoc (fullTwist X n ▷ X),
        doubleBraiding_naturality_left, Category.assoc, Category.assoc]
      congr 2
      rw [← tensorHom_id, tensorHom_comp_tensorHom, Category.id_comp]

/-- The strandwise twist is an isomorphism. -/
instance twistPow_isIso (X : C) : ∀ n : ℕ, IsIso (twistPow X n)
  | 0 => by dsimp [twistPow]; infer_instance
  | n + 1 => by
      haveI := twistPow_isIso X n
      haveI := twist_isIso X
      show IsIso (twistPow X n ⊗ₘ twist X)
      exact MonoidalCategory.tensor_isIso _ _

/-- The full twist written with the inverse strandwise twist. -/
theorem fullTwist_eq (X : C) (n : ℕ) :
    fullTwist X n = twist (tensorPow X n) ≫ inv (twistPow X n) := by
  rw [← fullTwist_comp_twistPow, Category.assoc, IsIso.hom_inv_id, Category.comp_id]

/-- **Centrality.** The full twist commutes with every endomorphism of `X^{⊗n}` that commutes with
the strandwise twist. -/
theorem fullTwist_comm (X : C) (n : ℕ) (f : tensorPow X n ⟶ tensorPow X n)
    (hf : f ≫ twistPow X n = twistPow X n ≫ f) :
    f ≫ fullTwist X n = fullTwist X n ≫ f := by
  have hinv : f ≫ inv (twistPow X n) = inv (twistPow X n) ≫ f := by
    rw [IsIso.eq_inv_comp, ← Category.assoc, ← hf, Category.assoc, IsIso.hom_inv_id,
      Category.comp_id]
  rw [fullTwist_eq, ← Category.assoc, ← twist_naturality, Category.assoc, hinv,
    Category.assoc]

end BalancedCategory

end MathlibExt
