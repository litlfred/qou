import QOU.RealAlgebraic.SignFamilies
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# The Tarski–Seidenberg theorem

A condition `S φ y` on an evaluation `φ : A →+* K` of the parameters and a point `y : σ → K` is
*definable* when the signs of finitely many polynomials in `MvPolynomial σ A` decide it
(`IsDefinable`). These are the semialgebraic conditions, with parameters in `A`.

* Definable conditions are closed under `∧`, `∨`, `¬` and substitution of polynomials.
* `IsDefinable.exists`, `IsDefinable.forall`: **Tarski–Seidenberg.** They are closed under
  quantifiers over finitely many variables. The proof is one application of
  `exists_finite_lineMatch` for each variable.
* `exists_finite_boundary`: with one parameter `q` (`A = K[X]`) and no free variable, a definable
  condition is constant on every interval that avoids a finite set.

Everything is over an ordered commutative ring that satisfies `OrderedLine`. The real case, and the
statement that a definable subset of the real line is open and closed up to finitely many points, are in
`QOU.Transcendental.RealAlgebraic.RealLine`.

Sources: Bochnak, Coste, Roy, *Real Algebraic Geometry*, Theorem 2.2.1 and Proposition 2.1.7.
-/

open Polynomial

namespace QOU.RealAlgebraic

section Formula
variable {A K : Type*} [CommRing A] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The signs of finitely many polynomials decide `S`. -/
def IsDefinable (σ : Type*) (S : (A →+* K) → (σ → K) → Prop) : Prop :=
  ∃ M : Set (MvPolynomial σ A), M.Finite ∧ ∀ φ ψ : A →+* K, ∀ y z : σ → K,
    (∀ p ∈ M, SignType.sign (MvPolynomial.eval₂ φ y p) = SignType.sign (MvPolynomial.eval₂ ψ z p)) →
      (S φ y ↔ S ψ z)

variable {σ : Type*} {S T : (A →+* K) → (σ → K) → Prop}

omit [IsStrictOrderedRing K] in
/-- A sign condition is definable. -/
theorem isDefinable_sign (p : MvPolynomial σ A) (s : SignType) :
    IsDefinable σ fun (φ : A →+* K) y => SignType.sign (MvPolynomial.eval₂ φ y p) = s :=
  ⟨{p}, Set.finite_singleton _, fun φ ψ y z h => by
    have := h p rfl
    simp only [this]⟩

omit [IsStrictOrderedRing K] in
/-- A weak inequality is definable. -/
theorem isDefinable_nonneg (p : MvPolynomial σ A) :
    IsDefinable σ fun (φ : A →+* K) y => 0 ≤ MvPolynomial.eval₂ φ y p :=
  ⟨{p}, Set.finite_singleton _, fun φ ψ y z h => by
    have := h p rfl
    change 0 ≤ _ ↔ 0 ≤ _
    rw [← sign_nonneg_iff, this, sign_nonneg_iff]⟩

omit [IsStrictOrderedRing K] in
/-- A strict inequality is definable. -/
theorem isDefinable_pos (p : MvPolynomial σ A) :
    IsDefinable σ fun (φ : A →+* K) y => 0 < MvPolynomial.eval₂ φ y p :=
  ⟨{p}, Set.finite_singleton _, fun φ ψ y z h => by
    have := h p rfl
    change 0 < _ ↔ 0 < _
    rw [← sign_eq_one_iff, this, sign_eq_one_iff]⟩

omit [IsStrictOrderedRing K] in
/-- An equation is definable. -/
theorem isDefinable_eq_zero (p : MvPolynomial σ A) :
    IsDefinable σ fun (φ : A →+* K) y => MvPolynomial.eval₂ φ y p = 0 :=
  ⟨{p}, Set.finite_singleton _, fun φ ψ y z h => by
    have := h p rfl
    change _ = 0 ↔ _ = 0
    rw [← sign_eq_zero_iff, this, sign_eq_zero_iff]⟩

omit [IsStrictOrderedRing K] in
/-- Negation. -/
theorem IsDefinable.not (hS : IsDefinable σ S) : IsDefinable σ fun φ y => ¬ S φ y := by
  obtain ⟨M, hM, h⟩ := hS
  exact ⟨M, hM, fun φ ψ y z hs => not_congr (h φ ψ y z hs)⟩

omit [IsStrictOrderedRing K] in
/-- Conjunction. -/
theorem IsDefinable.and (hS : IsDefinable σ S) (hT : IsDefinable σ T) :
    IsDefinable σ fun φ y => S φ y ∧ T φ y := by
  obtain ⟨M, hM, h⟩ := hS
  obtain ⟨N, hN, h'⟩ := hT
  exact ⟨M ∪ N, hM.union hN, fun φ ψ y z hs => and_congr (h φ ψ y z fun p hp => hs p (Or.inl hp))
    (h' φ ψ y z fun p hp => hs p (Or.inr hp))⟩

omit [IsStrictOrderedRing K] in
/-- Definability respects equivalence. -/
theorem IsDefinable.congr (hS : IsDefinable σ S) (h : ∀ φ y, S φ y ↔ T φ y) : IsDefinable σ T := by
  obtain rfl : S = T := by funext φ y; exact propext (h φ y)
  exact hS

omit [IsStrictOrderedRing K] in
/-- Disjunction. -/
theorem IsDefinable.or (hS : IsDefinable σ S) (hT : IsDefinable σ T) :
    IsDefinable σ fun φ y => S φ y ∨ T φ y :=
  (hS.not.and hT.not).not.congr fun φ y => by tauto

omit [IsStrictOrderedRing K] in
/-- A condition that does not depend on the point is definable. -/
theorem isDefinable_const (P : Prop) : IsDefinable (A := A) (K := K) σ fun _ _ => P :=
  ⟨∅, Set.finite_empty, fun _ _ _ _ _ => Iff.rfl⟩

omit [IsStrictOrderedRing K] in
/-- Finite conjunction. -/
theorem isDefinable_forall_finite {ι : Type*} [Finite ι] {S : ι → (A →+* K) → (σ → K) → Prop}
    (h : ∀ i, IsDefinable σ (S i)) : IsDefinable σ fun φ y => ∀ i, S i φ y := by
  choose M hM h using h
  refine ⟨⋃ i, M i, Set.finite_iUnion hM, fun φ ψ y z hs => forall_congr' fun i =>
    h i φ ψ y z fun p hp => hs p (Set.mem_iUnion_of_mem i hp)⟩

omit [IsStrictOrderedRing K] in
/-- Substitution of polynomials for the variables. -/
theorem IsDefinable.subst (hS : IsDefinable σ S) {τ : Type*} (t : σ → MvPolynomial τ A) :
    IsDefinable τ fun φ y => S φ fun i => MvPolynomial.eval₂ φ y (t i) := by
  obtain ⟨M, hM, h⟩ := hS
  refine ⟨MvPolynomial.aeval t '' M, hM.image _, fun φ ψ y z hs => h _ _ _ _ fun p hp => ?_⟩
  have key : ∀ (χ : A →+* K) (w : τ → K) (p : MvPolynomial σ A), MvPolynomial.eval₂ χ w (MvPolynomial.aeval t p) =
      MvPolynomial.eval₂ χ (fun i => MvPolynomial.eval₂ χ w (t i)) p := fun χ w p => by
    induction p using MvPolynomial.induction_on with
    | C a => simp [MvPolynomial.algebraMap_eq]
    | add p q hp hq => simp only [map_add, MvPolynomial.eval₂_add, hp, hq]
    | mul_X p i hp => simp only [map_mul, MvPolynomial.eval₂_mul, hp, MvPolynomial.aeval_X,
        MvPolynomial.eval₂_X]
  rw [← key, ← key]
  exact hs _ ⟨p, hp, rfl⟩

/-- One existential quantifier can be eliminated. -/
theorem IsDefinable.exists_option (H : OrderedLine K) {S : (A →+* K) → (Option σ → K) → Prop}
    (hS : IsDefinable (Option σ) S) :
    IsDefinable σ fun φ y => ∃ x, S φ fun o => o.elim x y := by
  obtain ⟨M, hM, h⟩ := hS
  obtain ⟨N, hN, h'⟩ := exists_finite_lineMatch (A := MvPolynomial σ A) H
    (hM.toFinset.val.map fun p => MvPolynomial.optionEquivLeft A σ p)
  refine ⟨N, hN, fun φ ψ y z hs => ?_⟩
  have key : ∀ (χ : A →+* K) (w : σ → K) (x : K) (p : MvPolynomial (Option σ) A),
      ((MvPolynomial.optionEquivLeft A σ p).map (MvPolynomial.eval₂Hom χ w)).eval x =
        MvPolynomial.eval₂ χ (fun o => o.elim x w) p := by
    intro χ w x p
    induction p using MvPolynomial.induction_on with
    | C a => simp [MvPolynomial.optionEquivLeft_C]
    | add p q hp hq => simp only [map_add, Polynomial.map_add, eval_add, hp, hq, MvPolynomial.eval₂_add]
    | mul_X p i hp =>
      simp only [map_mul, Polynomial.map_mul, eval_mul, hp, MvPolynomial.eval₂_mul,
        MvPolynomial.eval₂_X]
      congr 1
      cases i with
      | none => simp [MvPolynomial.optionEquivLeft_X_none]
      | some j => simp [MvPolynomial.optionEquivLeft_X_some]
  obtain ⟨e, he⟩ := h' (MvPolynomial.eval₂Hom φ y) (MvPolynomial.eval₂Hom ψ z) hs
  have hx : ∀ x, (S φ fun o => o.elim x y) ↔ S ψ fun o => o.elim (e x) z := fun x =>
    h _ _ _ _ fun p hp => by
      rw [← key, ← key]
      exact he _ (Multiset.mem_map_of_mem _ (Finset.mem_def.1 (hM.mem_toFinset.2 hp))) x
  exact ⟨fun ⟨x, h1⟩ => ⟨e x, (hx x).1 h1⟩, fun ⟨x, h1⟩ => ⟨e.symm x, (hx _).2 (by simpa using h1)⟩⟩

omit [IsStrictOrderedRing K] in
/-- Renaming of variables. -/
theorem IsDefinable.comp (hS : IsDefinable σ S) {τ : Type*} (f : σ → τ) :
    IsDefinable τ fun φ y => S φ (y ∘ f) :=
  (hS.subst fun i => MvPolynomial.X (f i)).congr fun φ y => by
    simp only [MvPolynomial.eval₂_X]; rfl

/-- **Tarski–Seidenberg theorem.** The projection of a definable condition along finitely many
variables is definable. -/
theorem IsDefinable.exists (H : OrderedLine K) (τ : Type) [Finite τ] :
    ∀ {σ : Type} {S : (A →+* K) → (σ ⊕ τ → K) → Prop}, IsDefinable (σ ⊕ τ) S →
      IsDefinable σ fun φ y => ∃ x : τ → K, S φ (Sum.elim y x) := by
  induction τ using Finite.induction_empty_option with
  | of_equiv e ih =>
    intro σ S hS
    refine (ih (hS.comp (Sum.map id e.symm))).congr fun φ y => ?_
    constructor
    · rintro ⟨x, h⟩
      refine ⟨x ∘ e.symm, ?_⟩
      convert h using 1
      funext i; cases i <;> rfl
    · rintro ⟨x, h⟩
      refine ⟨x ∘ e, ?_⟩
      convert h using 1
      funext i; cases i <;> simp
  | h_empty =>
    intro σ S hS
    refine (hS.comp (Sum.elim id PEmpty.elim)).congr fun φ y => ?_
    constructor
    · intro h
      refine ⟨PEmpty.elim, ?_⟩
      convert h using 1
      funext i; rcases i with i | i <;> first | rfl | exact i.elim
    · rintro ⟨x, h⟩
      convert h using 1
      funext i; rcases i with i | i <;> first | rfl | exact i.elim
  | @h_option τ _ ih =>
    intro σ S hS
    let f : σ ⊕ Option τ → Option (σ ⊕ τ) :=
      Sum.elim (fun i => some (Sum.inl i)) fun o => o.elim none fun j => some (Sum.inr j)
    refine (ih ((hS.comp f).exists_option H)).congr fun φ y => ?_
    constructor
    · rintro ⟨x, x₀, h⟩
      refine ⟨fun o => o.elim x₀ x, ?_⟩
      convert h using 1
      funext i; rcases i with i | _ | i <;> rfl
    · rintro ⟨x, h⟩
      refine ⟨x ∘ some, x none, ?_⟩
      convert h using 1
      funext i; rcases i with i | _ | i <;> rfl

/-- Universal quantification over finitely many variables. -/
theorem IsDefinable.forall (H : OrderedLine K) {σ τ : Type} [Finite τ]
    {S : (A →+* K) → (σ ⊕ τ → K) → Prop} (hS : IsDefinable (σ ⊕ τ) S) :
    IsDefinable σ fun φ y => ∀ x : τ → K, S φ (Sum.elim y x) :=
  (hS.not.exists H τ).not.congr fun φ y => by push_neg; rfl

end Formula

section Line
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A definable condition on one parameter is constant between finitely many points. -/
theorem exists_finite_boundary (H : OrderedLine K) {S : (K[X] →+* K) → (Empty → K) → Prop}
    (hS : IsDefinable Empty S) :
    ∃ B : Set K, B.Finite ∧ ∀ a b, (∀ x ∈ B, ¬ (min a b ≤ x ∧ x ≤ max a b)) →
      (S (evalRingHom a) Empty.elim ↔ S (evalRingHom b) Empty.elim) := by
  obtain ⟨M, hM, h⟩ := hS
  let N : Set K[X] := (MvPolynomial.isEmptyRingEquiv K[X] Empty) '' M
  refine ⟨⋃ p ∈ {p | p ∈ N ∧ p ≠ 0}, {x | p.eval x = 0}, ?_, fun a b hab => h _ _ _ _ fun p hp => ?_⟩
  · refine ((hM.image _).subset fun p hp => hp.1).biUnion fun p hp => ?_
    exact (Multiset.finite_toSet p.roots).subset fun x hx => (mem_roots hp.2).2 hx
  · obtain ⟨r, rfl⟩ := MvPolynomial.C_surjective (R := K[X]) Empty p
    rw [MvPolynomial.eval₂_C, MvPolynomial.eval₂_C]
    by_cases hr : r = 0
    · simp [hr]
    · exact sign_eq_of_no_root H r fun x h1 h2 h0 =>
        hab x (Set.mem_biUnion (x := r) ⟨⟨_, hp, by simp⟩, hr⟩ h0) ⟨h1, h2⟩

end Line

end QOU.RealAlgebraic
