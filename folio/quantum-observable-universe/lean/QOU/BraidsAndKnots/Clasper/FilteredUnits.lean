import QOU.BraidsAndKnots.Clasper.CommutatorTree
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.NoncommRing

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.Clasper.FilteredUnits`

Stage 3 of the formalisation of Habiro's theorem (bean `qou-q64u`), in abstract form:
**`C_k`-equivalent elements agree modulo filtration degree `k`.**

Setting: a ring `A` with a multiplicative filtration `F 0 ⊇ F 1 ⊇ …` by additive subgroups that
absorb multiplication on both sides (`RingFiltration`), and a homomorphism `ρ : G →* Aˣ` such
that `ρ g - 1 ∈ F 1` for every `g`. The two cases in view:

* `A = ℤ[G]` with `F n` the `n`-th power of the augmentation ideal: a functional that vanishes
  on `F k` is an invariant of degree `< k` (Goussarov–Vassiliev filtration of the group ring);
* `A` a Hecke-type algebra with `F n = h^n A`.

## Results

* `RingFiltration.unitsSubgroup`: `{g | ρ g - 1 ∈ F m}` is a normal subgroup.
* `commutator_sub_one_mem`: if `ρ a - 1 ∈ F m` and `ρ b - 1 ∈ F n` then `ρ ⁅a, b⁆ - 1 ∈ F (m+n)`.
* `lcs_sub_one_mem`: `g ∈ Γ_n` implies `ρ g - 1 ∈ F (n+1)`.
* `CkRel.sub_mem`: if `a` and `b` are `C_k`-equivalent (`k ≥ 1`) then `ρ a - ρ b ∈ F k`.
* `CkRel.functional_eq`: an additive map vanishing on `F k` takes the same value on `ρ a` and
  `ρ b`. This is the group-level form of "`C_k`-equivalent links are not distinguished by
  invariants of degree `< k`" (Habiro–Meilhan 2007, §1: "if `L, L'` are `C_n`-equivalent, then
  `L - L' ∈ J_n`").

-- Ref: [habiro2000claspers] Claspers and finite type invariants of links
-- Ref: [habiromeilhan2007] Finite type invariants and Milnor invariants for Brunnian links, §1
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.Clasper

open scoped commutatorElement

/-- A decreasing multiplicative filtration of a ring by additive subgroups that absorb
multiplication on both sides. -/
structure RingFiltration (A : Type*) [Ring A] where
  /-- The `n`-th term. -/
  F : ℕ → AddSubgroup A
  /-- Decreasing. -/
  anti : ∀ n, F (n + 1) ≤ F n
  /-- Multiplicative. -/
  mul_mem : ∀ {m n : ℕ} {a b : A}, a ∈ F m → b ∈ F n → a * b ∈ F (m + n)
  /-- Absorbs multiplication on the left. -/
  left_mem : ∀ {n : ℕ} (a : A) {b : A}, b ∈ F n → a * b ∈ F n
  /-- Absorbs multiplication on the right. -/
  right_mem : ∀ {n : ℕ} {a : A} (b : A), a ∈ F n → a * b ∈ F n

namespace RingFiltration

variable {A : Type*} [Ring A] (Φ : RingFiltration A) {G : Type*} [Group G]

theorem antitone : Antitone Φ.F := antitone_nat_of_succ_le Φ.anti

/-- The elements `g` with `ρ g - 1 ∈ F m`. -/
def unitsSubgroup (ρ : G →* Aˣ) (m : ℕ) : Subgroup G where
  carrier := {g | ((ρ g : Aˣ) : A) - 1 ∈ Φ.F m}
  one_mem' := by
    show ((ρ 1 : Aˣ) : A) - 1 ∈ Φ.F m
    rw [map_one, Units.val_one, sub_self]
    exact (Φ.F m).zero_mem
  mul_mem' := by
    intro a b ha hb
    show ((ρ (a * b) : Aˣ) : A) - 1 ∈ Φ.F m
    have h : ((ρ (a * b) : Aˣ) : A) - 1 =
        (((ρ a : Aˣ) : A) - 1) * ((ρ b : Aˣ) : A) + (((ρ b : Aˣ) : A) - 1) := by
      rw [map_mul, Units.val_mul]; noncomm_ring
    rw [h]
    exact (Φ.F m).add_mem (Φ.right_mem _ ha) hb
  inv_mem' := by
    intro a ha
    show ((ρ a⁻¹ : Aˣ) : A) - 1 ∈ Φ.F m
    have h : ((ρ a⁻¹ : Aˣ) : A) - 1 =
        -((((ρ a : Aˣ) : A) - 1) * (((ρ a)⁻¹ : Aˣ) : A)) := by
      rw [map_inv, sub_mul, Units.mul_inv, one_mul]; noncomm_ring
    rw [h]
    exact (Φ.F m).neg_mem (Φ.right_mem _ ha)

theorem mem_unitsSubgroup (ρ : G →* Aˣ) (m : ℕ) (g : G) :
    g ∈ Φ.unitsSubgroup ρ m ↔ ((ρ g : Aˣ) : A) - 1 ∈ Φ.F m := Iff.rfl

/-- Commutators add filtration degrees. -/
theorem commutator_sub_one_mem (ρ : G →* Aˣ) {m n : ℕ} {a b : G}
    (ha : ((ρ a : Aˣ) : A) - 1 ∈ Φ.F m) (hb : ((ρ b : Aˣ) : A) - 1 ∈ Φ.F n) :
    ((ρ ⁅a, b⁆ : Aˣ) : A) - 1 ∈ Φ.F (m + n) := by
  set u : Aˣ := ρ a
  set v : Aˣ := ρ b
  have hval : ((ρ ⁅a, b⁆ : Aˣ) : A) = (u : A) * v * ((u⁻¹ : Aˣ) : A) * ((v⁻¹ : Aˣ) : A) := by
    rw [commutatorElement_def, map_mul, map_mul, map_mul, map_inv, map_inv]
    simp only [Units.val_mul]
    rfl
  have hkey : (u : A) * v * ((u⁻¹ : Aˣ) : A) * ((v⁻¹ : Aˣ) : A) - 1 =
      (((u : A) - 1) * ((v : A) - 1) - ((v : A) - 1) * ((u : A) - 1)) *
        (((u⁻¹ : Aˣ) : A) * ((v⁻¹ : Aˣ) : A)) := by
    have h1 : ((u : A) - 1) * ((v : A) - 1) - ((v : A) - 1) * ((u : A) - 1) =
        (u : A) * v - (v : A) * u := by noncomm_ring
    rw [h1, sub_mul]
    have h2 : (v : A) * u * (((u⁻¹ : Aˣ) : A) * ((v⁻¹ : Aˣ) : A)) = 1 := by
      rw [mul_assoc, ← mul_assoc (u : A), Units.mul_inv, one_mul, Units.mul_inv]
    rw [h2]; noncomm_ring
  rw [hval, hkey]
  apply Φ.right_mem
  have hcomm : ((v : A) - 1) * ((u : A) - 1) ∈ Φ.F (m + n) := by
    rw [Nat.add_comm]; exact Φ.mul_mem hb ha
  exact (Φ.F (m + n)).sub_mem (Φ.mul_mem ha hb) hcomm

/-- **Lower central series and the filtration.** If `ρ g - 1 ∈ F 1` for every `g`, then
`g ∈ Γ_n` implies `ρ g - 1 ∈ F (n + 1)`. -/
theorem lcs_sub_one_mem (ρ : G →* Aˣ) (h1 : ∀ g : G, ((ρ g : Aˣ) : A) - 1 ∈ Φ.F 1) (n : ℕ) :
    (⊤ : Subgroup G).lowerCentralSeries n ≤ Φ.unitsSubgroup ρ (n + 1) := by
  induction n with
  | zero => intro g _; exact h1 g
  | succ n ih =>
    rw [Subgroup.lowerCentralSeries_succ, Subgroup.commutator_le]
    intro a ha b _
    exact Φ.commutator_sub_one_mem ρ (ih ha) (h1 b)

end RingFiltration

variable {ι : Type*} {G : Type*} [Group G] {A : Type*} [Ring A]

/-- **`C_k`-equivalent elements agree modulo `F k`.** -/
theorem CkRel.sub_mem (Φ : RingFiltration A) (ρ : G →* Aˣ)
    (h1 : ∀ g : G, ((ρ g : Aˣ) : A) - 1 ∈ Φ.F 1) {g : ι → G} {k : ℕ} (hk : 1 ≤ k) {a b : G}
    (h : CkRel g k a b) : ((ρ a : Aˣ) : A) - ((ρ b : Aˣ) : A) ∈ Φ.F k := by
  have hmem : a⁻¹ * b ∈ (⊤ : Subgroup G).lowerCentralSeries (k - 1) := h.mem_lcs
  have hF : ((ρ (a⁻¹ * b) : Aˣ) : A) - 1 ∈ Φ.F (k - 1 + 1) := Φ.lcs_sub_one_mem ρ h1 (k - 1) hmem
  rw [Nat.sub_add_cancel hk] at hF
  have hb : ((ρ b : Aˣ) : A) = ((ρ a : Aˣ) : A) * ((ρ (a⁻¹ * b) : Aˣ) : A) := by
    rw [← Units.val_mul, ← map_mul, mul_inv_cancel_left]
  have hdiff : ((ρ a : Aˣ) : A) - ((ρ b : Aˣ) : A) =
      -(((ρ a : Aˣ) : A) * (((ρ (a⁻¹ * b) : Aˣ) : A) - 1)) := by
    rw [hb]; noncomm_ring
  rw [hdiff]
  exact (Φ.F k).neg_mem (Φ.left_mem _ hF)

/-- **Invariants of degree `< k` do not separate `C_k`-equivalent elements**: an additive map
vanishing on `F k` takes the same value on `ρ a` and `ρ b`. -/
theorem CkRel.functional_eq (Φ : RingFiltration A) (ρ : G →* Aˣ)
    (h1 : ∀ g : G, ((ρ g : Aˣ) : A) - 1 ∈ Φ.F 1) {g : ι → G} {k : ℕ} (hk : 1 ≤ k) {a b : G}
    (h : CkRel g k a b) {B : Type*} [AddGroup B] (v : A →+ B)
    (hv : ∀ x ∈ Φ.F k, v x = 0) : v ((ρ a : Aˣ) : A) = v ((ρ b : Aˣ) : A) := by
  have := hv _ (h.sub_mem Φ ρ h1 hk)
  rwa [map_sub, sub_eq_zero] at this

end QOU.BraidsAndKnots.Clasper
