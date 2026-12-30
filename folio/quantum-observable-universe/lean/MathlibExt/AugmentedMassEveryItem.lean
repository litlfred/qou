import MathlibExt.AugmentedMassSplit
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.TrivSqZeroExt.Basic

/-!
# The mass and the traces on a level of the tower: every item of the page

One theorem for the page `mass-endomorphism/topological-mass`: the statement of `mass_split`, the two
levels on which its hypothesis holds, and the two examples of a cycle with mass `1` and trace `0`: the
element `ε` of the dual numbers, and `dt` in the first-order level over `R[t, t⁻¹]`.
-/

set_option autoImplicit false

namespace MathlibExt.AugmentedMassSplit

/-- Coefficient access `y m := y.coeff m`. Mathlib made `AddMonoidAlgebra` (hence `LaurentPolynomial`)
a structure and dropped this coercion; restoring it keeps the statements below in their original form. -/
noncomputable instance instCoeFunCoeff (S Γ : Type*) [Semiring S] : CoeFun (AddMonoidAlgebra S Γ) (fun _ => Γ → S) :=
  ⟨fun y => ⇑y.coeff⟩

/-- The basis `1, ε` of `A ⊕ A ε` with `ε² = 0`. -/
noncomputable def pairBasis (A : Type*) [CommRing A] : Module.Basis (Fin 2) A (TrivSqZeroExt A A) :=
  Module.Basis.ofEquivFun
    { toFun := fun x s => if s = 0 then x.fst else x.snd
      invFun := fun f => TrivSqZeroExt.inl (f 0) + TrivSqZeroExt.inr (f 1)
      map_add' := fun x y => by funext s; fin_cases s <;> simp
      map_smul' := fun c x => by funext s; fin_cases s <;> simp
      left_inv := fun x => TrivSqZeroExt.inl_fst_add_inr_snd_eq x
      right_inv := fun f => by funext s; fin_cases s <;> simp }

lemma pairBasis_zero (A : Type*) [CommRing A] : pairBasis A 0 = 1 := by
  rw [pairBasis, Module.Basis.coe_ofEquivFun]
  show TrivSqZeroExt.inl (Function.update (0 : Fin 2 → A) 0 1 0) +
    TrivSqZeroExt.inr (Function.update (0 : Fin 2 → A) 0 1 1) = 1
  simp

lemma pairBasis_one (A : Type*) [CommRing A] : pairBasis A 1 = TrivSqZeroExt.inr 1 := by
  rw [pairBasis, Module.Basis.coe_ofEquivFun]
  show TrivSqZeroExt.inl (Function.update (0 : Fin 2 → A) 1 1 0) +
    TrivSqZeroExt.inr (Function.update (0 : Fin 2 → A) 1 1 1) = _
  simp

/-- On `A ⊕ A ε` multiplication by a multiple of `ε` raises the degree. -/
lemma pair_raises (A : Type*) [CommRing A] :
    Raises (TrivSqZeroExt.fstHom A A A) (pairBasis A) fun s => if s = 0 then 0 else 1 := by
  refine raises_of_sq_zero 0 (pairBasis_zero A) (fun s hs => ?_) fun x hx y hy => ?_
  · have h1 : s = 1 := by omega
    rw [h1, pairBasis_one]
    exact TrivSqZeroExt.fst_inr A 1
  · have hx' : x.fst = 0 := hx
    have hy' : y.fst = 0 := hy
    refine TrivSqZeroExt.ext ?_ ?_
    · rw [TrivSqZeroExt.fst_mul, hx', zero_mul]; rfl
    · rw [TrivSqZeroExt.snd_mul, hx', hy', zero_smul, MulOpposite.op_zero, zero_smul, add_zero]; rfl

/-- **The mass and the traces on a level `B` over `A`.** Let `r : B → A` be the descent, `I` its kernel,
and let multiplication by an element of `I` raise the degree of a basis of `B` over `A`.

1. The value `J (u x)` is the sum of the value on the descended part and the values on the pieces of the
   transient part.
2. A transient cycle `w` with `J (u w) ≠ 0` changes every value and no diagonal entry; one exists if `J`
   is nondegenerate, `u` is a unit and `I ≠ 0`.
3. The partial traces are multiples of the descended value, and their absolute values add.

The degree hypothesis holds on the full level `Sym_A Ω`, a polynomial ring with the monomials and the
total degree, and on every level cut at first order. The last two clauses are the examples: in `R[ε]`
the cycle `ε` has mass `1` and trace `0`, and `1` has mass `0` and trace `2`; in
`R[t, t⁻¹] ⊕ R[t, t⁻¹] dt`, with the constant coefficient of the `dt` part, the form is nondegenerate, `dt` has
mass `1` and all its diagonal entries are zero. -/
theorem topological_mass_every_item :
    (∀ {A B S : Type} [CommRing A] [CommRing B] [Algebra A B] (r : B →ₐ[A] A) (e : Module.Basis S A B)
      {R : Type} [CommRing R] (deg : S → ℕ), Raises r e deg → ∀ (J : B →+ R) (u : B),
      (∀ (x : B) (ι : Type) [Fintype ι] (c : ι → B), ∑ i, c i = x - algebraMap A B (r x) →
        J (u * x) = J (u * algebraMap A B (r x)) + ∑ i, J (u * c i)) ∧
      (∀ w ∈ RingHom.ker r, J (u * w) ≠ 0 → ∀ x, J (u * (x + w)) ≠ J (u * x) ∧
        ∀ s, e.repr (u * (x + w) * e s) s = e.repr (u * x * e s) s) ∧
      ((∀ a, (∀ b, J (a * b) = 0) → a = 0) → RingHom.ker r ≠ ⊥ → IsUnit u →
        ∃ w ∈ RingHom.ker r, J (u * w) ≠ 0) ∧
      ∀ (T : A →+ R) (K : Type) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (φ : R →+* K)
        (x : B) (ι : Type) [Fintype ι] (F : ι → Finset S),
        (∀ i, T (∑ s ∈ F i, e.repr (x * e s) s) = (F i).card * T (r x)) ∧
        |φ (∑ i, T (∑ s ∈ F i, e.repr (x * e s) s))|
          = ∑ i, |φ (T (∑ s ∈ F i, e.repr (x * e s) s))|) ∧
    (∀ (σ A : Type) [DecidableEq σ] [CommRing A],
      Raises (MvPolynomial.aeval (fun _ : σ => (0 : A))) (MvPolynomial.basisMonomials σ A)
        Finsupp.degree) ∧
    (∀ {A B S : Type} [CommRing A] [CommRing B] [Algebra A B] [DecidableEq S] (r : B →ₐ[A] A)
      (e : Module.Basis S A B) (s₀ : S), e s₀ = 1 → (∀ s ≠ s₀, r (e s) = 0) →
      (∀ x ∈ RingHom.ker r, ∀ y ∈ RingHom.ker r, x * y = 0) →
      Raises r e fun s => if s = s₀ then 0 else 1) ∧
    (∀ (R : Type) [CommRing R],
      (1 * TrivSqZeroExt.inr 1 : TrivSqZeroExt R R).snd = 1 ∧
      Algebra.trace R (TrivSqZeroExt R R) (TrivSqZeroExt.inr 1) = 0 ∧
      (1 * 1 : TrivSqZeroExt R R).snd = 0 ∧ Algebra.trace R (TrivSqZeroExt R R) 1 = 2) ∧
    ∀ (R : Type) [CommRing R],
      (∀ x : TrivSqZeroExt (LaurentPolynomial R) (LaurentPolynomial R),
        (∀ y, (x * y).snd 0 = 0) → x = 0) ∧
      (1 * TrivSqZeroExt.inr 1 : TrivSqZeroExt (LaurentPolynomial R) (LaurentPolynomial R)).snd 0 = 1 ∧
      ∀ s, (pairBasis (LaurentPolynomial R)).repr
        (TrivSqZeroExt.inr 1 * pairBasis (LaurentPolynomial R) s) s = 0 := by
  refine ⟨fun r e R _ deg h J u => mass_split h J u, fun σ A _ _ => mvPolynomial_raises σ A,
    fun r e s₀ h0 h1 h2 => raises_of_sq_zero s₀ h0 h1 h2, fun R _ => ⟨by simp, ?_, by simp, ?_⟩,
    fun R _ => ⟨?_, ?_, fun s => ?_⟩⟩
  · rw [trace_eq (pair_raises R)]
    show (Fintype.card (Fin 2) : R) * (TrivSqZeroExt.inr (1 : R)).fst = 0
    rw [TrivSqZeroExt.fst_inr, mul_zero]
  · rw [trace_eq (pair_raises R), map_one, mul_one, Fintype.card_fin]
    norm_num
  · intro x hx
    have coef : ∀ f : LaurentPolynomial R,
        (∀ n : ℤ, (f * LaurentPolynomial.T (-n) : LaurentPolynomial R) 0 = 0) → f = 0 := by
      intro f hf
      refine AddMonoidAlgebra.ext (Finsupp.ext fun n => ?_)
      have h : (f * (AddMonoidAlgebra.single (-n) (1 : R) : LaurentPolynomial R)) 0 = 0 := hf n
      rw [AddMonoidAlgebra.coeff_mul_single_apply, mul_one, zero_add, neg_neg] at h
      exact h
    have h1 : x.fst = 0 := coef _ fun n => by
      have h := hx (TrivSqZeroExt.inr (LaurentPolynomial.T (-n)))
      rwa [TrivSqZeroExt.snd_mul, TrivSqZeroExt.snd_inr, TrivSqZeroExt.fst_inr, MulOpposite.op_zero,
        zero_smul, add_zero, smul_eq_mul] at h
    have h2 : x.snd = 0 := coef _ fun n => by
      have h := hx (TrivSqZeroExt.inl (LaurentPolynomial.T (-n)))
      rwa [TrivSqZeroExt.snd_mul, TrivSqZeroExt.snd_inl, TrivSqZeroExt.fst_inl, smul_zero, zero_add,
        op_smul_eq_mul] at h
    exact TrivSqZeroExt.ext h1 h2
  · rw [one_mul, TrivSqZeroExt.snd_inr]
    exact Finsupp.single_eq_same (a := (0 : ℤ)) (b := (1 : R))
  · rw [repr_mul_self (pair_raises _)]
    exact TrivSqZeroExt.fst_inr _ 1

end MathlibExt.AugmentedMassSplit
