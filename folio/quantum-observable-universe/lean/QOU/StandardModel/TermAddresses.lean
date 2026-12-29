import QOU.Core.CellExpansion
import QOU.StandardModel.StrandGrid
import MathlibExt.PairTerms
import Mathlib.Data.Finset.Sym

/-!
# The complete list of terms, by sector and cluster

A term has an address: a sector and a cluster of bodies. This file proves, for observables that are a sum
over sectors and add over bodies that are apart, that the terms sit at exactly the addresses
(sector, connected cluster) and are determined by the parts of the observable, one for each sector. That
the observable is such a sum is a hypothesis; it does not follow from the independence of the strands.
Then it settles what the grid of one generation says about three kinds of term.

* `pairSum_cellTerm`, `pairSum_no_higher`: an energy summed over ordered pairs has cell terms on
  clusters of one and two bodies only. Charge squared is the example.
* `sector_terms`: the expansion over addresses exists and is unique.
* `doublet_currents`: the matter positions a weak step can act on are two, the quark doublet and the lepton doublet.
* `one_loop_from_grid`: the sums over constituents in the three one-loop coefficients.
* `pair_table`: which constituents carry a label in which sector.
* `terms_of_a_pair`, `terms_of_many_bodies`, `terms_from_the_grid`: the three lists, each as one theorem.
-/

set_option autoImplicit false

open Finset

namespace QOU.StandardModel.TermAddresses

open QOU.Core.CellExpansion QOU.StandardModel.StrandGrid

section Pairs

variable {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M]

/-- An energy that is summed over ordered pairs of bodies, a body with itself included. -/
def pairSum (g : ι → ι → M) (X : Finset ι) : M := ∑ p ∈ X ×ˢ X, g p.1 p.2

/-- The cell term of a pair sum on `S`: the pairs whose two members make up `S`. -/
theorem pairSum_cellTerm (g : ι → ι → M) (S : Finset ι) :
    cellTerm (pairSum g) S = ∑ p ∈ (S ×ˢ S).filter (fun p => {p.1, p.2} = S), g p.1 p.2 := by
  refine cellTerm_unique (pairSum g)
    (fun S => ∑ p ∈ (S ×ˢ S).filter (fun p => {p.1, p.2} = S), g p.1 p.2) (fun X => ?_) S
  unfold pairSum
  rw [← sum_fiberwise_of_maps_to (s := X ×ˢ X) (t := X.powerset)
    (g := fun p : ι × ι => ({p.1, p.2} : Finset ι))]
  · refine sum_congr rfl fun T hT => sum_congr ?_ fun _ _ => rfl
    ext p
    simp only [mem_filter, mem_product]
    constructor
    · rintro ⟨⟨h1, h2⟩, h⟩
      exact ⟨⟨mem_powerset.1 hT h1, mem_powerset.1 hT h2⟩, h⟩
    · rintro ⟨-, h⟩
      subst h
      simp
  · intro p hp
    rw [mem_product] at hp
    rw [mem_powerset]
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl
    exacts [hp.1, hp.2]

/-- **No term on three or more bodies.** -/
theorem pairSum_no_higher (g : ι → ι → M) {S : Finset ι} (hS : 2 < #S) :
    cellTerm (pairSum g) S = 0 := by
  rw [pairSum_cellTerm, filter_eq_empty_iff.2, sum_empty]
  intro p _ h
  have := card_le_two (a := p.1) (b := p.2)
  rw [h] at this
  omega

/-- The term of two different bodies is the two orders added. -/
theorem pairSum_two (g : ι → ι → M) {i j : ι} (hij : i ≠ j) :
    cellTerm (pairSum g) {i, j} = g i j + g j i := by
  rw [pairSum_cellTerm]
  have : (({i, j} : Finset ι) ×ˢ {i, j}).filter (fun p => ({p.1, p.2} : Finset ι) = {i, j})
      = {(i, j), (j, i)} := by
    ext ⟨a, b⟩
    simp only [mem_filter, mem_product, mem_insert, mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨⟨rfl | rfl, rfl | rfl⟩, h⟩
      · exact absurd (by simpa using h.symm.subset (mem_insert_of_mem (mem_singleton_self j)))
          (Ne.symm hij)
      · exact Or.inl ⟨rfl, rfl⟩
      · exact Or.inr ⟨rfl, rfl⟩
      · exact absurd (by simpa using h.symm.subset (mem_insert_self i _)) hij
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · simp
      · simp [pair_comm]
  rw [this, sum_pair (by simp [hij])]

/-- **Charge squared.** The square of a total charge has the terms `y i ^ 2` and `2 y i y j`, and no
term on three or more bodies. -/
theorem charge_square {R : Type*} [CommRing R] (y : ι → R) :
    (∀ X : Finset ι, (∑ i ∈ X, y i) ^ 2 = pairSum (fun i j => y i * y j) X) ∧
    (∀ i j : ι, i ≠ j → cellTerm (fun X => (∑ k ∈ X, y k) ^ 2) {i, j} = 2 * (y i * y j)) ∧
    ∀ S : Finset ι, 2 < #S → cellTerm (fun X => (∑ k ∈ X, y k) ^ 2) S = 0 := by
  have e : (fun X : Finset ι => (∑ k ∈ X, y k) ^ 2) = pairSum (fun i j => y i * y j) := by
    funext X
    rw [sq, sum_mul_sum, pairSum, sum_product]
  refine ⟨fun X => congrFun e X, fun i j h => ?_, fun S hS => ?_⟩
  · rw [e, pairSum_two _ h]; ring
  · rw [e]; exact pairSum_no_higher _ hS

end Pairs

section Addresses

variable {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M] {σ : Type*} [Fintype σ]
variable (apart : σ → Finset ι → Finset ι → Prop)

/-- **The terms sit at (sector, connected cluster), and nowhere else.** Let an observable be a sum over
sectors `s` of parts `O s`, each adding over bodies that are apart for that sector. Then it is the sum of the cell terms
of its parts over connected clusters, and any other family of terms, one for each sector and cluster,
that reproduces every part on every set of bodies is the same family. -/
theorem sector_terms (hH : ∀ s, Hereditary (apart s))
    [∀ s, DecidablePred (Connected (apart s))]
    (O : σ → Finset ι → M) (hO : ∀ s, Separable (apart s) (O s)) :
    (∀ X, ∑ s, O s X = ∑ s, ∑ S ∈ X.powerset.filter (Connected (apart s)), cellTerm (O s) S) ∧
    (∀ s S, ¬ Connected (apart s) S → cellTerm (O s) S = 0) ∧
    (∀ ψ : σ → Finset ι → M, (∀ s X, ∑ S ∈ X.powerset, ψ s S = O s X) →
      ∀ s S, ψ s S = cellTerm (O s) S) :=
  ⟨fun X => sum_congr rfl fun s _ => (sum_connected_cellTerm (hH s) (hO s) X).symm,
    fun s _ hS => cellTerm_eq_zero_of_not_connected (hH s) (hO s) hS,
    fun ψ h s S => (cellTerm_unique (O s) (ψ s) (h s) S).symm⟩

end Addresses

section Grid

/-- **Two weak currents.** The weak strand changes the state of a matter position only where `j = 1`, and
these are the quark doublet `(1, 1)` and the lepton doublet `(3, 1)`. So a product of two such currents
is quark-quark, quark-lepton or lepton-lepton, and beta decay is of the mixed kind. -/
theorem doublet_currents :
    (univ.filter fun p : Position => Matter p ∧ p.2 = 1) = {(1, 1), (3, 1)} ∧
    (univ.filter fun m : Sym2 (Fin 4) => ∀ i ∈ m, Matter (i, 1)) = {s(1, 1), s(1, 3), s(3, 3)} := by
  constructor <;> decide

/-- Six times the hypercharge, squared and summed over the matter of one generation. -/
def sumY : ℤ := ∑ p : Position, if Matter p then (size p : ℤ) * y6 p ^ 2 else 0

/-- The number of weak doublets in the matter of one generation. -/
def doublets : ℤ := ∑ p : Position, if Matter p ∧ p.2 = 1 then (Nat.choose 3 p.1.val : ℤ) else 0

/-- The number of colour triplets and antitriplets in the matter of one generation. -/
def triplets : ℤ :=
  ∑ p : Position, if Matter p ∧ (p.1 = 1 ∨ p.1 = 2) then (Nat.choose 2 p.2.val : ℤ) else 0

/-- **The sums over constituents at one loop.** Over the six matter positions the squared hypercharges
add to `120 / 36`, and there are four doublets and four triplets. With the standard weights of a carrier,
a chiral fermion and a scalar, `n` generations and `h` Higgs doublets, thirty times the three one-loop
coefficients are `40 n + 3 h`, `40 n + 5 h - 220` and `40 n - 330`. At `n = 3`, `h = 1` they are `123`,
`-95` and `-210`. -/
theorem one_loop_from_grid :
    sumY = 120 ∧ doublets = 4 ∧ triplets = 4 ∧
    (∀ n h : ℤ, n * (sumY / 3) + 3 * h = 40 * n + 3 * h ∧
      n * (10 * doublets) + 5 * h - 220 = 40 * n + 5 * h - 220 ∧
        n * (10 * triplets) - 330 = 40 * n - 330) ∧
    3 * (sumY / 3) + 3 * 1 = 123 ∧ 3 * (10 * doublets) + 5 * 1 - 220 = -95 ∧
      3 * (10 * triplets) - 330 = -210 := by
  have a : sumY = 120 := by decide
  have b : doublets = 4 := by decide
  have c : triplets = 4 := by decide
  rw [a, b, c]
  refine ⟨rfl, rfl, rfl, fun n h => ⟨?_, ?_, ?_⟩, by norm_num, by norm_num, by norm_num⟩
  · rw [show (120 : ℤ) / 3 = 40 by norm_num]; ring
  · ring
  · ring

/-- **Which constituents have a label in which sector.** Among the six matter positions one has
hypercharge zero, two are weak doublets and three carry colour. The position `(0, 0)` has no label in
any sector, so no pair with it has a term. -/
theorem pair_table :
    (∀ p : Position, Matter p → (y6 p = 0 ↔ p = (0, 0))) ∧
    (∀ p : Position, Matter p → (p.2 = 1 ↔ p = (1, 1) ∨ p = (3, 1))) ∧
    (∀ p : Position, Matter p → ((p.1 = 1 ∨ p.1 = 2) ↔ p = (1, 1) ∨ p = (2, 0) ∨ p = (2, 2))) := by
  refine ⟨by decide, by decide, by decide⟩

end Grid

section Lists

open CategoryTheory MonoidalCategory MathlibExt.MugerCentre MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C]
  [MonoidalPreadditive C] {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **The terms of a pair.** For three strands whose sectors are independent: a pair of bodies has one
factor for each sector and no mixed one; the third sector gives nothing when one body is neutral in it;
and `m` and `n` copies of a strand that meets itself by the scalar `z` meet by `z ^ (m * n)`. -/
theorem terms_of_a_pair {L L' V V' W W' : C} (hLV : Independent L L' V V')
    (hLW : Independent L L' W W') (hVW : Independent V V' W W') :
    (∀ {a a' b b' e e' : C}, InSector L L' a → InSector L L' a' → InSector V V' b →
      InSector V V' b' → InSector W W' e → InSector W W' e' →
        doubleBraiding (a ⊗ (b ⊗ e)) (a' ⊗ (b' ⊗ e')) ≫ (sortSectors a b e a' b' e').hom
            = (sortSectors a b e a' b' e').hom ≫
              (doubleBraiding a a' ⊗ₘ (doubleBraiding b b' ⊗ₘ doubleBraiding e e')) ∧
          (InSector (𝟙_ C) (𝟙_ C) e' → doubleBraiding e e' = 𝟙 _)) ∧
    ∀ z : R, doubleBraiding L L = z • 𝟙 _ → ∀ m n : ℕ,
      doubleBraiding (copies L m) (copies L n) = (z ^ (m * n)) • 𝟙 _ :=
  ⟨fun ha ha' hb hb' he he' => ⟨pair_terms hLV hLW hVW ha ha' hb hb' he he',
    fun n => transparent_of_vacuum n _⟩, fun _ h m n => line_pair_scalar h m n⟩

/-- **The terms of many bodies.** The terms of an observable that is a sum over sectors and adds over
bodies that are apart sit at the addresses (sector, connected cluster), once each; and the square of a
total charge has terms on one and two bodies only. -/
theorem terms_of_many_bodies {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M] {σ : Type*}
    [Fintype σ] {apart : σ → Finset ι → Finset ι → Prop} (hH : ∀ s, Hereditary (apart s))
    [∀ s, DecidablePred (Connected (apart s))] (O : σ → Finset ι → M)
    (hO : ∀ s, Separable (apart s) (O s))
    (y : ι → R) :
    ((∀ X, ∑ s, O s X = ∑ s, ∑ S ∈ X.powerset.filter (Connected (apart s)), cellTerm (O s) S) ∧
      (∀ s S, ¬ Connected (apart s) S → cellTerm (O s) S = 0) ∧
      (∀ ψ : σ → Finset ι → M, (∀ s X, ∑ S ∈ X.powerset, ψ s S = O s X) →
        ∀ s S, ψ s S = cellTerm (O s) S)) ∧
    (∀ i j : ι, i ≠ j → cellTerm (fun X => (∑ k ∈ X, y k) ^ 2) {i, j} = 2 * (y i * y j)) ∧
    ∀ S : Finset ι, 2 < #S → cellTerm (fun X => (∑ k ∈ X, y k) ^ 2) S = 0 :=
  ⟨sector_terms apart hH O hO, (charge_square y).2.1, (charge_square y).2.2⟩

/-- **What the grid of one generation fixes.** The labels, the two weak currents with their three
products, and the sums over constituents at one loop. -/
theorem terms_from_the_grid :
    ((∀ p : Position, Matter p → (y6 p = 0 ↔ p = (0, 0))) ∧
      (∀ p : Position, Matter p → (p.2 = 1 ↔ p = (1, 1) ∨ p = (3, 1))) ∧
      (∀ p : Position, Matter p →
        ((p.1 = 1 ∨ p.1 = 2) ↔ p = (1, 1) ∨ p = (2, 0) ∨ p = (2, 2)))) ∧
    (univ.filter fun m : Sym2 (Fin 4) => ∀ i ∈ m, Matter (i, 1)) = {s(1, 1), s(1, 3), s(3, 3)} ∧
    (sumY = 120 ∧ doublets = 4 ∧ triplets = 4) ∧
    3 * (sumY / 3) + 3 * 1 = 123 ∧ 3 * (10 * doublets) + 5 * 1 - 220 = -95 ∧
      3 * (10 * triplets) - 330 = -210 :=
  have h := one_loop_from_grid
  ⟨pair_table, doublet_currents.2, ⟨h.1, h.2.1, h.2.2.1⟩, h.2.2.2.2⟩

end Lists

end QOU.StandardModel.TermAddresses
