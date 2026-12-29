import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Finprod

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Summation of recurrences over variables of finite support

Let `F(k₁, …, k_r)` be a family of functions of `i ∈ ι` (for example `i = n ∈ ℤ`) that satisfies a
linear recurrence whose coefficients do not contain the `k_j`: a polynomial `P` in the shifts
`E_{k_j}`, with coefficients that act on functions of `i`. If for each `i` only finitely many
`F(k)(i)` are nonzero, then `Σ_k F(k)` is annihilated by a nonzero coefficient operator, when `P` is
not `0` (`exists_ne_zero_of_annihilates_mv`).

Setting `E_{k_j} = 1` in `P` gives an operator that annihilates the sum, but that operator can be
`0`. The point is that `E_{k_j} − 1` is injective on functions of finite support, so its powers can
be divided out of `P` first (`exists_ne_zero_of_annihilates`).

## Base ring (§7c)

The coefficients form a commutative domain `R` that acts additively on `ι → A`, for an abelian
group `A`. No field is used, and no relation between the product of `R` and the action is assumed:
`R` may be the normally ordered polynomials that label a noncommutative ring of operators.

-- Ref: [garoufalidis-le-2005] Garoufalidis, Lê, "The colored Jones function is q-holonomic", §2
-/

set_option autoImplicit false

open Polynomial

namespace QHolonomic

variable {R A ι : Type*} [CommRing R] [AddCommGroup A]

/-- An additive action of `R` on `ι → A` is local if the value of `α r v` at `i` depends on
finitely many values of `v`. -/
def IsLocal (α : R →+ AddMonoid.End (ι → A)) : Prop :=
  ∀ r i, ∃ S : Set ι, S.Finite ∧ ∀ v : ι → A, (∀ j ∈ S, v j = 0) → α r v i = 0

/-- The family `F` has finite support at each `i`. -/
def PF {T : Type*} (F : T → ι → A) : Prop := ∀ i, {t | F t i ≠ 0}.Finite

/-- The action of `Σ_j p_j E^j` on a family over `t : ℤ`: `t ↦ Σ_j p_j · F(t + j)`. -/
noncomputable def act (α : R →+ AddMonoid.End (ι → A)) (P : R[X]) (F : ℤ → ι → A) (t : ℤ) : ι → A :=
  P.sum fun j p => α p (F (t + j))

variable (α : R →+ AddMonoid.End (ι → A))

lemma act_eq_sum_range (P : R[X]) (F : ℤ → ι → A) (t : ℤ) {N : ℕ} (h : P.natDegree < N) :
    act α P F t = ∑ j ∈ Finset.range N, α (P.coeff j) (F (t + j)) :=
  P.sum_over_range' (fun j => by rw [map_zero]; rfl) N h

lemma act_add (P Q : R[X]) (F : ℤ → ι → A) (t : ℤ) :
    act α (P + Q) F t = act α P F t + act α Q F t :=
  Polynomial.sum_add_index P Q _ (fun j => by rw [map_zero]; rfl)
    (fun j a b => by rw [map_add]; rfl)

lemma act_monomial (n : ℕ) (r : R) (F : ℤ → ι → A) (t : ℤ) :
    act α (monomial n r) F t = α r (F (t + n)) :=
  Polynomial.sum_monomial_index r _ (by rw [map_zero]; rfl)

/-- Multiplication by `E` is the shift. -/
lemma act_mul_X (P : R[X]) (F : ℤ → ι → A) (t : ℤ) : act α (P * X) F t = act α P F (t + 1) := by
  induction P using Polynomial.induction_on' with
  | add P Q hP hQ => rw [add_mul, act_add, act_add, hP, hQ]
  | monomial n r =>
    rw [← monomial_one_one_eq_X, monomial_mul_monomial, mul_one, act_monomial, act_monomial]
    congr 2; push_cast; ring

lemma act_mul_X_sub_one (P : R[X]) (F : ℤ → ι → A) (t : ℤ) :
    act α (P * (X - C 1)) F t = act α P F (t + 1) - act α P F t := by
  have h := act_add α (P * (X - C 1)) P F t
  rw [show P * (X - C 1) + P = P * X by rw [C_1]; ring, act_mul_X] at h
  exact eq_sub_of_add_eq h.symm

lemma finite_shift {S : Set ℤ} (hS : S.Finite) (j : ℤ) : {t : ℤ | t + j ∈ S}.Finite :=
  hS.preimage (f := fun t => t + j) (fun a _ b _ h => by simpa using h)

variable {α}

/-- A local action keeps finite support at each `i`. -/
lemma PF.map (hα : IsLocal α) {T : Type*} {F : T → ι → A} (hF : PF F) (r : R) :
    PF fun t => α r (F t) := by
  intro i
  obtain ⟨S, hf, hS⟩ := hα r i
  refine Set.Finite.subset (Set.Finite.biUnion hf fun j _ => hF j) fun t ht => ?_
  by_contra hn
  simp only [Set.mem_iUnion, Set.mem_setOf_eq, not_exists, not_not] at hn
  exact ht (hS _ fun j hj => hn j hj)

lemma PF.act (hα : IsLocal α) {F : ℤ → ι → A} (hF : PF F) (P : R[X]) : PF (act α P F) := by
  intro i
  refine Set.Finite.subset (Set.Finite.biUnion (Finset.finite_toSet (Finset.range (P.natDegree + 1)))
    fun j _ => finite_shift (hF.map hα (P.coeff j) i) (j : ℤ)) fun t ht => ?_
  by_contra hn
  simp only [Set.mem_iUnion, Set.mem_setOf_eq, not_exists, not_not] at hn
  refine ht ?_
  rw [act_eq_sum_range α P F t (Nat.lt_succ_self _), Finset.sum_apply]
  exact Finset.sum_eq_zero fun j hj => hn j hj

/-- A local action commutes with sums of finite support at each `i`. -/
lemma map_finsum_apply (hα : IsLocal α) {T : Type*} {F : T → ι → A} (hF : PF F) (r : R) (i : ι) :
    α r (fun j => ∑ᶠ t, F t j) i = ∑ᶠ t, α r (F t) i := by
  obtain ⟨S, hf, hS⟩ := hα r i
  have hfin : (⋃ j ∈ S, {t | F t j ≠ 0}).Finite :=
    Set.Finite.biUnion hf fun j _ => hF j
  have hsub : ∀ t ∉ hfin.toFinset, ∀ j ∈ S, F t j = 0 := by
    intro t ht j hj
    by_contra hn
    exact ht (hfin.mem_toFinset.2 (Set.mem_biUnion hj hn))
  have h1 := hS ((fun j => ∑ᶠ t, F t j) - ∑ t ∈ hfin.toFinset, F t) fun j hj => by
    rw [Pi.sub_apply, Finset.sum_apply, sub_eq_zero]
    refine finsum_eq_sum_of_support_subset _ fun t ht => ?_
    by_contra hn
    exact ht (hsub t hn j hj)
  rw [map_sub, Pi.sub_apply, sub_eq_zero, map_sum, Finset.sum_apply] at h1
  rw [h1]
  refine (finsum_eq_sum_of_support_subset _ fun t ht => ?_).symm
  by_contra hn
  exact ht (hS _ (hsub t hn))

/-- **`E − 1` is injective on functions of finite support.** -/
lemma eq_zero_of_shift_eq {G : ℤ → ι → A} (hG : PF G) (h : ∀ t, G (t + 1) = G t) (t : ℤ) :
    G t = 0 := by
  funext i
  by_contra ht
  have hall : ∀ m : ℕ, G (t + m) = G t := by
    intro m
    induction m with
    | zero => simp
    | succ m ih => rw [Nat.cast_succ, ← add_assoc, h, ih]
  refine Set.infinite_of_injective_forall_mem (f := fun m : ℕ => t + (m : ℤ))
    (fun a b hab => by simpa using hab) (fun m => ?_) (hG i)
  rw [Set.mem_setOf_eq, hall]; exact ht

lemma act_eq_zero_of_mul_pow (hα : IsLocal α) (P : R[X]) {F : ℤ → ι → A} (hF : PF F) (m : ℕ)
    (h : ∀ t, act α (P * (X - C 1) ^ m) F t = 0) : ∀ t, act α P F t = 0 := by
  induction m with
  | zero => simpa using h
  | succ m ih =>
    refine ih (eq_zero_of_shift_eq (hF.act hα _) fun t => ?_)
    rw [← sub_eq_zero, ← act_mul_X_sub_one, mul_assoc, ← pow_succ]
    exact h t

/-- **One variable.** If `P ≠ 0` annihilates `F`, of finite support at each `i`, then a nonzero
element of `R` annihilates `Σ_t F(t)`. -/
theorem exists_ne_zero_of_annihilates [IsDomain R] (hα : IsLocal α) {P : R[X]} (hP : P ≠ 0)
    {F : ℤ → ι → A} (hF : PF F) (h : ∀ t, act α P F t = 0) :
    ∃ r : R, r ≠ 0 ∧ α r (fun i => ∑ᶠ t, F t i) = 0 := by
  obtain ⟨Q, hQ, hnd⟩ := exists_eq_pow_rootMultiplicity_mul_and_not_dvd P hP 1
  have hQ0 : ∀ t, act α Q F t = 0 :=
    act_eq_zero_of_mul_pow hα Q hF (rootMultiplicity 1 P) fun t => by
      rw [mul_comm, ← hQ]; exact h t
  refine ⟨Q.eval 1, fun he => hnd (dvd_iff_isRoot.2 he), funext fun i => ?_⟩
  have h1 : ∑ᶠ t, act α Q F t i = 0 := by simp only [hQ0, Pi.zero_apply, finsum_zero]
  rw [Pi.zero_apply, ← h1]
  simp only [act_eq_sum_range α Q F _ (Nat.lt_succ_self _), Finset.sum_apply]
  rw [finsum_sum_comm _ _ fun j _ => finite_shift (hF.map hα (Q.coeff j) i) (j : ℤ),
    eval_eq_sum_range, map_sum]
  change (∑ j ∈ _, α (Q.coeff j * 1 ^ j) : AddMonoid.End (ι → A)) _ i = _
  rw [AddMonoidHom.finset_sum_apply, Finset.sum_apply]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [one_pow, mul_one, map_finsum_apply hα hF]
  exact (finsum_comp_equiv (Equiv.addRight (j : ℤ)) (f := fun t => α (Q.coeff j) (F t) i)).symm

/-! ### Several variables -/

variable (α) in
/-- The action of one monomial `p · E^b` on functions of `(k, i)`: `(k, i) ↦ p · G(k + b, ·)(i)`. -/
def monoAct (r : ℕ) (b : Fin r →₀ ℕ) : R →+ AddMonoid.End ((Fin r → ℤ) × ι → A) where
  toFun p :=
    { toFun := fun G x => α p (fun i => G (fun j => x.1 j + b j, i)) x.2
      map_zero' := funext fun x => congrFun (map_zero (α p)) x.2
      map_add' := fun _ _ => funext fun x => congrFun (map_add (α p) _ _) x.2 }
  map_zero' := AddMonoidHom.ext fun _ => funext fun x =>
    congrFun (DFunLike.congr_fun (map_zero α) _) x.2
  map_add' p q := AddMonoidHom.ext fun _ => funext fun x =>
    congrFun (DFunLike.congr_fun (map_add α p q) _) x.2

variable (α) in
/-- The action of a polynomial in the shifts `E_1, …, E_r` on functions of `(k, i)`, `k : ℤ^r`:
`(k, i) ↦ Σ_b p_b · G(k + b, ·)(i)`. -/
noncomputable def actMv (r : ℕ) :
    MvPolynomial (Fin r) R →+ AddMonoid.End ((Fin r → ℤ) × ι → A) :=
  (Finsupp.liftAddHom (monoAct α r)).comp AddMonoidAlgebra.coeffAddEquiv.toAddMonoidHom

lemma actMv_monomial (r : ℕ) (b : Fin r →₀ ℕ) (p : R) (G : (Fin r → ℤ) × ι → A)
    (x : (Fin r → ℤ) × ι) :
    actMv α r (MvPolynomial.monomial b p) G x = α p (fun i => G (fun j => x.1 j + b j, i)) x.2 :=
  congrFun (DFunLike.congr_fun (Finsupp.liftAddHom_apply_single (monoAct α r) b p) G) x

lemma isLocal_actMv (hα : IsLocal α) (r : ℕ) : IsLocal (actMv α r) := by
  intro P
  induction P using MvPolynomial.induction_on' with
  | monomial b p =>
    intro x
    obtain ⟨S, hf, hS⟩ := hα p x.2
    refine ⟨(fun i => (fun j => x.1 j + b j, i)) '' S, hf.image _, fun v hv => ?_⟩
    rw [actMv_monomial]
    exact hS _ fun i hi => hv _ (Set.mem_image_of_mem _ hi)
  | add P Q hP hQ =>
    intro x
    obtain ⟨S, hSf, hS⟩ := hP x
    obtain ⟨T, hTf, hT⟩ := hQ x
    refine ⟨S ∪ T, hSf.union hTf, fun v hv => ?_⟩
    rw [map_add]
    change actMv α r P v x + actMv α r Q v x = 0
    rw [hS v fun j hj => hv j (Or.inl hj),
      hT v fun j hj => hv j (Or.inr hj), add_zero]

/-- Separating the first shift. -/
lemma act_finSuccEquiv (r : ℕ) (P : MvPolynomial (Fin (r + 1)) R)
    (G : (Fin (r + 1) → ℤ) × ι → A) (t : ℤ) (x : (Fin r → ℤ) × ι) :
    act (actMv α r) (MvPolynomial.finSuccEquiv R r P) (fun t y => G (Fin.cons t y.1, y.2)) t x
      = actMv α (r + 1) P G (Fin.cons t x.1, x.2) := by
  induction P using MvPolynomial.induction_on' with
  | monomial b p =>
    have e : MvPolynomial.finSuccEquiv R r (MvPolynomial.monomial b p)
        = Polynomial.monomial (b 0) (MvPolynomial.monomial b.tail p) := by
      ext i m
      rw [MvPolynomial.finSuccEquiv_coeff_coeff, Polynomial.coeff_monomial,
        MvPolynomial.coeff_monomial]
      by_cases h : b 0 = i
      · subst h
        rw [if_pos rfl, MvPolynomial.coeff_monomial]
        refine if_congr ⟨fun h => by rw [h, Finsupp.tail_cons], fun h => ?_⟩ rfl rfl
        rw [← h, Finsupp.cons_tail]
      · rw [if_neg h, MvPolynomial.coeff_zero, if_neg]
        · simp
        rintro rfl
        exact h (Finsupp.cons_zero _ _)
    rw [e, act_monomial, actMv_monomial, actMv_monomial]
    refine congrArg (fun v => α p v x.2) (funext fun i => congrArg G (Prod.ext ?_ rfl))
    refine funext fun j => Fin.cases ?_ (fun j => ?_) j <;> simp [Finsupp.tail_apply]
  | add P Q hP hQ =>
    rw [map_add, act_add, Pi.add_apply, hP, hQ, map_add]; rfl

/-- **Several variables.** If a nonzero polynomial in the shifts `E_1, …, E_r` annihilates `F`, of
finite support at each `i`, then a nonzero element of `R` annihilates `Σ_k F(k)`. -/
theorem exists_ne_zero_of_annihilates_mv [IsDomain R] (hα : IsLocal α) :
    ∀ (r : ℕ) {P : MvPolynomial (Fin r) R} (_ : P ≠ 0) {F : (Fin r → ℤ) → ι → A} (_ : PF F)
      (_ : actMv α r P (fun x => F x.1 x.2) = 0),
      ∃ c : R, c ≠ 0 ∧ α c (fun i => ∑ᶠ k, F k i) = 0 := by
  intro r
  induction r with
  | zero =>
    intro P hP F hF h
    obtain ⟨c, rfl⟩ := MvPolynomial.C_surjective (Fin 0) P
    refine ⟨c, fun hc => hP (by rw [hc, map_zero]), funext fun i => ?_⟩
    have := congrFun h (default, i)
    rw [show (MvPolynomial.C c : MvPolynomial (Fin 0) R) = MvPolynomial.monomial 0 c from rfl,
      actMv_monomial] at this
    refine Eq.trans (congrArg (fun v => α c v i) (funext fun j => ?_)) this
    rw [finsum_eq_single _ default fun k hk => absurd (Subsingleton.elim _ _) hk]
    exact congrFun (congrArg F (Subsingleton.elim _ _)) j
  | succ r ih =>
    intro P hP F hF h
    have hinj : ∀ i : ι, ∀ y : Fin r → ℤ, {t : ℤ | F (Fin.cons t y) i ≠ 0}.Finite := fun i y =>
      (hF i).preimage (f := fun t : ℤ => (Fin.cons t y : Fin (r + 1) → ℤ))
        (fun a _ b _ h => by simpa using congrFun h 0)
    obtain ⟨Q, hQ, hQ0⟩ := exists_ne_zero_of_annihilates (isLocal_actMv hα r)
      (P := MvPolynomial.finSuccEquiv R r P)
      (fun h0 => hP ((MvPolynomial.finSuccEquiv R r).injective (by rw [h0, map_zero])))
      (F := fun t y => F (Fin.cons t y.1) y.2) (fun x => hinj x.2 x.1)
      (fun t => funext fun x =>
        (act_finSuccEquiv r P (fun x => F x.1 x.2) t x).trans (congrFun h _))
    have e2 : ∀ i, {p : (Fin r → ℤ) × ℤ | F (Fin.cons p.2 p.1) i ≠ 0}.Finite := fun i =>
      (hF i).preimage (f := fun p : (Fin r → ℤ) × ℤ => (Fin.cons p.2 p.1 : Fin (r + 1) → ℤ))
        (fun a _ b _ h => Prod.ext (by simpa using congrArg Fin.tail h) (by simpa using congrFun h 0))
    obtain ⟨c, hc, hc0⟩ := ih hQ (F := fun y i => ∑ᶠ t : ℤ, F (Fin.cons t y) i)
      (fun i => ((e2 i).image Prod.fst).subset fun y hy => by
        by_contra hn
        refine hy ((finsum_congr fun t => ?_).trans finsum_zero)
        by_contra ht
        exact hn ⟨(y, t), ht, rfl⟩) hQ0
    refine ⟨c, hc, ?_⟩
    rw [← hc0]
    refine congrArg _ (funext fun i => ?_)
    rw [← finsum_curry (fun p : (Fin r → ℤ) × ℤ => F (Fin.cons p.2 p.1) i) (e2 i)]
    exact (finsum_comp_equiv ((Equiv.prodComm _ _).trans (Fin.consEquiv fun _ => ℤ))
      (f := fun k => F k i)).symm

end QHolonomic
