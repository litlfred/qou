import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import MathlibExt.CombinatorialMapEuler

/-!
# Riemann–Hurwitz for branched coverings of combinatorial surfaces

A closed oriented surface cut into cells is encoded by two permutations `σ, τ` of its finite set
of darts: the cycles of `σ`, `τ` and `σ τ` are the vertices, edges and faces (a hypermap; for an
ordinary map `τ` is a fixed-point-free involution). Its Euler characteristic is
`chi σ τ = c(σ) + c(τ) + c(σ τ) − |D|`, where `c` counts cycles; for an ordinary map this is
`V − E + F` (`chi_eq_of_involution`).

A **branched covering** is a map `p : D → D'` of darts with `p ∘ σ = σ' ∘ p` and
`p ∘ τ = τ' ∘ p`. A cell `c` upstairs covers its image `c'` with some **multiplicity** `mult`,
the number of darts of `c` over one dart of `c'`, so `|c| = mult c · |c'|` (`card_cycle`). This is
the winding number of the covering around the centre of `c`.

## Results, all sorry-free

* `card_fibre_eq`: if the base is connected, all fibres of `p` have the same size `d`, the degree.
* `sum_mult`: the multiplicities over the cells of the base add up to `d` for each cell:
  `Σ_c mult c = d · c(π')`.
* `riemann_hurwitz`: **`χ(S) = d · χ(Y) − Σ_c (mult c − 1)`**, the sum over all vertices, edges
  and faces of `S`.
* `mult_eq_one_of_involution`: edges of an ordinary map are never branched, so the sum is over
  vertices and faces only.
* `riemann_hurwitz_genus`, `riemann_hurwitz_sphere`: the forms `2g − 2 = d (2g' − 2) + R` and
  `R = 2 d − χ(S)`.

No group acts, so the covering need not be a quotient map; `MathlibExt.VoltageRH` and
`QOU.BringsSurface.CombinatorialRiemannHurwitz` treat the case of a group quotient.

## What this does not do

A non-constant holomorphic map of compact Riemann surfaces gives such data once the base is cut
into cells whose vertices include the branch points and the cells are lifted. That step
(triangulation of a compact Riemann surface, local form `z ↦ z^e`) is not proved here.

-- Ref: [forster1981] O. Forster, Lectures on Riemann Surfaces, Thm. 17.14
-/

set_option autoImplicit false

namespace BranchedCover

open Equiv Equiv.Perm CombinatorialMapEuler Finset

section OnePermutation

variable {D D' : Type*} (p : D → D') {π : Perm D} {π' : Perm D'}

theorem map_zpow (h : ∀ x, p (π x) = π' (p x)) (k : ℤ) (x : D) :
    p ((π ^ k) x) = (π' ^ k) (p x) := by
  have h' : ∀ x, p (π⁻¹ x) = π'⁻¹ (p x) := fun x => by
    rw [Perm.eq_inv_iff_eq, ← h, Perm.inv_def, Equiv.apply_symm_apply]
  induction k using Int.induction_on generalizing x with
  | zero => simp
  | succ n ih => rw [zpow_add_one, zpow_add_one, Perm.mul_apply, Perm.mul_apply, ih, h]
  | pred n ih => rw [zpow_sub_one, zpow_sub_one, Perm.mul_apply, Perm.mul_apply, ih, h']

variable [Fintype D] [DecidableEq D] [DecidableEq D']

variable (π) in
/-- The darts of the cycle of `x` that lie over the dart `p x`. -/
def sheet (x : D) : Finset D := {y | π.SameCycle x y ∧ p y = p x}

theorem card_sheet_congr (h : ∀ x, p (π x) = π' (p x)) {x z : D} (hxz : π.SameCycle x z) :
    (sheet p π x).card = (sheet p π z).card := by
  obtain ⟨k, rfl⟩ := hxz
  refine card_bij (fun y _ => (π ^ k) y) ?_ (fun a _ b _ hab => (π ^ k).injective hab) ?_
  · intro y hy
    simp only [sheet, mem_filter, mem_univ, true_and] at hy ⊢
    exact ⟨sameCycle_zpow_left.2 (sameCycle_zpow_right.2 hy.1), by
      rw [map_zpow p h, map_zpow p h, hy.2]⟩
  · intro y hy
    simp only [sheet, mem_filter, mem_univ, true_and] at hy
    refine ⟨(π ^ k)⁻¹ y, ?_, Equiv.apply_symm_apply _ _⟩
    have hy' : (π ^ k) ((π ^ k)⁻¹ y) = y := Equiv.apply_symm_apply _ _
    simp only [sheet, mem_filter, mem_univ, true_and]
    refine ⟨?_, (π' ^ k).injective ?_⟩
    · rw [← hy'] at hy
      exact sameCycle_zpow_right.1 (sameCycle_zpow_left.1 hy.1)
    · rw [← map_zpow p h, ← map_zpow p h, hy', hy.2]

/-- The **multiplicity** of the covering on a cycle `c` of `π`: how many darts of `c` lie over
one dart of the image cycle. -/
def mult (h : ∀ x, p (π x) = π' (p x)) (c : Quotient (SameCycle.setoid π)) : ℕ :=
  Quotient.lift (fun x => (sheet p π x).card) (fun _ _ hxz => card_sheet_congr p h hxz) c

theorem mult_pos (h : ∀ x, p (π x) = π' (p x)) (c : Quotient (SameCycle.setoid π)) :
    0 < mult p h c := by
  induction c using Quotient.inductionOn with
  | h x => exact card_pos.2 ⟨x, by simp [sheet, SameCycle.refl]⟩

/-- A cycle has `mult` times as many darts as its image. -/
theorem card_cycle [Fintype D'] (h : ∀ x, p (π x) = π' (p x)) (x : D) :
    #{y | π.SameCycle x y} = mult p h (Quotient.mk _ x) * #{y | π'.SameCycle (p x) y} := by
  have hmaps : ∀ y ∈ ({y | π.SameCycle x y} : Finset D),
      p y ∈ ({y | π'.SameCycle (p x) y} : Finset D') := by
    intro y hy
    simp only [mem_filter, mem_univ, true_and] at hy ⊢
    obtain ⟨k, rfl⟩ := hy
    exact ⟨k, (map_zpow p h k x).symm⟩
  rw [card_eq_sum_card_fiberwise hmaps, sum_const_nat (m := mult p h (Quotient.mk _ x)), mul_comm]
  intro e he
  simp only [mem_filter, mem_univ, true_and] at he
  obtain ⟨k, rfl⟩ := he
  have hz : π.SameCycle x ((π ^ k) x) := ⟨k, rfl⟩
  change _ = (sheet p π x).card
  rw [card_sheet_congr p h hz, sheet, filter_filter]
  congr 1
  ext y
  simp only [mem_filter, mem_univ, true_and, map_zpow p h]
  exact and_congr_left fun _ => ⟨fun hy => hz.symm.trans hy, fun hy => hz.trans hy⟩

/-- If every fibre of `p` has `d` darts, the multiplicities add up to `d` over each cell. -/
theorem sum_mult [Fintype D'] (h : ∀ x, p (π x) = π' (p x)) {d : ℕ}
    (hd : ∀ e, #{y | p y = e} = d) :
    ∑ c, mult p h c = d * numCycles π' := by
  haveI : DecidableEq (Quotient (SameCycle.setoid π')) :=
    @Quotient.decidableEq _ (SameCycle.setoid π') fun x y =>
      inferInstanceAs (Decidable (π'.SameCycle x y))
  haveI : DecidableEq (Quotient (SameCycle.setoid π)) :=
    @Quotient.decidableEq _ (SameCycle.setoid π) fun x y =>
      inferInstanceAs (Decidable (π.SameCycle x y))
  let q : Quotient (SameCycle.setoid π) → Quotient (SameCycle.setoid π') :=
    Quotient.map' p fun x y ⟨k, hk⟩ => ⟨k, by rw [← map_zpow p h, hk]⟩
  rw [← sum_fiberwise univ q, sum_const_nat (m := d), numCycles, card_univ, mul_comm]
  intro c' _
  induction c' using Quotient.inductionOn with
  | h e =>
  rw [← hd e, card_eq_sum_card_fiberwise (f := Quotient.mk (SameCycle.setoid π))
    (t := {c | q c = Quotient.mk _ e})]
  · refine sum_congr rfl fun c hc => ?_
    induction c using Quotient.inductionOn with
    | h x =>
    simp only [mem_filter, mem_univ, true_and] at hc
    obtain ⟨k, hk⟩ : π'.SameCycle (p x) e := Quotient.exact hc
    have hz : π.SameCycle x ((π ^ k) x) := ⟨k, rfl⟩
    change (sheet p π x).card = _
    rw [card_sheet_congr p h hz, sheet, filter_filter]
    congr 1
    ext y
    simp only [mem_filter, mem_univ, true_and, map_zpow p h, hk]
    rw [and_comm]
    refine and_congr_right fun _ => ⟨fun hy => Quotient.sound (hz.trans hy).symm, fun hy => ?_⟩
    exact hz.symm.trans (Quotient.exact hy : π.SameCycle y x).symm
  · intro y hy
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hy ⊢
    exact congrArg (Quotient.mk _) hy

/-- Fixed-point-free involutions are covered without branching. -/
theorem mult_eq_one_of_involution (h : ∀ x, p (π x) = π' (p x)) (hinv : ∀ x, π (π x) = x)
    (hfix : ∀ e, π' e ≠ e) (c : Quotient (SameCycle.setoid π)) : mult p h c = 1 := by
  induction c using Quotient.inductionOn with
  | h x =>
  refine card_eq_one.2 ⟨x, ?_⟩
  ext y
  simp only [sheet, mem_filter, mem_univ, true_and, mem_singleton]
  refine ⟨fun ⟨⟨k, hk⟩, hy⟩ => ?_, fun hy => hy ▸ ⟨SameCycle.refl _ _, rfl⟩⟩
  have h2 : π ^ (2 : ℤ) = 1 := by
    ext z; simp [zpow_ofNat, sq, hinv]
  rcases Int.even_or_odd' k with ⟨m, rfl | rfl⟩
  · rw [zpow_mul, h2, one_zpow] at hk; exact hk.symm
  · rw [zpow_add_one, zpow_mul, h2, one_zpow, one_mul] at hk
    rw [← hk, h] at hy
    exact absurd hy (hfix _)

end OnePermutation

variable {D D' : Type*} [Fintype D] [DecidableEq D] [Fintype D'] [DecidableEq D']

/-- The Euler characteristic `V + E + F − |D|` of the hypermap `(σ, τ)`. -/
def chi (σ τ : Perm D) : ℤ :=
  numCycles σ + numCycles τ + numCycles (σ * τ) - Fintype.card D

/-- For an ordinary map, `chi` is `V − E + F`. -/
theorem chi_eq_of_involution (σ α : Perm D) (hinv : α * α = 1) (hfix : ∀ x, α x ≠ x) :
    chi σ α = numCycles σ - numCycles α + numCycles (σ * α) := by
  have h : (Fintype.card D : ℤ) = 2 * numCycles α := by
    exact_mod_cast two_mul_numCycles_of_involution α hinv hfix
  rw [chi, h]; ring

/-- A branched covering of the hypermap `(σ', τ')` by `(σ, τ)`. -/
structure Cover {D D' : Type*} (σ τ : Perm D) (σ' τ' : Perm D') where
  /-- The map of darts. -/
  p : D → D'
  map_vertex : ∀ x, p (σ x) = σ' (p x)
  map_edge : ∀ x, p (τ x) = τ' (p x)

namespace Cover

variable {σ τ : Perm D} {σ' τ' : Perm D'} (c : Cover σ τ σ' τ')

omit [Fintype D] [DecidableEq D] [Fintype D'] [DecidableEq D'] in
theorem map_face (x : D) : c.p ((σ * τ) x) = (σ' * τ') (c.p x) := by
  rw [Perm.mul_apply, Perm.mul_apply, c.map_vertex, c.map_edge]

omit [DecidableEq D] [Fintype D'] in
/-- Over a connected base all fibres have the same size. -/
theorem card_fibre_eq
    (hconn : ∀ e e' : D', ∃ g ∈ Subgroup.closure ({σ', τ'} : Set (Perm D')), g e = e') (e e' : D') :
    #{y | c.p y = e} = #{y | c.p y = e'} := by
  have step : ∀ (π : Perm D) (π' : Perm D'), (∀ x, c.p (π x) = π' (c.p x)) → ∀ e,
      #{y | c.p y = π' e} = #{y | c.p y = e} := fun π π' h e => by
    refine (card_bij (fun y _ => π y) ?_ (fun a _ b _ hab => π.injective hab) ?_).symm
    · intro y hy
      simp only [mem_filter, mem_univ, true_and] at hy ⊢
      rw [h, hy]
    · intro y hy
      simp only [mem_filter, mem_univ, true_and] at hy
      refine ⟨π⁻¹ y, ?_, Equiv.apply_symm_apply _ _⟩
      simp only [mem_filter, mem_univ, true_and]
      exact π'.injective (by rw [← h, Perm.inv_def, Equiv.apply_symm_apply, hy])
  obtain ⟨g, hg, rfl⟩ := hconn e e'
  suffices H : ∀ e, #{y | c.p y = g e} = #{y | c.p y = e} from (H e).symm
  induction hg using Subgroup.closure_induction with
  | mem g hg =>
    rcases hg with rfl | rfl
    · exact step σ _ c.map_vertex
    · exact step τ _ c.map_edge
  | one => exact fun _ => rfl
  | mul a b _ _ ha hb => exact fun e => (ha (b e)).trans (hb e)
  | inv a _ ha => exact fun e => by rw [← ha, Perm.inv_def, Equiv.apply_symm_apply]

/-- The total branching `Σ (mult − 1)` over the vertices, edges and faces of the cover. -/
def ramification : ℤ :=
  ∑ v, ((mult c.p c.map_vertex v : ℤ) - 1) + ∑ e, ((mult c.p c.map_edge e : ℤ) - 1) +
    ∑ f, ((mult c.p c.map_face f : ℤ) - 1)

/-- **Riemann–Hurwitz** for a branched covering of degree `d`:
`χ(S) = d · χ(Y) − Σ (mult − 1)`. -/
theorem riemann_hurwitz {d : ℕ} (hd : ∀ e, #{y | c.p y = e} = d) :
    chi σ τ = d * chi σ' τ' - c.ramification := by
  have key : ∀ (π : Perm D) (π' : Perm D') (h : ∀ x, c.p (π x) = π' (c.p x)),
      ∑ z, ((mult c.p h z : ℤ) - 1) = d * numCycles π' - numCycles π := fun π π' h => by
    rw [sum_sub_distrib, ← Nat.cast_sum, sum_mult c.p h hd]
    simp [numCycles]
  have hD : (Fintype.card D : ℤ) = d * Fintype.card D' := by
    rw [← card_univ, card_eq_sum_card_fiberwise (f := c.p) (t := univ) (fun _ _ => mem_univ _)]
    simp [hd, mul_comm]
  rw [ramification, key _ _ c.map_vertex, key _ _ c.map_edge, key _ _ c.map_face, chi, chi, hD]
  ring

/-- Riemann–Hurwitz over a connected base: the degree is the size of any fibre. -/
theorem riemann_hurwitz_of_connected
    (hconn : ∀ e e' : D', ∃ g ∈ Subgroup.closure ({σ', τ'} : Set (Perm D')), g e = e') (e : D') :
    chi σ τ = #{y | c.p y = e} * chi σ' τ' - c.ramification :=
  c.riemann_hurwitz fun e' => c.card_fibre_eq hconn e' e

/-- For ordinary maps only vertices and faces branch. -/
theorem ramification_eq_of_involution (hinv : ∀ x, τ (τ x) = x) (hfix : ∀ e, τ' e ≠ e) :
    c.ramification = ∑ v, ((mult c.p c.map_vertex v : ℤ) - 1) +
      ∑ f, ((mult c.p c.map_face f : ℤ) - 1) := by
  simp [ramification, mult_eq_one_of_involution c.p c.map_edge hinv hfix]

/-- The genus form `2g − 2 = d (2g' − 2) + R`. -/
theorem riemann_hurwitz_genus {d : ℕ} (hd : ∀ e, #{y | c.p y = e} = d) {g g' : ℤ}
    (hg : chi σ τ = 2 - 2 * g) (hg' : chi σ' τ' = 2 - 2 * g') :
    2 * g - 2 = d * (2 * g' - 2) + c.ramification := by
  have h := c.riemann_hurwitz hd
  rw [hg, hg'] at h
  linear_combination -h

/-- Over a sphere the branching is `2 d − χ(S)`. -/
theorem riemann_hurwitz_sphere {d : ℕ} (hd : ∀ e, #{y | c.p y = e} = d) (h : chi σ' τ' = 2) :
    c.ramification = 2 * d - chi σ τ := by
  rw [c.riemann_hurwitz hd, h]; ring

end Cover

/-! ### Non-vacuity: `z ↦ z²` on the sphere -/

/-- The sphere with two vertices `0, ∞` joined by one edge, covered twice by the sphere with two
vertices joined by two edges. Both vertices have multiplicity `2`, so the branching is `2`. -/
def squareCover :
    Cover (D := Fin 2 × ZMod 2) (D' := Fin 2)
      ⟨fun x => (x.1, x.2 + 1), fun x => (x.1, x.2 + 1), by decide, by decide⟩
      ⟨fun x => (x.1 + 1, x.2), fun x => (x.1 + 1, x.2), by decide, by decide⟩
      1 (Equiv.addRight 1) where
  p := Prod.fst
  map_vertex := by decide
  map_edge := by decide

example : squareCover.ramification = 2 := by decide +kernel

end BranchedCover
