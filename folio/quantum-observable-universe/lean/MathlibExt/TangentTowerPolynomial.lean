import MathlibExt.TangentDerivations
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.Algebra.MvPolynomial.Equiv

/-!
# The tangent tower of an algebra with free differentials

`R` is a commutative ring and `B` a commutative `R`-algebra whose Kähler differentials are free with basis `ω_i`.

* `tangentPoly`: `T(B)` is the polynomial algebra over `B` in the variables `ω_i`.
* `kaehler_basis`: the differentials of `T(B)` are free over `T(B)`, with basis the pullbacks of the `ω_i` and the
  `d(ω_i)`. So their rank is
  twice the rank for `B`.
* `tower_items`: for a commutative Hopf algebra `A` with `m` generating forms, level `n` of the tower `A_{n+1} = T(A_n)`
  is a polynomial algebra
  over `A` in `m (2^n − 1)` variables, its differentials are free of rank `m 2^n`, and no step of the tower is onto when `m > 0`.
-/

set_option autoImplicit false

open scoped KaehlerDifferential

namespace MathlibExt.TangentTowerPolynomial

open TangentAlgebra MathlibExt.TangentDerivations

universe u v

variable {R : Type u} [CommRing R]

section Step

variable {B : Type v} [CommRing B] [Algebra R B] {ι : Type*} (b : Module.Basis ι B (Ω[B⁄R]))

/-- **The tangent algebra is a polynomial algebra** in the forms `ω_i`. -/
noncomputable def tangentPoly : TangentAlgebra R B ≃ₐ[B] MvPolynomial ι B := SymmetricAlgebra.equivMvPolynomial b

/-- The form `ω_i` as an element of `T(B)`. -/
noncomputable def om (i : ι) : TangentAlgebra R B := SymmetricAlgebra.ι B (Ω[B⁄R]) (b i)

theorem tangentPoly_om (i : ι) : tangentPoly b (om b i) = MvPolynomial.X i := SymmetricAlgebra.equivMvPolynomial_ι_apply b i

/-- The derivation of `B` dual to `ω_i`. -/
noncomputable def par (i : ι) : Derivation R B B := (b.coord i).compDer (KaehlerDifferential.D R B)

theorem par_apply (i : ι) (a : B) : par b i a = b.repr (KaehlerDifferential.D R B a) i := rfl

/-- The pullback of forms from `B` to `T(B)`. -/
noncomputable def pull : Ω[B⁄R] →ₗ[B] Ω[TangentAlgebra R B⁄R] := KaehlerDifferential.map R R B (TangentAlgebra R B)

theorem pull_D (a : B) : pull (KaehlerDifferential.D R B a) = KaehlerDifferential.D R (TangentAlgebra R B) (incl R a) :=
  KaehlerDifferential.map_D _ _ _ _ _

/-- The two families of forms on `T(B)`. -/
noncomputable def forms : ι ⊕ ι → Ω[TangentAlgebra R B⁄R] :=
  Sum.elim (fun i => pull (b i)) (fun i => KaehlerDifferential.D R _ (om b i))

theorem lift_pull (P Q : Derivation R B B) (w : Ω[B⁄R]) :
    (D P Q).liftKaehlerDifferential (pull w) = incl R (P.liftKaehlerDifferential w) := by
  have h : ((D P Q).liftKaehlerDifferential.restrictScalars B) ∘ₗ pull =
      (Algebra.linearMap B (TangentAlgebra R B)) ∘ₗ P.liftKaehlerDifferential := by
    apply Derivation.liftKaehlerDifferential_unique
    ext a
    change (D P Q).liftKaehlerDifferential (pull (KaehlerDifferential.D R B a)) =
      incl R (P.liftKaehlerDifferential (KaehlerDifferential.D R B a))
    rw [pull_D, Derivation.liftKaehlerDifferential_comp_D, Derivation.liftKaehlerDifferential_comp_D, D_incl]
  exact LinearMap.congr_fun h w

theorem D_zero_ι (Q : Derivation R B B) (w : Ω[B⁄R]) :
    D 0 Q (SymmetricAlgebra.ι B (Ω[B⁄R]) w) = incl R (Q.liftKaehlerDifferential w) := by
  have h : ∀ w ∈ Submodule.span B (Set.range (KaehlerDifferential.D R B)),
      D 0 Q (SymmetricAlgebra.ι B (Ω[B⁄R]) w) = incl R (Q.liftKaehlerDifferential w) := fun w hw => by
    induction hw using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨a, rfl⟩ := hx
      change D 0 Q (diff R a) = _
      rw [D_diff, Derivation.liftKaehlerDifferential_comp_D]; simp
    | zero => simp
    | add x y _ _ hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | smul c x _ hx =>
      rw [map_smul, Algebra.smul_def, map_smul Q.liftKaehlerDifferential]
      change D 0 Q (incl R c * _) = incl R (c * _)
      rw [Derivation.leibniz, hx, D_incl]; simp
  exact h w (by rw [KaehlerDifferential.span_range_derivation]; trivial)

theorem lift_par (i : ι) (w : Ω[B⁄R]) : (par b i).liftKaehlerDifferential w = b.repr w i := by
  have h : (par b i).liftKaehlerDifferential = b.coord i :=
    Derivation.liftKaehlerDifferential_unique _ _ (by ext a; exact Derivation.liftKaehlerDifferential_comp_D _ _)
  rw [h]; rfl

/-- The four values that make the family triangular. -/
theorem forms_dual (i j : ι) :
    (D 0 (par b i)).liftKaehlerDifferential (forms b (Sum.inl j)) = 0 ∧
    (D 0 (par b i)).liftKaehlerDifferential (forms b (Sum.inr j)) = incl R (b.repr (b j) i) ∧
    (D (par b i) 0).liftKaehlerDifferential (forms b (Sum.inl j)) = incl R (b.repr (b j) i) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [forms, Sum.elim_inl, lift_pull]
    have : (0 : Derivation R B B).liftKaehlerDifferential = 0 :=
      Derivation.liftKaehlerDifferential_unique _ _ (by ext a; simp)
    rw [this, LinearMap.zero_apply, map_zero]
  · rw [forms, Sum.elim_inr, Derivation.liftKaehlerDifferential_comp_D, om, D_zero_ι, lift_par]
  · rw [forms, Sum.elim_inl, lift_pull, lift_par]

theorem dual_same (i : ι) : incl R (b.repr (b i) i) = 1 := by rw [b.repr_self, Finsupp.single_eq_same, map_one]

theorem dual_ne {i j : ι} (h : i ≠ j) : incl R (b.repr (b j) i) = 0 := by rw [b.repr_self, Finsupp.single_eq_of_ne h, map_zero]

theorem forms_li : LinearIndependent (TangentAlgebra R B) (forms b) := by
  rw [linearIndependent_iff']
  intro s g hg
  have h1 : ∀ i, Sum.inr i ∈ s → g (Sum.inr i) = 0 := fun i hi => by
    have h := congrArg (D 0 (par b i)).liftKaehlerDifferential hg
    rw [map_sum, map_zero, Finset.sum_eq_single (Sum.inr i) (fun x _ hx => ?_) (fun h => absurd hi h)] at h
    · rw [map_smul, (forms_dual b i i).2.1, dual_same, smul_eq_mul, mul_one] at h; exact h
    · rw [map_smul]
      rcases x with j | j
      · rw [(forms_dual b i j).1, smul_zero]
      · rw [(forms_dual b i j).2.1, dual_ne b fun e => hx (by rw [e]), smul_zero]
  rintro (i | i) hi
  · have h := congrArg (D (par b i) 0).liftKaehlerDifferential hg
    rw [map_sum, map_zero, Finset.sum_eq_single (Sum.inl i) (fun x hxs hx => ?_) (fun h => absurd hi h)] at h
    · rw [map_smul, (forms_dual b i i).2.2, dual_same, smul_eq_mul, mul_one] at h; exact h
    · rw [map_smul]
      rcases x with j | j
      · rw [(forms_dual b i j).2.2, dual_ne b fun e => hx (by rw [e]), smul_zero]
      · rw [h1 j hxs, zero_smul]
  · exact h1 i hi

theorem D_incl_mem (a : B) : KaehlerDifferential.D R (TangentAlgebra R B) (incl R a) ∈
    Submodule.span (TangentAlgebra R B) (Set.range (forms b)) := by
  rw [← pull_D, ← b.linearCombination_repr (KaehlerDifferential.D R B a), Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [map_smul, ← algebraMap_smul (TangentAlgebra R B)]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨Sum.inl i, rfl⟩)

theorem forms_span : ⊤ ≤ Submodule.span (TangentAlgebra R B) (Set.range (forms b)) := by
  rw [← KaehlerDifferential.span_range_derivation, Submodule.span_le]
  rintro _ ⟨x, rfl⟩
  change KaehlerDifferential.D R (TangentAlgebra R B) x ∈ Submodule.span (TangentAlgebra R B) (Set.range (forms b))
  induction x using SymmetricAlgebra.induction with
  | algebraMap a => exact D_incl_mem b a
  | ι w =>
    have e : SymmetricAlgebra.ι B (Ω[B⁄R]) w = ∑ i ∈ (b.repr w).support, incl R (b.repr w i) * om b i := by
      conv_lhs => rw [← b.linearCombination_repr w, Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [map_smul, Algebra.smul_def]; rfl
    rw [e, map_sum]
    refine Submodule.sum_mem _ fun i _ => ?_
    rw [Derivation.leibniz]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span ⟨Sum.inr i, rfl⟩))
      (Submodule.smul_mem _ _ (D_incl_mem b _))
  | mul x y hx hy =>
    rw [Derivation.leibniz]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ hy) (Submodule.smul_mem _ _ hx)
  | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy

/-- **The differentials of `T(B)` are free**, on the pullbacks of the `ω_i` and the `d(ω_i)`. -/
noncomputable def kaehlerBasis : Module.Basis (ι ⊕ ι) (TangentAlgebra R B) (Ω[TangentAlgebra R B⁄R]) :=
  Module.Basis.mk (forms_li b) (forms_span b)

include b in
/-- The inclusion of `B` is not onto when there is a form. -/
theorem incl_not_surjective [Nontrivial B] (i : ι) : ¬Function.Surjective (incl R (A := B)) := fun h => by
  obtain ⟨a, ha⟩ := h (om b i)
  have h1 : retr R (om b i) = 0 := by
    have : ∀ w ∈ Submodule.span B (Set.range (KaehlerDifferential.D R B)), retr R (SymmetricAlgebra.ι B (Ω[B⁄R]) w) = 0 := fun w hw => by
      induction hw using Submodule.span_induction with
      | mem x hx => obtain ⟨a, rfl⟩ := hx; change retr R (diff R a) = 0; simp
      | zero => simp
      | add x y _ _ hx hy => rw [map_add, map_add, hx, hy, add_zero]
      | smul c x _ hx => rw [map_smul, Algebra.smul_def, map_mul, hx, mul_zero]
    exact this _ (by rw [KaehlerDifferential.span_range_derivation]; trivial)
  rw [← ha, retr_incl] at h1
  rw [h1, map_zero] at ha
  have h2 := tangentPoly_om b i
  rw [← ha, map_zero] at h2
  exact MvPolynomial.X_ne_zero i h2.symm

end Step

section Tower

variable (A : CommHopf.{u, v} R)

/-- The composite inclusion `A → A_n`. -/
noncomputable def ascent : ∀ n : ℕ, A.carrier →ₐ[R] (tower A n).carrier
  | 0 => AlgHom.id R _
  | n + 1 => (incl R).comp (ascent n)

/-- **The levels of the tower.** -/
theorem tower_items {m : ℕ} (b : Module.Basis (Fin m) A.carrier (Ω[A.carrier⁄R])) (n : ℕ) :
    Nonempty (Module.Basis (Fin (m * 2 ^ n)) (tower A n).carrier (Ω[(tower A n).carrier⁄R])) ∧
    ∃ Φ : MvPolynomial (Fin (m * (2 ^ n - 1))) A.carrier ≃ₐ[R] (tower A n).carrier,
      ∀ a, Φ (MvPolynomial.C a) = ascent A n a := by
  induction n with
  | zero =>
    refine ⟨⟨b.reindex (finCongr (by simp))⟩, ?_⟩
    haveI : IsEmpty (Fin (m * (2 ^ 0 - 1))) := by simp; infer_instance
    exact ⟨(MvPolynomial.isEmptyAlgEquiv A.carrier _).restrictScalars R, fun a =>
      (MvPolynomial.isEmptyAlgEquiv A.carrier (Fin (m * (2 ^ 0 - 1)))).commutes a⟩
  | succ n ih =>
    obtain ⟨⟨c⟩, Φ, hΦ⟩ := ih
    have e1 : (Fin (m * 2 ^ n) ⊕ Fin (m * 2 ^ n)) ≃ Fin (m * 2 ^ (n + 1)) := Fintype.equivFinOfCardEq (by simp [pow_succ]; ring)
    refine ⟨⟨(kaehlerBasis c).reindex e1⟩, ?_⟩
    have e2 : (Fin (m * 2 ^ n) ⊕ Fin (m * (2 ^ n - 1))) ≃ Fin (m * (2 ^ (n + 1) - 1)) := Fintype.equivFinOfCardEq (by
      have : 0 < 2 ^ n := by positivity
      rw [Fintype.card_sum, Fintype.card_fin, Fintype.card_fin, ← mul_add]; congr 1; rw [pow_succ]; omega)
    let Ψ : MvPolynomial (Fin (m * (2 ^ (n + 1) - 1))) A.carrier ≃ₐ[R] TangentAlgebra R (tower A n).carrier :=
      ((MvPolynomial.renameEquiv A.carrier e2.symm).trans (MvPolynomial.sumAlgEquiv A.carrier _ _)).restrictScalars R |>.trans
        ((MvPolynomial.mapAlgEquiv _ Φ).trans ((tangentPoly c).symm.restrictScalars R))
    refine ⟨Ψ, fun a => ?_⟩
    change (tangentPoly c).symm (MvPolynomial.map (Φ : _ →+* _) (MvPolynomial.sumAlgEquiv A.carrier _ _
      (MvPolynomial.rename e2.symm (MvPolynomial.C a)))) = incl R (ascent A n a)
    rw [MvPolynomial.rename_C, MvPolynomial.sumAlgEquiv_apply, MvPolynomial.sumToIter_C, MvPolynomial.map_C]
    rw [AlgEquiv.symm_apply_eq]
    refine (congrArg MvPolynomial.C (hΦ a)).trans ?_
    exact ((tangentPoly c).commutes (ascent A n a)).symm

end Tower

end MathlibExt.TangentTowerPolynomial
