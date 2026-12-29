/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.SymmetricFiveModule
import QOU.MathlibExt.RiemannHurwitz.InvariantTorsionBound
import QOU.MathlibExt.RiemannHurwitz.BringOrbitsAndQuotients

/-!
# The classes of order two on Bring's curve

The symmetric group `S₅` acts on the group `M` of divisor classes `x` with `2 x = 0`. The quotients of the curve by a 5-cycle and by
`⟨(0 1), (2 3)⟩` have genus 0, so the sums over these groups are zero on `M`. By `SymmetricFive.IsEvenModule.coordEquiv`, `M` is the group of
words of length five with sum zero in the letters `W`, the classes that the stabiliser of `4` fixes.

* `BringAut.isEvenModule`: this structure.
* `BringAut.card_letters_le`: there are at most four letters. Two letters give a class that `(0 1 2)` fixes; the quotient by `Sym {0, 1, 2}`
  has genus 0 and its six branch orbits are the six fixed points of `(0 1)`, so there are at most `2⁴` such classes
  (`ncard_invariant_torsion_le`).
* `BringAut.even_degree`: a divisor that `(0 1)` and `(2 3)` leave invariant has even degree, because no point is fixed by both.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Section 5.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial MulAction Equiv SymmetricFive

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-! ## The Hurwitz formula with fixed points -/

section hurwitz

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- **The Hurwitz formula for a finite group**, with the numbers of fixed points. -/
theorem hurwitz_fixCount (H : Subgroup (E ≃ₐ[k] E)) [Finite H] [Fintype {τ : H // τ ≠ 1}] :
    ∃ g', IsQuotientGenus k H (genus k E) g' ∧
      (2 * genus k E - 2 : ℤ) = Nat.card H * (2 * g' - 2) + ∑ τ : {τ : H // τ ≠ 1}, (fixCount τ.1.1 : ℤ) := by
  obtain ⟨g', h⟩ := exists_quotient (k := k) (E := E) H
  obtain ⟨T, hT, hRH⟩ := h.hurwitz
  refine ⟨g', h, ?_⟩
  rw [hRH, sum_card_stabilizer_sub_one T hT, ← Nat.cast_sum]
  rfl

end hurwitz

/-! ## The groups -/

/-- The permutations of `0, 1, 2`. -/
def symThree : Subgroup S5 where
  carrier := {π | π 3 = 3 ∧ π 4 = 4}
  one_mem' := ⟨rfl, rfl⟩
  mul_mem' := fun {a b} ha hb => ⟨by rw [Perm.mul_apply, hb.1, ha.1], by rw [Perm.mul_apply, hb.2, ha.2]⟩
  inv_mem' := fun {a} ha => ⟨Perm.inv_eq_iff_eq.2 ha.1.symm, Perm.inv_eq_iff_eq.2 ha.2.symm⟩

instance : DecidablePred (· ∈ symThree) := fun π => inferInstanceAs (Decidable (π 3 = 3 ∧ π 4 = 4))

/-- The rotations of `0, 1, 2`. -/
def altThree : Subgroup S5 := symThree ⊓ Perm.sign.ker

instance : DecidablePred (· ∈ altThree) := fun π =>
  inferInstanceAs (Decidable ((π 3 = 3 ∧ π 4 = 4) ∧ Perm.sign π = 1))

/-- The group `{1, (0 1), (2 3), (0 1)(2 3)}`. -/
def kleinFour : Subgroup S5 where
  carrier := {π | π ∈ square 0 1 2 3}
  one_mem' := by decide
  mul_mem' := fun {a b} ha hb => by
    have : ∀ a ∈ square 0 1 2 3, ∀ b ∈ square 0 1 2 3, a * b ∈ square 0 1 2 3 := by decide +kernel
    exact this a ha b hb
  inv_mem' := fun {a} ha => by
    have : ∀ a ∈ square 0 1 2 3, a⁻¹ ∈ square 0 1 2 3 := by decide +kernel
    exact this a ha

instance : DecidablePred (· ∈ kleinFour) := fun π => inferInstanceAs (Decidable (π ∈ square 0 1 2 3))

theorem isHalf_three : IsHalf symThree altThree where
  le := inf_le_left
  odd := by rw [Nat.card_eq_fintype_card]; decide +kernel
  mul_mem := fun a ha b hb ha' hb' => by
    refine ⟨symThree.mul_mem ha hb, ?_⟩
    have h1 : ∀ c ∈ symThree, c ∉ altThree → Perm.sign c = -1 := fun c hc hc' =>
      (Int.units_eq_one_or _).resolve_left fun h => hc' ⟨hc, h⟩
    change Perm.sign (a * b) = 1
    rw [map_mul, h1 a ha ha', h1 b hb hb']; rfl

theorem IsHalf.map {G G' : Type*} [Group G] [Group G'] (φ : G ≃* G') {H C : Subgroup G} (h : IsHalf H C) :
    IsHalf (H.map φ.toMonoidHom) (C.map φ.toMonoidHom) where
  le := Subgroup.map_mono h.le
  odd := by
    rw [Nat.card_congr (C.equivMapOfInjective φ.toMonoidHom φ.injective).toEquiv.symm]; exact h.odd
  mul_mem := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ ha' hb'
    exact ⟨a * b, h.mul_mem a ha b hb (fun h => ha' ⟨a, h, rfl⟩) fun h => hb' ⟨b, h, rfl⟩, map_mul _ _ _⟩

variable (k) in
/-- The action of `S₅` on Bring's curve, with the numbers of fixed points. -/
structure BringAut (z : Fin 5 → E) (φ : S5 ≃* (E ≃ₐ[k] E)) : Prop where
  bring : IsBring k z
  apply : ∀ π i j, φ π (z i / z j) = z (π i) / z (π j)
  two : ∀ π : S5, π.cycleType = {2} → fixCount (φ π) = 6
  three : ∀ π : S5, π.cycleType = {3} → fixCount (φ π) = 0
  four : ∀ π : S5, π.cycleType = {2, 2} → fixCount (φ π) = 2
  five : ∀ π : S5, π.cycleType = {5} → IsQuotientGenus k (Subgroup.zpowers (φ π)) 4 0

theorem IsBring.exists_bringAut [IsAlgClosed k] [CharZero k] {z : Fin 5 → E} (hz : IsBring k z) : ∃ φ, BringAut k z φ := by
  obtain ⟨-, φ, h1, h2⟩ := hz.orbits_and_quotients
  exact ⟨φ, hz, h1, fun π h => (h2 π ({2}, 6, 1) (by simp) h).1, fun π h => (h2 π ({3}, 0, 2) (by simp) h).1,
    fun π h => (h2 π ({2, 2}, 2, 2) (by simp) h).1, fun π h => (h2 π ({5}, 4, 0) (by simp) h).2⟩

variable (k E) in
/-- The classes `x` with `2 x = 0`. -/
def torTwo : AddSubgroup (DivCl k E) where
  carrier := {x | (2 : ℤ) • x = 0}
  zero_mem' := smul_zero _
  add_mem' := fun {a b} ha hb => by
    change (2 : ℤ) • (a + b) = 0
    rw [zsmul_add, ha, hb, add_zero]
  neg_mem' := fun {a} ha => by
    change (2 : ℤ) • (-a) = 0
    rw [zsmul_neg, ha, neg_zero]

/-- The action of `S₅` on the classes of order two. -/
noncomputable abbrev torAct (φ : S5 ≃* (E ≃ₐ[k] E)) : DistribMulAction S5 (torTwo k E) where
  smul π x := ⟨φ π • x.1, by
    change (2 : ℤ) • (φ π • x.1) = 0
    rw [show (2 : ℤ) • (φ π • x.1) = φ π • ((2 : ℤ) • x.1) from (map_zsmul (moveCl (φ π)) 2 x.1).symm, x.2]
    exact smul_zero _⟩
  one_smul x := Subtype.ext (by change φ 1 • x.1 = x.1; rw [map_one, one_smul])
  mul_smul π τ x := Subtype.ext (by change φ (π * τ) • x.1 = φ π • φ τ • x.1; rw [map_mul, mul_smul])
  smul_zero π := Subtype.ext (smul_zero (φ π))
  smul_add π x y := Subtype.ext (smul_add (φ π) x.1 y.1)

/-! ## Sums over the groups -/

section sums

variable (φ : S5 ≃* (E ≃ₐ[k] E)) (H : Subgroup S5) {M : Type*} [AddCommMonoid M]

theorem sum_group [Fintype (H.map φ.toMonoidHom)] {L : List S5} (hL : L.Nodup) (h : ∀ π, π ∈ H ↔ π ∈ L) (f : (E ≃ₐ[k] E) → M) :
    ∑ τ : H.map φ.toMonoidHom, f τ = (L.map fun π => f (φ π)).sum := by
  rw [← List.sum_toFinset _ hL]
  symm
  refine Finset.sum_bij (fun π hπ => ⟨φ π, π, (h π).2 (List.mem_toFinset.1 hπ), rfl⟩) (fun _ _ => Finset.mem_univ _)
    (fun a _ b _ hab => φ.injective (congrArg Subtype.val hab)) ?_ fun _ _ => rfl
  rintro ⟨_, π, hπ, rfl⟩ -
  exact ⟨π, List.mem_toFinset.2 ((h π).1 hπ), rfl⟩

theorem sum_group_ne [Fintype {τ : H.map φ.toMonoidHom // τ ≠ 1}] {L : List S5} (hL : L.Nodup) (h : ∀ π, π ∈ H ∧ π ≠ 1 ↔ π ∈ L)
    (f : (E ≃ₐ[k] E) → M) : ∑ τ : {τ : H.map φ.toMonoidHom // τ ≠ 1}, f τ.1.1 = (L.map fun π => f (φ π)).sum := by
  rw [← List.sum_toFinset _ hL]
  symm
  refine Finset.sum_bij (fun π hπ => ⟨⟨φ π, π, ((h π).2 (List.mem_toFinset.1 hπ)).1, rfl⟩, fun h1 =>
    ((h π).2 (List.mem_toFinset.1 hπ)).2 (φ.injective ((congrArg Subtype.val h1).trans (map_one φ).symm))⟩) (fun _ _ => Finset.mem_univ _)
    (fun a _ b _ hab => φ.injective (congrArg (fun τ => τ.1.1) hab)) ?_ fun _ _ => rfl
  rintro ⟨⟨_, π, hπ, rfl⟩, h1⟩ -
  refine ⟨π, List.mem_toFinset.2 ((h π).1 ⟨hπ, fun h2 => h1 (Subtype.ext ?_)⟩), rfl⟩
  change φ π = 1
  rw [h2, map_one]

theorem card_group : Nat.card (H.map φ.toMonoidHom) = Nat.card H :=
  Nat.card_congr (H.equivMapOfInjective φ.toMonoidHom φ.injective).toEquiv.symm

end sums

namespace BringAut

variable [IsAlgClosed k] [CharZero k] {z : Fin 5 → E} {φ : S5 ≃* (E ≃ₐ[k] E)} (hφ : BringAut k z φ)
include hφ

/-- The quotient has genus 0 if the numbers of fixed points say so. -/
theorem quotient_zero (H : Subgroup S5) {L : List S5} (hL : L.Nodup) (h : ∀ π, π ∈ H ∧ π ≠ 1 ↔ π ∈ L)
    (hs : 6 + 2 * Nat.card H = (L.map fun π => fixCount (φ π)).sum) : IsQuotientGenus k (H.map φ.toMonoidHom) 4 0 := by
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, c, hm, -, -⟩ := exists_model_of_isBring hφ.bring hζ
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ (by norm_num) (by norm_num)
  haveI : Finite (H.map φ.toMonoidHom) := Finite.of_equiv _ (H.equivMapOfInjective φ.toMonoidHom φ.injective).toEquiv
  haveI := Fintype.ofFinite {τ : H.map φ.toMonoidHom // τ ≠ 1}
  obtain ⟨g', h1, h2⟩ := hurwitz_fixCount (k := k) (H.map φ.toMonoidHom)
  rw [← Nat.cast_sum, sum_group_ne φ H hL h fun τ => fixCount τ, ← hs, card_group, hg] at h2
  have h3 : (0 : ℤ) < Nat.card H := by exact_mod_cast Nat.card_pos
  have h4 : (Nat.card H : ℤ) * (2 * g') = 0 := by push_cast at h2; linarith
  have h5 : g' = 0 := by
    have := (mul_eq_zero.1 h4).resolve_left h3.ne'
    omega
  rwa [hg, h5] at h1

theorem quotient_klein : IsQuotientGenus k (kleinFour.map φ.toMonoidHom) 4 0 := by
  refine hφ.quotient_zero kleinFour (L := [swap 0 1, swap 2 3, swap 0 1 * swap 2 3]) (by decide) (by decide +kernel) ?_
  rw [show Nat.card kleinFour = 4 by rw [Nat.card_eq_fintype_card]; decide +kernel]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  rw [hφ.two _ (by decide +kernel), hφ.two _ (by decide +kernel), hφ.four _ (by decide +kernel)]
  rfl

theorem quotient_three : IsQuotientGenus k (symThree.map φ.toMonoidHom) 4 0 := by
  refine hφ.quotient_zero symThree (L := [swap 0 1, swap 0 2, swap 1 2, swap 0 1 * swap 1 2, swap 1 2 * swap 0 1])
    (by decide) (by decide +kernel) ?_
  rw [show Nat.card symThree = 6 by rw [Nat.card_eq_fintype_card]; decide +kernel]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  rw [hφ.two _ (by decide +kernel), hφ.two _ (by decide +kernel), hφ.two _ (by decide +kernel),
    hφ.three _ (by decide +kernel), hφ.three _ (by decide +kernel)]
  rfl

theorem quotient_rots : IsQuotientGenus k ((Subgroup.zpowers (rot 0)).map φ.toMonoidHom) 4 0 := by
  rw [MonoidHom.map_zpowers]
  exact hφ.five _ (by decide +kernel)

omit hφ in
theorem mem_rots : ∀ π : S5, π ∈ Subgroup.zpowers (rot 0) ↔ π ∈ rots := by
  intro π
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  have h5 : (rot 0) ^ 5 = 1 := by decide +kernel
  constructor
  · intro h
    obtain ⟨n, -, rfl⟩ := (mem_zpowers_iff_mem_range_orderOf.1 h |> Finset.mem_image.1)
    have h1 : ∀ m < 5, (rot 0) ^ m ∈ rots := by decide +kernel
    rw [← pow_mod_orderOf, show orderOf (rot 0) = 5 from orderOf_eq_prime h5 (by decide)]
    exact h1 _ (Nat.mod_lt _ (by norm_num))
  · intro h
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 h
    have h1 : rot i = rot 0 ^ (i.1 + 1) := by rw [rot, rot]; simp
    rw [h1]
    exact Subgroup.pow_mem _ (Subgroup.mem_zpowers _) _

/-- **The structure of the group of classes of order two.** -/
theorem isEvenModule : letI := torAct φ; IsEvenModule (torTwo k E) := by
  letI := torAct φ
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, c, hm, -, -⟩ := exists_model_of_isBring hφ.bring hζ
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ (by norm_num) (by norm_num)
  have key : ∀ (H : Subgroup S5) (L : List S5), L.Nodup → (∀ π, π ∈ H ↔ π ∈ L) → IsQuotientGenus k (H.map φ.toMonoidHom) 4 0 →
      ∀ x : torTwo k E, total L x = 0 := by
    intro H L hL h hq x
    haveI : Finite (H.map φ.toMonoidHom) := Finite.of_equiv _ (H.equivMapOfInjective φ.toMonoidHom φ.injective).toEquiv
    haveI := Fintype.ofFinite (H.map φ.toMonoidHom)
    have h1 := sum_smul_eq_zero hq two_ne_zero x.2
    rw [sum_group φ H hL h fun τ => τ • x.1] at h1
    refine Subtype.ext ?_
    rw [total, AddSubgroup.val_list_sum, List.map_map]
    exact h1
  refine ⟨fun x => Subtype.ext ?_, key _ _ (by decide +kernel) mem_rots hφ.quotient_rots,
    key kleinFour _ (by decide +kernel) (fun _ => Iff.rfl) hφ.quotient_klein⟩
  have := x.2
  change (2 : ℤ) • x.1 = 0 at this
  exact (two_zsmul x.1).symm.trans this

/-- **At most four letters.** -/
theorem card_letters_le : letI := torAct φ; Finite (fixedPart (torTwo k E)) ∧ Nat.card (fixedPart (torTwo k E)) ≤ 4 := by
  letI := torAct φ
  have hM := hφ.isEvenModule
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, c, hm, -, -⟩ := exists_model_of_isBring hφ.bring hζ
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ (by norm_num) (by norm_num)
  haveI h1 : ∀ H : Subgroup S5, Finite (H.map φ.toMonoidHom) := fun H =>
    Finite.of_equiv _ (H.equivMapOfInjective φ.toMonoidHom φ.injective).toEquiv
  haveI := Fintype.ofFinite (symThree.map φ.toMonoidHom)
  haveI := Fintype.ofFinite (altThree.map φ.toMonoidHom)
  have m1 : swap 0 1 ∈ symThree := by decide
  have m2 : swap 0 1 ∉ altThree := by decide +kernel
  -- the six fixed points of `(0 1)`
  have h6 : (fixedBy (curvePoints k E) (φ (swap 0 1))).ncard = 6 := hφ.two _ (by decide +kernel)
  haveI : Finite (fixedBy (curvePoints k E) (φ (swap 0 1))) := Set.finite_of_ncard_pos (by omega)
  obtain ⟨e⟩ : Nonempty (Fin (4 + 2) ≃ fixedBy (curvePoints k E) (φ (swap 0 1))) :=
    ⟨(Finite.equivFinOfCardEq h6).symm⟩
  have hfix : ∀ i, φ (swap 0 1) • (e i).1 = (e i).1 := fun i => (e i).2
  have hthree : ∀ π ∈ symThree, π.cycleType = {3} → ∀ ν : curvePoints k E, φ π • ν ≠ ν := by
    intro π hπ' hπ ν hν
    obtain ⟨T, hT, -⟩ := hφ.quotient_three.hurwitz
    have hπ1 : π ≠ 1 := by rintro rfl; simp at hπ
    have h3 : (fixedBy (curvePoints k E) (φ π)).Finite := T.finite_toSet.subset fun μ hμ => by
      by_contra hμT
      have h4 : (⟨φ π, π, hπ', rfl⟩ : symThree.map φ.toMonoidHom) ∈ stabilizer (symThree.map φ.toMonoidHom) μ := hμ
      rw [hT μ hμT, Subgroup.mem_bot] at h4
      exact hπ1 (φ.injective ((congrArg Subtype.val h4).trans (map_one φ).symm))
    have h2 := (Set.ncard_eq_zero h3).1 (hφ.three π hπ)
    exact Set.eq_empty_iff_forall_notMem.1 h2 ν hν
  obtain ⟨hfin, hcard⟩ := ncard_invariant_torsion_le (k := k) (isHalf_three.map φ) hφ.quotient_three (P := fun i => (e i).1)
    (fun i => ⟨φ (swap 0 1), ⟨swap 0 1, m1, rfl⟩, by
      rintro ⟨π, hπ, h⟩
      have : π = swap 0 1 := φ.injective h
      subst this
      exact m2 hπ, hfix i⟩)
    (by
      rintro ν ⟨_, ⟨π, hπ, rfl⟩, hπ', h⟩
      have h2 : ∀ π : S5, π ∈ symThree → π ∉ altThree → ∃ τ ∈ symThree, τ⁻¹ * π * τ = swap 0 1 := by decide +kernel
      obtain ⟨τ, hτ, hc⟩ := h2 π hπ fun h => hπ' ⟨π, h, rfl⟩
      have h3 : (φ τ)⁻¹ • ν ∈ fixedBy (curvePoints k E) (φ (swap 0 1)) := by
        rw [mem_fixedBy, ← hc, map_mul, map_mul, map_inv, smul_smul, mul_assoc, mul_inv_cancel, mul_one, mul_smul]
        exact congrArg _ h
      refine ⟨e.symm ⟨_, h3⟩, ⟨⟨φ τ, τ, hτ, rfl⟩, ?_⟩⟩
      change φ τ • (e (e.symm ⟨_, h3⟩)).1 = ν
      rw [Equiv.apply_symm_apply, smul_inv_smul])
    (by
      rintro i j ⟨⟨_, π, hπ, rfl⟩, h⟩
      change φ π • (e j).1 = (e i).1 at h
      have h2 : ∀ π : S5, π ∈ symThree → π = 1 ∨ π = swap 0 1 ∨ (π * swap 0 1 * π⁻¹ * swap 0 1).cycleType = {3} := by decide +kernel
      refine e.injective (Subtype.ext ?_)
      rcases h2 π hπ with rfl | rfl | h3
      · rw [← h, map_one, one_smul]
      · rw [← h, hfix]
      · refine absurd ?_ (hthree _ (symThree.mul_mem (symThree.mul_mem (symThree.mul_mem hπ m1) (symThree.inv_mem hπ)) m1) h3 (e i).1)
        rw [map_mul, mul_smul, hfix, ← h, smul_smul, ← map_mul, inv_mul_cancel_right, map_mul, mul_smul, hfix])
  let f : fixedPart (torTwo k E) × fixedPart (torTwo k E) → {x : DivCl k E | (2 : ℤ) • x = 0 ∧ ∀ σ ∈ altThree.map φ.toMonoidHom, σ • x = x} :=
    fun w => ⟨(IsEvenModule.pair w).1, (IsEvenModule.pair w).2, by
      rintro _ ⟨π, hπ, rfl⟩
      exact congrArg Subtype.val (hM.smul_pair hπ.1.1 hπ.1.2 w)⟩
  have hf : Function.Injective f := fun v w h => hM.pair_injective (Subtype.ext (congrArg (fun y => y.1) h :))
  haveI := hfin.to_subtype
  haveI h7 : Finite (fixedPart (torTwo k E) × fixedPart (torTwo k E)) := Finite.of_injective f hf
  haveI : Finite (fixedPart (torTwo k E)) := Finite.of_injective (fun w => (w, w)) fun _ _ h => congrArg Prod.fst h
  refine ⟨this, ?_⟩
  have h8 := (Nat.card_le_card_of_injective f hf).trans hcard
  rw [Nat.card_prod] at h8
  by_contra hn
  have := Nat.mul_le_mul (not_le.1 hn) (not_le.1 hn)
  omega

/-- No point is fixed by both `(0 1)` and `(2 3)`. -/
theorem not_fixed (ν : curvePoints k E) : ¬ (φ (swap 0 1) • ν = ν ∧ φ (swap 2 3) • ν = ν) := by
  rintro ⟨h1, h2⟩
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, c, hm, -, -⟩ := exists_model_of_isBring hφ.bring hζ
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ (by norm_num) (by norm_num)
  let H := kleinFour.map φ.toMonoidHom
  haveI : Finite H := Finite.of_equiv _ (kleinFour.equivMapOfInjective φ.toMonoidHom φ.injective).toEquiv
  haveI := isCyclic_stabilizer (k := k) H ν
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := stabilizer H ν)
  have m1 : swap 0 1 ∈ kleinFour := by decide
  have m2 : swap 2 3 ∈ kleinFour := by decide
  let a : stabilizer H ν := ⟨⟨φ (swap 0 1), swap 0 1, m1, rfl⟩, h1⟩
  let b : stabilizer H ν := ⟨⟨φ (swap 2 3), swap 2 3, m2, rfl⟩, h2⟩
  have hg2 : g ^ 2 = 1 := by
    obtain ⟨⟨_, π, hπ, rfl⟩, -⟩ := g
    refine Subtype.ext (Subtype.ext ?_)
    change φ π ^ 2 = 1
    have : ∀ π ∈ square 0 1 2 3, π ^ 2 = 1 := by decide +kernel
    rw [← map_pow, this π hπ, map_one]
  have hab : ∀ y : stabilizer H ν, y = 1 ∨ y = g := fun y => by
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.1 (hg y)
    rcases Int.even_or_odd' n with ⟨m, rfl | rfl⟩
    · left; rw [zpow_mul, zpow_ofNat, hg2, one_zpow]
    · right; rw [zpow_add, zpow_mul, zpow_ofNat, hg2, one_zpow, one_mul, zpow_one]
  have ne : ∀ {π τ : S5}, π ≠ τ → φ π ≠ φ τ := fun h h' => h (φ.injective h')
  have ha : a = g := (hab a).resolve_left fun h => ne (show swap 0 1 ≠ 1 by decide)
    ((congrArg (fun y => y.1.1) h).trans (map_one φ).symm)
  have hb : b = g := (hab b).resolve_left fun h => ne (show swap 2 3 ≠ 1 by decide)
    ((congrArg (fun y => y.1.1) h).trans (map_one φ).symm)
  exact ne (show swap 0 1 ≠ swap 2 3 by decide) (congrArg (fun y => y.1.1) (ha.trans hb.symm))

/-- **A divisor that `(0 1)` and `(2 3)` leave invariant has even degree.** -/
theorem even_degree {D : curvePoints k E →₀ ℤ} (h1 : move (φ (swap 0 1)) D = D) (h2 : move (φ (swap 2 3)) D = D) :
    Even (D.sum fun _ n => n) := by
  have inv : ∀ {σ : E ≃ₐ[k] E}, move σ D = D → ∀ ν, D (σ • ν) = D ν := fun {σ} h ν => by
    conv_lhs => rw [← h, move_apply, inv_smul_smul]
  have sq : ∀ {π : S5}, π * π = 1 → ∀ ν : curvePoints k E, φ π • φ π • ν = ν := fun h ν => by
    rw [smul_smul, ← map_mul, h, map_one, one_smul]
  have two : ∀ n : ZMod 2, n + n = 0 := by decide
  have key : ∀ {π : S5} (hπ : π * π = 1) (hD : move (φ π) D = D) (s : Finset (curvePoints k E)), (∀ ν ∈ s, φ π • ν ∈ s) →
      (∀ ν ∈ s, φ π • ν ≠ ν) → ∑ ν ∈ s, (D ν : ZMod 2) = 0 := fun hπ hD s h h' =>
    Finset.sum_involution (fun ν _ => φ _ • ν) (fun ν _ => by rw [inv hD, two]) (fun ν hν _ => h' ν hν) h fun ν _ => sq hπ ν
  have mem : ∀ {σ : E ≃ₐ[k] E}, move σ D = D → ∀ ν ∈ D.support, σ • ν ∈ D.support := fun h ν hν => by
    rw [Finsupp.mem_support_iff, inv h]; exact Finsupp.mem_support_iff.1 hν
  obtain ⟨F, hF⟩ : ∃ F : Finset (curvePoints k E), ∀ ν, ν ∈ F ↔ ν ∈ D.support ∧ φ (swap 0 1) • ν = ν := by
    have h3 : {ν : curvePoints k E | ν ∈ D.support ∧ φ (swap 0 1) • ν = ν}.Finite := D.support.finite_toSet.subset fun _ h => h.1
    exact ⟨h3.toFinset, fun ν => h3.mem_toFinset⟩
  obtain ⟨F', hF'⟩ : ∃ F : Finset (curvePoints k E), ∀ ν, ν ∈ F ↔ ν ∈ D.support ∧ φ (swap 0 1) • ν ≠ ν := by
    have h3 : {ν : curvePoints k E | ν ∈ D.support ∧ φ (swap 0 1) • ν ≠ ν}.Finite := D.support.finite_toSet.subset fun _ h => h.1
    exact ⟨h3.toFinset, fun ν => h3.mem_toFinset⟩
  have hdis : Disjoint F F' := Finset.disjoint_left.2 fun ν h h' => ((hF' ν).1 h').2 ((hF ν).1 h).2
  have hun : D.support = F.disjUnion F' hdis := by
    ext ν
    rw [Finset.mem_disjUnion, hF, hF', ← and_or_left]
    exact (and_iff_left (eq_or_ne _ _)).symm
  have e1 := key (π := swap 2 3) (by decide) h2 F (fun ν hν => by
    rw [hF] at hν ⊢
    refine ⟨mem h2 ν hν.1, ?_⟩
    rw [← mul_smul, ← map_mul, show swap (0 : Fin 5) 1 * swap 2 3 = swap 2 3 * swap 0 1 by decide, map_mul, mul_smul, hν.2])
    fun ν hν h => hφ.not_fixed ν ⟨((hF ν).1 hν).2, h⟩
  have e2 := key (π := swap 0 1) (by decide) h1 F' (fun ν hν => by
    rw [hF'] at hν ⊢
    exact ⟨mem h1 ν hν.1, fun h => hν.2 (by rwa [sq (by decide), eq_comm] at h)⟩) fun ν hν => ((hF' ν).1 hν).2
  rw [even_iff_two_dvd]
  refine (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 ?_
  rw [Finsupp.sum, hun, Finset.sum_disjUnion, Int.cast_add, Int.cast_sum, Int.cast_sum, e1, e2, add_zero]

end BringAut

end RiemannRoch
