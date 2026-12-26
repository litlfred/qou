/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.SkeinTraceValues
import BraidKnotOctonion.Topology.PL.LinkDiagram.ColouringState
import QOU.BraidsAndKnots.GenBraid.DiagramCrossings
import Mathlib.RingTheory.Localization.FractionRing

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The Conway polynomial from a diagram

Let `D` be a function on links with the Conway skein relation `D(+) - D(-) = (s - s⁻¹) D(smoothed)` over a commutative ring, for a unit
`s`, with value `1` on the unknot and `0` where an unlinked strand is present (`IsConway`).

* `isConwayState`: on the states of a diagram it is given by the determinant of the colouring equations (`Shadow.colourDet_eq`).
* `HasConway c P`: the polynomial `P` over `ℤ` gives the value of every such `D` on the class `c`, as `P(s - s⁻¹)`.
* `exists_hasConway`: every link with a diagram has such a polynomial. This is its Conway polynomial.
* `colourDet_eq_eval`: over the Laurent polynomials in `q`, the determinant of the colouring equations of a diagram is a power of `q`
  times `P(q - q⁻¹)`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shadow

open Equiv MathlibExt.LinkDiagram

variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] {D : Shadow V X}

/-- The determinant of the colouring equations is compatible with ring homomorphisms. -/
theorem colourDet_map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (q qi : R) (v₀ : V) (A : Finset X) (ε : X → Bool) :
    φ (D.colourDet q qi v₀ A ε) = D.colourDet (φ q) (φ qi) v₀ A ε := by
  have he : ∀ v i : V, φ (ed R v i) = ed S v i := fun v i => by
    unfold ed
    by_cases h : i = v
    · subst h; rw [Pi.single_eq_same, Pi.single_eq_same, map_one]
    · rw [Pi.single_eq_of_ne h, Pi.single_eq_of_ne h, map_zero]
  have ho : ∀ v i : V, φ (D.out q qi A ε v i) = D.out (φ q) (φ qi) A ε v i := fun v i => by
    simp only [out, Pi.add_apply, Finset.sum_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, map_add, map_sum, map_mul, map_sub, he, wa, wc,
      apply_ite φ, map_zero, map_one, map_pow]
  unfold colourDet
  rw [Pi.basisFun_det, Pi.basisFun_det]
  refine (φ.map_det _).trans (congrArg _ (funext fun u => funext fun i => ?_))
  change φ (D.row q qi v₀ A ε u i) = D.row (φ q) (φ qi) v₀ A ε u i
  unfold row
  split_ifs
  · exact he _ _
  · rw [Pi.sub_apply, Pi.sub_apply, map_sub, he, ho]

/-- **Induction over the states of a diagram**: a property holds for all states if, for each set of kept crossings, it holds for some choice
of signs, and if a change of one sign keeps it when it holds for the smoothed state. -/
theorem state_induction {Φ : Finset X → (X → Bool) → Prop} (hc : ∀ A ε ε', (∀ x ∈ A, ε x = ε' x) → Φ A ε → Φ A ε')
    (hs : ∀ A ε, ∀ x ∈ A, Φ (A.erase x) ε → (Φ A (Function.update ε x true) ↔ Φ A (Function.update ε x false)))
    (h : ∀ A, ∃ ε, Φ A ε) (A : Finset X) (ε : X → Bool) : Φ A ε := by
  induction hn : A.card using Nat.strong_induction_on generalizing A ε with
  | _ n ih =>
  subst hn
  obtain ⟨ε₀, h₀⟩ := h A
  have key : ∀ E : Finset X, E ⊆ A → Φ A fun x => if x ∈ E then ε x else ε₀ x := by
    intro E
    induction E using Finset.induction_on with
    | empty => intro _; simpa using h₀
    | insert x E hx ihE =>
      intro hE
      have hxA := hE (Finset.mem_insert_self x E)
      have h1 := ihE ((Finset.subset_insert x E).trans hE)
      set η : X → Bool := fun x => if x ∈ E then ε x else ε₀ x with hη
      have e : (fun y => if y ∈ insert x E then ε y else ε₀ y) = Function.update η x (ε x) := by
        funext y
        by_cases hy : y = x
        · subst hy; rw [Function.update_self, if_pos (Finset.mem_insert_self _ _)]
        · simp [hη, hy]
      have s := hs A η x hxA (ih _ (Finset.card_erase_lt_of_mem hxA) _ η rfl)
      have u : η = Function.update η x (η x) := (Function.update_eq_self x η).symm
      rw [e]
      rw [u] at h1
      cases h2 : ε x <;> cases h3 : η x <;> rw [h3] at h1 <;> first | exact h1 | exact s.1 h1 | exact s.2 h1
  exact hc A _ ε (fun x hx => if_pos hx) (key A subset_rfl)

end QOU.MathlibExt.PL.Shadow

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier PolygonalLink MathlibExt.LinkDiagram CombinatorialMapEuler Shadow QOU.SchurWeyl.HomflyDegree

section Class

variable {R : Type*} [CommRing R] {s : Rˣ} {F : BraidClosure → R}

/-- A function on closed braids as a function on classes of links; `0` for the empty link. -/
noncomputable def classF (F : BraidClosure → R) (c : LinkClass) : R :=
  if h : 0 < c.card then F (braidClosureEquiv.symm ⟨c, h⟩) else 0

lemma classF_type (x : LinkType) : classF F x.1 = F (braidClosureEquiv.symm x) := by
  unfold classF; rw [dif_pos x.2]; rfl

lemma classF_braidLink (n : ℕ) (b : Braid n) : classF F (braidLink n b) = F (close ⟨n, b⟩) := by
  have := classF_type (F := F) (braidClosureEquiv (close ⟨n, b⟩))
  rwa [Equiv.symm_apply_apply] at this

lemma increasing_one (n : ℕ) : Increasing n 0 (1 : Braid n) := by
  induction n with
  | zero => exact .one
  | succ n ih => have := ih.stab; rwa [_root_.map_one] at this

/-- The value on the unlink with `n + 1` components. -/
lemma classF_unlink (hF : IsConway s F) (n : ℕ) : classF F ⟦closureLink (n := n + 1) []⟧ = if n = 0 then 1 else 0 := by
  have e : (⟦closureLink (n := n + 1) []⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid []) :=
    (braidLink_mk (m := n) []).symm
  rw [e, classF_braidLink]
  refine ((increasing_one n).conway hF).trans ?_
  simp only [eq_comm]

lemma classF_skein (hF : IsConway s F) {x y z : LinkType} (h : SkeinTypes x y z) :
    classF F x.1 - classF F y.1 = ((s : R) - ((s⁻¹ : Rˣ) : R)) * classF F z.1 := by
  obtain ⟨m, β, γ, i, rfl, rfl, rfl⟩ := (skeinTypes_iff x y z).1 h
  simp only [classF_type, Equiv.symm_apply_apply]
  exact hF.skein m β γ i

variable {V X : Type} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] {D : Shadow V X}

lemma classF_tower [Nonempty V] (hF : IsConway s F) {A : Finset X} {ε : X → Bool} {h : V → ℝ} (hf : D.Fits A ε h) {n : ℕ}
    (ht : ∀ L, D.IsLift A h L → ∃ (k : Fin n → ℕ) (p : _ → ℕ → _), IsTower (ht 1) k p L) :
    classF F ⟦stateLink D A ε⟧ = if n = 1 then 1 else 0 := by
  obtain ⟨L, hL⟩ := Shadow.exists_isLift hf
  obtain ⟨k, p, hT⟩ := ht L hL
  have e := isTower_type (Or.inl rfl) hT
  have h0 : 0 < n := by rw [← closureLink_nil_k n, ← e.card_eq]; exact card_pos_of_isLift hL
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨_, (Nat.succ_pred_eq_of_pos h0).symm⟩
  rw [stateLink_type hf hL, (Quotient.sound e : (⟦L⟧ : LinkClass) = _), classF_unlink hF]
  simp only [Nat.add_eq_right]

/-- **The values on the states of a diagram.** -/
theorem isConwayState [Nonempty V] (hF : IsConway s F) : D.IsConwayState s fun A ε => classF F ⟦stateLink D A ε⟧ where
  congr A ε ε' h := by
    obtain ⟨L, hL⟩ := Shadow.exists_isLift (D.fits_signHeight A ε)
    rw [stateLink_type (D.fits_signHeight A ε) hL, stateLink_type ((D.fits_signHeight A ε).congr h) hL]
  skein A ε x hx := by
    obtain ⟨P, N, O, K, ht, he, ⟨h1, f1, l1⟩, ⟨h2, f2, l2⟩, ⟨h3, f3, l3⟩⟩ := D.exists_skeinTriple hx ε
    have hN : 0 < N.k := he.card_eq ▸ card_pos_of_isLift l2
    rw [stateLink_type f1 l1, stateLink_type f2 l2, stateLink_type f3 l3, ← (Quotient.sound he : (⟦N⟧ : LinkClass) = ⟦K⟧)]
    exact classF_skein hF (x := ⟨⟦P⟧, card_pos_of_isLift l1⟩) (y := ⟨⟦N⟧, hN⟩) (z := ⟨⟦O⟧, card_pos_of_isLift l3⟩)
      ⟨P, N, O, ht, rfl, rfl, rfl⟩
  one A ε h hf ht := by rw [classF_tower hF hf ht, if_pos rfl]
  zero A ε h n hn hf ht := by rw [classF_tower hF hf ht, if_neg (by omega)]

end Class

/-- **The Conway polynomial** of a class of links: it gives the value of every function with the Conway skein relation. -/
def HasConway.{u} (c : LinkClass) (P : Polynomial ℤ) : Prop :=
  ∀ (R : Type u) [CommRing R] (s : Rˣ) (F : BraidClosure → R), IsConway s F →
    classF F c = P.eval₂ (Int.castRingHom R) ((s : R) - ((s⁻¹ : Rˣ) : R))

variable {V X : Type} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] {D : Shadow V X}

/-- **Every link with a diagram has a Conway polynomial.** -/
theorem exists_hasConway.{u} [Nonempty V] {ε : X → Bool} {h : V → ℝ} (hf : D.Fits Finset.univ ε h) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : D.IsLift Finset.univ h L) : ∃ P, HasConway.{0} ⟦L⟧ P ∧ HasConway.{u} ⟦L⟧ P := by
  rw [← stateLink_type hf hL]
  refine state_induction (Φ := fun A ε => ∃ P, HasConway.{0} ⟦stateLink D A ε⟧ P ∧ HasConway.{u} ⟦stateLink D A ε⟧ P)
    (fun A ε ε' hc ⟨P, h1, h2⟩ => ⟨P, fun R _ s F hF => ?_, fun R _ s F hF => ?_⟩) (fun A ε x hx ⟨P₀, h1, h2⟩ => ⟨?_, ?_⟩) (fun A => ?_) _ _
  · rw [← h1 R s F hF]; exact ((isConwayState hF).congr A ε ε' hc).symm
  · rw [← h2 R s F hF]; exact ((isConwayState hF).congr A ε ε' hc).symm
  · obtain ⟨ε, h, f1, -, t1, -⟩ := D.exists_descending A
    refine ⟨ε, if numCycles (D.next A) = 1 then 1 else 0, fun R _ s F hF => ?_, fun R _ s F hF => ?_⟩
    · rw [classF_tower hF f1 t1]; split_ifs <;> simp
    · rw [classF_tower hF f1 t1]; split_ifs <;> simp
  · rintro ⟨P, k1, k2⟩
    refine ⟨P - Polynomial.X * P₀, fun R _ s F hF => ?_, fun R _ s F hF => ?_⟩
    · have := (isConwayState (D := D) hF).skein A ε x hx
      rw [k1 R s F hF, h1 R s F hF] at this
      rw [Polynomial.eval₂_sub, Polynomial.eval₂_mul, Polynomial.eval₂_X]; linear_combination -this
    · have := (isConwayState (D := D) hF).skein A ε x hx
      rw [k2 R s F hF, h2 R s F hF] at this
      rw [Polynomial.eval₂_sub, Polynomial.eval₂_mul, Polynomial.eval₂_X]; linear_combination -this
  · rintro ⟨P, k1, k2⟩
    refine ⟨P + Polynomial.X * P₀, fun R _ s F hF => ?_, fun R _ s F hF => ?_⟩
    · have := (isConwayState (D := D) hF).skein A ε x hx
      rw [k1 R s F hF, h1 R s F hF] at this
      rw [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_X]; linear_combination this
    · have := (isConwayState (D := D) hF).skein A ε x hx
      rw [k2 R s F hF, h2 R s F hF] at this
      rw [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_X]; linear_combination this

open LaurentPolynomial

/-- The Laurent polynomials in `q` over `ℤ` embed in a ring with a function that has the Conway skein relation for `z = q - q⁻¹`. -/
theorem exists_isConway_laurent : ∃ (E : Type) (_ : CommRing E) (φ : ℤ[T;T⁻¹] →+* E) (s : Eˣ) (F : BraidClosure → E),
    Function.Injective φ ∧ IsConway s F ∧ (s : E) = φ (T 1) ∧ ((s⁻¹ : Eˣ) : E) = φ (T (-1)) ∧ ∀ n : ℤ, ((s ^ n : Eˣ) : E) = φ (T n) := by
  set E := FractionRing ℤ[T;T⁻¹]
  set φ : ℤ[T;T⁻¹] →+* E := algebraMap _ _ with hφ
  have hinj : Function.Injective φ := IsFractionRing.injective _ _
  let q : ℤ[T;T⁻¹]ˣ := ⟨T 1, T (-1), by rw [← T_add]; exact T_zero, by rw [← T_add]; exact T_zero⟩
  have hq : ∀ n : ℤ, ((q ^ n : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T n := by
    have h1 : ∀ k : ℕ, ((q ^ k : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T k := fun k => by
      rw [Units.val_pow_eq_pow_val]; change (T 1) ^ k = _; rw [T_pow, mul_one]
    have h2 : ∀ k : ℕ, ((q⁻¹ ^ k : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T (-k) := fun k => by
      rw [Units.val_pow_eq_pow_val]; change (T (-1)) ^ k = _; rw [T_pow, mul_neg_one]
    intro n
    obtain ⟨k, rfl | rfl⟩ := n.eq_nat_or_neg
    · rw [zpow_natCast, h1]
    · rw [zpow_neg, zpow_natCast, ← inv_pow, h2]
  have hz : (T 1 - T (-1) : ℤ[T;T⁻¹]) ≠ 0 := fun h0 => by
    have h1 : (T 1 : ℤ[T;T⁻¹]) 1 - (T (-1) : ℤ[T;T⁻¹]) 1 = 0 := congrArg (fun f : ℤ →₀ ℤ => f 1) h0
    rw [T_apply, T_apply, if_pos rfl, if_neg (by norm_num), sub_zero] at h1
    exact one_ne_zero h1
  set s : Eˣ := Units.map φ.toMonoidHom q with hs
  have s1 : (s : E) = φ (T 1) := rfl
  have s2 : ((s⁻¹ : Eˣ) : E) = φ (T (-1)) := rfl
  have hzs : ((s : E) - ((s⁻¹ : Eˣ) : E)) * ((s : E) - ((s⁻¹ : Eˣ) : E))⁻¹ = 1 := by
    refine mul_inv_cancel₀ ?_
    rw [s1, s2, ← map_sub]; exact (map_ne_zero_iff φ hinj).2 hz
  exact ⟨E, inferInstance, φ, s, _, hinj, isConway_conway _ hzs, s1, s2, fun n => by rw [hs, ← map_zpow, ← hq]; rfl⟩

/-- **The determinant of the colouring equations is the Conway polynomial**, up to a power of `q`, over every commutative ring. -/
theorem colourDet_eq_eval {R : Type*} [CommRing R] {v₀ : V} (h₀ : ∀ x, D.r v₀ ∉ D.hull x) {ε : X → Bool} {h : V → ℝ}
    (hf : D.Fits Finset.univ ε h) {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : D.IsLift Finset.univ h L) {P : Polynomial ℤ}
    (hP : HasConway.{0} ⟦L⟧ P) : ∃ m : ℤ, D.colourDet (T 1 : R[T;T⁻¹]) (T (-1)) v₀ Finset.univ ε =
      T m * P.eval₂ (Int.castRingHom R[T;T⁻¹]) (T 1 - T (-1)) := by
  haveI : Nonempty V := ⟨v₀⟩
  suffices h : ∃ m : ℤ, D.colourDet (T 1 : ℤ[T;T⁻¹]) (T (-1)) v₀ Finset.univ ε =
      T m * P.eval₂ (Int.castRingHom ℤ[T;T⁻¹]) (T 1 - T (-1)) by
    obtain ⟨m, h⟩ := h
    let ψ : ℤ[T;T⁻¹] →+* R[T;T⁻¹] := AddMonoidAlgebra.mapRangeRingHom ℤ (Int.castRingHom R)
    have hT : ∀ n : ℤ, ψ (T n) = T n := fun n =>
      (AddMonoidAlgebra.mapRangeRingHom_single _ n 1).trans (by rw [map_one]; rfl)
    refine ⟨m, ?_⟩
    have h1 := congrArg ψ h
    rw [colourDet_map, map_mul, hT, hT, hT, Polynomial.hom_eval₂, map_sub, hT, hT] at h1
    rw [h1]; congr 2; exact RingHom.ext_int _ _
  obtain ⟨E, _, φ, s, F, hinj, hF, s1, s2, h2⟩ := exists_isConway_laurent
  have h1 := colourDet_eq (D := D) (isConwayState hF) h₀ Finset.univ ε
  simp only at h1
  rw [stateLink_type hf hL, hP E s _ hF, s1, s2, ← colourDet_map, ← map_sub] at h1
  have h5 : P.eval₂ (Int.castRingHom E) (φ (T 1 - T (-1))) = φ (P.eval₂ (Int.castRingHom ℤ[T;T⁻¹]) (T 1 - T (-1))) := by
    rw [Polynomial.hom_eval₂]; congr 1; exact RingHom.ext_int _ _
  rw [h2, h2, h5, ← map_mul, ← map_mul] at h1
  have h3 := hinj h1
  refine ⟨D.descWrithe v₀ - stateWrithe Finset.univ ε, ?_⟩
  have h4 : (T (-stateWrithe Finset.univ ε) : ℤ[T;T⁻¹]) * T (stateWrithe Finset.univ ε) = 1 := by
    rw [← T_add, neg_add_cancel, T_zero]
  rw [sub_eq_add_neg, T_add]
  linear_combination (T (-stateWrithe Finset.univ ε) : ℤ[T;T⁻¹]) * h3 - D.colourDet (T 1 : ℤ[T;T⁻¹]) (T (-1)) v₀ Finset.univ ε * h4

end QOU.MathlibExt.PL.GeomBraid
