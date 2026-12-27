import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The nucleon bond moves a proton from site to site

Ring-first: `R` is a commutative ring. One nucleon sits on each site; a state is a function `Ψ` of the
charge pattern `c : V → Bool` (`true` for a proton). The bond `e` of a touching pair acts on
`V ⊗ V` with basis proton/neutron: it is zero on two equal nucleons, and on a proton-neutron pair it
is `(pn) ↦ a (pn) - (np)`, `(np) ↦ b (np) - (pn)` with `a b = 1`. For `a = q`, `b = q⁻¹`, or the other
way round, this is the cup-cap element `e = q - σ`.

* `bond_bond`: `e² = (a + b) e`.
* `bond_oneProton`: among neutrons, the bond moves a single proton to the other site of the pair.
* `sum_bond_oneProton`: for `a = b = 1` the sum of the bonds over the contacts is the graph Laplacian
  of the contacts on the position of the proton. No contact, no term: the surface is free.
* `triangle_det`: for general `a`, `b` the sum over the three contacts of a triangle has determinant
  `a + b - 2`. So for `a + b ≠ 2` over a domain no wave of the proton is free of energy there.
* `casimir_eq_bonds`: the isospin operator `4 T (T + 1)` is `3 |V|` plus the sum over all ordered pairs
  of different nucleons of `1 - 2 e`, at `a = b = 1`. Every pair has the same weight, near or far.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondMovesProton

open Finset

variable {R V : Type*} [CommRing R] [DecidableEq V]

/-- The bond `e` on the pair `(x, y)`. -/
def bond (a b : R) (x y : V) (Ψ : (V → Bool) → R) (c : V → Bool) : R :=
  if c x = c y then 0 else (if c x then a else b) * Ψ c - Ψ (c ∘ Equiv.swap x y)

/-- **The cup-cap relation** `e² = (a + b) e`, when `a b = 1`. -/
theorem bond_bond (a b : R) (hab : a * b = 1) (x y : V) (Ψ : (V → Bool) → R) (c : V → Bool) :
    bond a b x y (bond a b x y Ψ) c = (a + b) * bond a b x y Ψ c := by
  have hs : (c ∘ Equiv.swap x y) ∘ Equiv.swap x y = c := by funext z; simp
  by_cases h : c x = c y
  · simp [bond, h]
  · have h' : ¬ c y = c x := fun e => h e.symm
    cases hx : c x <;> cases hy : c y <;> simp_all [bond]
    · linear_combination (-Ψ c) * hab
    · linear_combination (-Ψ c) * hab

/-- The pattern with a single proton, at `z`. -/
def proton (z : V) : V → Bool := fun v => decide (v = z)

theorem proton_swap (x y z : V) : proton z ∘ Equiv.swap x y = proton (Equiv.swap x y z) := by
  funext v
  simp only [proton, Function.comp_apply, decide_eq_decide]
  rw [Equiv.swap_apply_eq_iff]

/-- **The bond moves a single proton to the other site of the pair.** -/
theorem bond_oneProton (a b : R) {x y : V} (hxy : x ≠ y) (Ψ : (V → Bool) → R) (z : V) :
    bond a b x y Ψ (proton z) =
      if z = x then a * Ψ (proton x) - Ψ (proton y)
      else if z = y then b * Ψ (proton y) - Ψ (proton x) else 0 := by
  by_cases hx : z = x
  · subst hx
    simp [bond, proton_swap, show proton z z = true by simp [proton],
      show proton z y = false by simp [proton, hxy.symm]]
  · by_cases hy : z = y
    · subst hy
      simp [bond, proton_swap, hx, show proton z z = true by simp [proton],
        show proton z x = false by simp [proton, hxy]]
    · simp [bond, hx, hy, show proton z x = false by simp [proton, Ne.symm hx],
        show proton z y = false by simp [proton, Ne.symm hy]]

/-- **The bonds add up to the Laplacian of the contacts.** `S` lists each contact once. For
`a = b = 1` the sum of the bonds acts on the wave `ψ z = Ψ (proton z)` of a single proton as
`Σ (ψ z - ψ (other end))` over the contacts at `z`. -/
theorem sum_bond_oneProton (S : Finset (V × V)) (hS : ∀ p ∈ S, p.1 ≠ p.2) (Ψ : (V → Bool) → R)
    (z : V) :
    ∑ p ∈ S, bond 1 1 p.1 p.2 Ψ (proton z) =
      ∑ p ∈ S, ((if z = p.1 then Ψ (proton z) - Ψ (proton p.2) else 0) +
        if z = p.2 then Ψ (proton z) - Ψ (proton p.1) else 0) := by
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [bond_oneProton 1 1 (hS p hp)]
  by_cases h1 : z = p.1
  · have h2 : z ≠ p.2 := fun e => hS p hp (h1.symm.trans e)
    rw [if_pos h1, if_pos h1, if_neg h2, h1]; ring
  · by_cases h2 : z = p.2
    · rw [if_neg h1, if_neg h1, if_pos h2, if_pos h2, h2]; ring
    · simp [h1, h2]

/-- The same with a weight on each pair, for example one that falls with the distance: the sum of the
weighted bonds is the weighted Laplacian on the position of the proton. -/
theorem sum_weighted_bond_oneProton (S : Finset (V × V)) (w : V × V → R)
    (hS : ∀ p ∈ S, p.1 ≠ p.2) (Ψ : (V → Bool) → R) (z : V) :
    ∑ p ∈ S, w p * bond 1 1 p.1 p.2 Ψ (proton z) =
      ∑ p ∈ S, w p * ((if z = p.1 then Ψ (proton z) - Ψ (proton p.2) else 0) +
        if z = p.2 then Ψ (proton z) - Ψ (proton p.1) else 0) := by
  refine Finset.sum_congr rfl fun p hp => ?_
  have := sum_bond_oneProton {p} (by simpa using hS p hp) Ψ z
  simp only [Finset.sum_singleton] at this
  rw [this]

/-- The determinant of a `3 × 3` array. -/
def det3 (m : Fin 3 → Fin 3 → R) : R :=
  m 0 0 * (m 1 1 * m 2 2 - m 1 2 * m 2 1) - m 0 1 * (m 1 0 * m 2 2 - m 1 2 * m 2 0)
    + m 0 2 * (m 1 0 * m 2 1 - m 1 1 * m 2 0)

/-- The sum of the bonds over the contacts `01`, `12`, `02` of a triangle, on the position of a single
proton: the entry from site `j` to site `i`. -/
def triangle (a b : R) (i j : Fin 3) : R :=
  let Ψ : (Fin 3 → Bool) → R := fun c => if c = proton j then 1 else 0
  bond a b 0 1 Ψ (proton i) + bond a b 1 2 Ψ (proton i) + bond a b 0 2 Ψ (proton i)

/-- **On a triangle the bond costs the proton `a + b - 2`.** -/
theorem triangle_det (a b : R) (hab : a * b = 1) : det3 (triangle a b) = a + b - 2 := by
  have p : ∀ i j : Fin 3, (proton i = proton j) ↔ i = j := by decide
  simp only [det3, triangle, bond_oneProton a b (show (0 : Fin 3) ≠ 1 by decide),
    bond_oneProton a b (show (1 : Fin 3) ≠ 2 by decide),
    bond_oneProton a b (show (0 : Fin 3) ≠ 2 by decide), p]
  simp
  linear_combination (4 * (a + b)) * hab

section Isospin

variable [Fintype V]

/-- The pattern with the charge at `x` changed. -/
def flip (c : V → Bool) (x : V) : V → Bool := Function.update c x (!c x)

/-- `1` for a proton, `-1` for a neutron. -/
def sgn (b : Bool) : R := if b then 1 else -1

/-- One nucleon changes from the charge `!b` to `b`. -/
def step (b : Bool) (Ψ : (V → Bool) → R) (c : V → Bool) : R :=
  ∑ x, if c x = b then Ψ (flip c x) else 0

def charge (Ψ : (V → Bool) → R) (c : V → Bool) : R := (∑ x, sgn (c x)) * Ψ c

/-- `4 T (T + 1)` on `|V|` nucleons. -/
def casimir (Ψ : (V → Bool) → R) (c : V → Bool) : R :=
  2 * (step true (step false Ψ) c + step false (step true Ψ) c) + charge (charge Ψ) c

omit [Fintype V] in
theorem flip_flip (c : V → Bool) (x : V) : flip (flip c x) x = c := by
  simp [flip]

omit [Fintype V] in
theorem flip_two {c : V → Bool} {x y : V} (hxy : x ≠ y) (h : c x ≠ c y) :
    flip (flip c x) y = c ∘ Equiv.swap x y := by
  funext z
  by_cases hy : z = y
  · subst hy
    simp only [flip, Function.update_self, Function.comp_apply, Equiv.swap_apply_right,
      Function.update_of_ne hxy.symm]
    revert h; cases c x <;> cases c z <;> simp
  · by_cases hx : z = x
    · subst hx
      simp only [flip, Function.update_of_ne hxy, Function.update_self, Function.comp_apply,
        Equiv.swap_apply_left]
      revert h; cases c z <;> cases c y <;> simp
    · simp [flip, Function.update_of_ne hy, Function.update_of_ne hx,
        Equiv.swap_apply_of_ne_of_ne hx hy]

omit [Fintype V] in
/-- One pair of the isospin operator. -/
theorem pair_eq (Ψ : (V → Bool) → R) (c : V → Bool) (x y : V) :
    2 * ((if c x = true then if flip c x y = false then Ψ (flip (flip c x) y) else 0 else 0) +
        if c x = false then if flip c x y = true then Ψ (flip (flip c x) y) else 0 else 0) +
      sgn (c x) * sgn (c y) * Ψ c =
      if x = y then 3 * Ψ c else Ψ c - 2 * bond 1 1 x y Ψ c := by
  by_cases hxy : x = y
  · subst hxy
    rw [if_pos rfl, flip_flip]
    cases h : c x <;> simp [flip, sgn, h] <;> ring
  · have hf : flip c x y = c y := by simp [flip, Function.update_of_ne (Ne.symm hxy)]
    rw [if_neg hxy, hf]
    by_cases h : c x = c y
    · rw [bond, if_pos h]
      cases hx : c x <;> cases hy : c y <;> simp_all [sgn]
    · rw [flip_two hxy h, bond, if_neg h]
      cases hx : c x <;> cases hy : c y <;> simp_all [sgn] <;> ring

/-- **The isospin operator is the sum of the bonds over all pairs.** -/
theorem casimir_eq_bonds (Ψ : (V → Bool) → R) (c : V → Bool) :
    casimir Ψ c = 3 * (Fintype.card V : R) * Ψ c +
      ∑ x, ∑ y ∈ univ.erase x, (Ψ c - 2 * bond 1 1 x y Ψ c) := by
  have h : casimir Ψ c = ∑ x, ∑ y, if x = y then 3 * Ψ c else Ψ c - 2 * bond 1 1 x y Ψ c := by
    simp only [← pair_eq]
    simp only [casimir, step, charge, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul,
      Finset.sum_ite_irrel, Finset.sum_const_zero]
    ring
  have h2 (x : V) : (∑ y, if x = y then 3 * Ψ c else Ψ c - 2 * bond 1 1 x y Ψ c) =
      3 * Ψ c + ∑ y ∈ univ.erase x, (Ψ c - 2 * bond 1 1 x y Ψ c) := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ x), if_pos rfl]
    congr 1
    exact Finset.sum_congr rfl fun y hy => if_neg (Finset.ne_of_mem_erase hy).symm
  rw [h, Finset.sum_congr rfl fun x _ => h2 x, Finset.sum_add_distrib, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul]
  ring

end Isospin

end QOU.Nuclear.BondMovesProton
