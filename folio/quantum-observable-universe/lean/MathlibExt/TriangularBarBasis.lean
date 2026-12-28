/-
Copyright (c) 2026 QOU contributors.
-/
import MathlibExt.TriangularBasis
import Mathlib.Algebra.Group.Subgroup.Basic

/-!
# A triangular bar involution has exactly one self-dual triangular basis

`A` is a commutative ring with a ring endomorphism `τ`, `M` a free `A`-module with finite basis
`t : W → M`, and `ℓ : W → ℕ` a rank function. Let `bar : M → M` be additive, `τ`-semilinear and an
involution, with

    bar (t w) = t w + (a combination of the t y with ℓ y < ℓ w).

Let `P ⊆ A` be an additive subgroup such that

* a fixed point of `τ` in `P` is `0`, and
* every `a` with `τ a = - a` is `b - τ b` for some `b ∈ P`.

`existsUnique_selfDual`: for each `w` there is exactly one `c` with `bar c = c` and

    c = t w + (a combination of the t y with ℓ y < ℓ w and coefficients in P).

`basisOfLeading`: a family `t w + lower terms`, so in particular this one, is a basis of `M`.

The Kazhdan–Lusztig basis is the case `A = ℤ[q, q⁻¹]`, `τ q = q⁻¹`, `P = q⁻¹ ℤ[q⁻¹]`.

## Proof

Write `V n` for the combinations of the `t y` with `ℓ y < n`. On the top layer `ℓ z = n - 1` of `V n`
the map `bar` acts on coefficients by `τ` (`coeff_bar`). For existence, `x = bar (t w) - t w` satisfies
`bar x = - x`, and removing one layer at a time writes `x = y - bar y` with `y` having coefficients
in `P` (`exists_split`); then `c = t w + y`. For uniqueness, the difference of two solutions is fixed
by `bar` and has coefficients in `P`, so each layer of it, from the top down, is zero
(`eq_zero_of_fixed`).

-- Ref: [kazhdan-lusztig1979] Theorem 1.1
-/

set_option autoImplicit false

namespace Module.Basis.SelfDual

open Finset

variable {A M W : Type*} [CommRing A] [AddCommGroup M] [Module A M] [Fintype W]
variable (t : Module.Basis W A M) (ℓ : W → ℕ) (τ : A →+* A) (bar : M →+ M)

/-- `x` is a combination of the basis vectors of rank below `n`. -/
def Below (n : ℕ) (x : M) : Prop := ∀ y, n ≤ ℓ y → t.repr x y = 0

/-- What is asked of the bar involution. -/
structure IsTriangularBar : Prop where
  smul : ∀ (a : A) (x : M), bar (a • x) = τ a • bar x
  invol : ∀ x, bar (bar x) = x
  diag : ∀ w, t.repr (bar (t w)) w = 1
  tri : ∀ w y, y ≠ w → t.repr (bar (t w)) y ≠ 0 → ℓ y < ℓ w

variable {t ℓ τ bar}

/-- On the top layer of `V n` the bar involution acts on coefficients by `τ`. -/
theorem IsTriangularBar.coeff_bar (h : IsTriangularBar t ℓ τ bar) {n : ℕ} {x : M}
    (hx : Below t ℓ n x) {z : W} (hz : n ≤ ℓ z + 1) :
    t.repr (bar x) z = τ (t.repr x z) := by
  conv_lhs => rw [← t.sum_repr x]
  simp only [map_sum, h.smul, map_smul, Finsupp.coe_finset_sum, Finsupp.coe_smul, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul]
  rw [Finset.sum_eq_single z, h.diag, mul_one]
  · intro y _ hyz
    by_cases h0 : t.repr (bar (t y)) z = 0
    · rw [h0, mul_zero]
    · have := h.tri y z hyz.symm h0
      rw [hx y (by omega), map_zero, zero_mul]
  · exact fun hz => absurd (mem_univ z) hz

theorem IsTriangularBar.below_bar (h : IsTriangularBar t ℓ τ bar) {n : ℕ} {x : M}
    (hx : Below t ℓ n x) : Below t ℓ n (bar x) := fun y hy => by
  rw [h.coeff_bar hx (by omega), hx y hy, map_zero]

variable {P : AddSubgroup A}

/-- A fixed point of `bar` with coefficients in `P` is zero. -/
theorem IsTriangularBar.eq_zero_of_fixed (h : IsTriangularBar t ℓ τ bar)
    (hP : ∀ p ∈ P, τ p = p → p = 0) (n : ℕ) {x : M} (hx : Below t ℓ n x)
    (hxP : ∀ y, t.repr x y ∈ P) (hfix : bar x = x) : x = 0 := by
  induction n with
  | zero => exact t.repr.map_eq_zero_iff.mp (Finsupp.ext fun y => hx y (Nat.zero_le _))
  | succ n ih =>
    refine ih fun y hy => ?_
    have := h.coeff_bar hx (z := y) (by omega)
    rw [hfix] at this
    exact hP _ (hxP y) this.symm

/-- An anti-fixed point of `bar` is `y - bar y` with `y` having coefficients in `P`. -/
theorem IsTriangularBar.exists_split (h : IsTriangularBar t ℓ τ bar)
    (hP : ∀ a, τ a = -a → ∃ b ∈ P, a = b - τ b) (n : ℕ) : ∀ {x : M}, Below t ℓ n x → bar x = -x →
      ∃ y, Below t ℓ n y ∧ (∀ z, t.repr y z ∈ P) ∧ x = y - bar y := by
  induction n with
  | zero =>
    intro x hx _
    refine ⟨0, fun y _ => by simp, fun z => by simp [P.zero_mem], ?_⟩
    rw [map_zero, sub_zero]
    exact t.repr.map_eq_zero_iff.mp (Finsupp.ext fun y => hx y (Nat.zero_le _))
  | succ n ih =>
    intro x hx hbar
    have key : ∀ z, ∃ b ∈ P, (ℓ z = n → t.repr x z = b - τ b) ∧ (ℓ z ≠ n → b = 0) := by
      intro z
      by_cases hz : ℓ z = n
      · have hc := h.coeff_bar hx (z := z) (by omega)
        rw [hbar, map_neg, Finsupp.neg_apply] at hc
        obtain ⟨b, hb, e⟩ := hP _ hc.symm
        exact ⟨b, hb, fun _ => e, fun h' => absurd hz h'⟩
      · exact ⟨0, P.zero_mem, fun h' => absurd h' hz, fun _ => rfl⟩
    choose b hbP hb1 hb0 using key
    set y₀ := ∑ z, b z • t z with hy₀
    have hc₀ : ∀ z, t.repr y₀ z = b z := fun z => by rw [hy₀, t.repr_sum_self]
    have hV₀ : Below t ℓ (n + 1) y₀ := fun z hz => by rw [hc₀, hb0 z (by omega)]
    have hx' : Below t ℓ n (x - y₀ + bar y₀) := by
      intro z hz
      rw [map_add, map_sub, Finsupp.add_apply, Finsupp.sub_apply, h.coeff_bar hV₀ (by omega), hc₀]
      by_cases hzn : ℓ z = n
      · rw [hb1 z hzn]; ring
      · rw [hx z (by omega), hb0 z hzn, map_zero]; ring
    obtain ⟨y, hyV, hyP, e⟩ := ih hx' (by rw [map_add, map_sub, hbar, h.invol]; abel)
    refine ⟨y₀ + y, fun z hz => ?_, fun z => ?_, ?_⟩
    · rw [map_add, Finsupp.add_apply, hV₀ z hz, hyV z (by omega), add_zero]
    · rw [map_add, Finsupp.add_apply, hc₀]
      exact P.add_mem (hbP z) (hyP z)
    · have : x = (y - bar y) + y₀ - bar y₀ := by rw [← e]; abel
      rw [this, map_add]; abel

/-- `c` is self-dual, and it is `t w` plus lower terms with coefficients in `P`. -/
structure IsSelfDual (t : Module.Basis W A M) (ℓ : W → ℕ) (bar : M →+ M) (P : AddSubgroup A) (w : W)
    (c : M) : Prop where
  bar_eq : bar c = c
  diag : t.repr c w = 1
  mem : ∀ y, y ≠ w → t.repr c y ∈ P
  tri : ∀ y, y ≠ w → t.repr c y ≠ 0 → ℓ y < ℓ w

/-- Two self-dual elements with the same leading term are equal. -/
theorem IsTriangularBar.selfDual_unique (h : IsTriangularBar t ℓ τ bar)
    (hP : ∀ p ∈ P, τ p = p → p = 0) {w : W} {c c' : M} (hc : IsSelfDual t ℓ bar P w c)
    (hc' : IsSelfDual t ℓ bar P w c') : c = c' := by
  have hw : t.repr (c - c') w = 0 := by
    rw [map_sub, Finsupp.sub_apply, hc.diag, hc'.diag, sub_self]
  refine sub_eq_zero.mp (h.eq_zero_of_fixed hP (ℓ w) (fun y hy => ?_) (fun y => ?_)
    (by rw [map_sub, hc.bar_eq, hc'.bar_eq]))
  · by_cases hyw : y = w
    · rw [hyw, hw]
    · have e : t.repr c y = 0 := by_contra fun h' => absurd (hc.tri y hyw h') (by omega)
      have e' : t.repr c' y = 0 := by_contra fun h' => absurd (hc'.tri y hyw h') (by omega)
      rw [map_sub, Finsupp.sub_apply, e, e', sub_self]
  · by_cases hyw : y = w
    · rw [hyw, hw]; exact P.zero_mem
    · rw [map_sub, Finsupp.sub_apply]
      exact P.sub_mem (hc.mem y hyw) (hc'.mem y hyw)

/-- **Existence and uniqueness of the self-dual element with leading term `t w`.** -/
theorem IsTriangularBar.existsUnique_selfDual [DecidableEq W] (h : IsTriangularBar t ℓ τ bar)
    (hP0 : ∀ p ∈ P, τ p = p → p = 0) (hP1 : ∀ a, τ a = -a → ∃ b ∈ P, a = b - τ b) (w : W) :
    ∃! c, IsSelfDual t ℓ bar P w c := by
  have hx : Below t ℓ (ℓ w) (bar (t w) - t w) := by
    intro y hy
    rw [map_sub, Finsupp.sub_apply, t.repr_self, Finsupp.single_apply]
    by_cases hyw : y = w
    · rw [hyw, h.diag, if_pos rfl, sub_self]
    · have : t.repr (bar (t w)) y = 0 := by_contra fun h' => absurd (h.tri w y hyw h') (by omega)
      rw [this, if_neg (Ne.symm hyw), sub_zero]
  obtain ⟨y, hyV, hyP, e⟩ := h.exists_split hP1 (ℓ w) hx (by rw [map_sub, h.invol]; abel)
  have hs : ∀ z, t.repr (t w + y) z = (if w = z then 1 else 0) + t.repr y z := fun z => by
    rw [map_add, Finsupp.add_apply, t.repr_self, Finsupp.single_apply]
  have hc₀ : IsSelfDual t ℓ bar P w (t w + y) := by
    refine ⟨?_, ?_, fun z hz => ?_, fun z hz h0 => ?_⟩
    · have : bar (t w) = t w + (y - bar y) := by rw [← e]; abel
      rw [map_add, this]; abel
    · rw [hs, if_pos rfl, hyV w le_rfl, add_zero]
    · rw [hs, if_neg (Ne.symm hz), zero_add]; exact hyP z
    · rw [hs, if_neg (Ne.symm hz), zero_add] at h0
      exact not_le.mp fun h' => h0 (hyV z h')
  exact ⟨t w + y, hc₀, fun c hc => h.selfDual_unique hP0 hc hc₀⟩

/-- **A family `t w + lower terms` is a basis.** -/
noncomputable def basisOfLeading [DecidableEq W] (t : Module.Basis W A M) (ℓ : W → ℕ) (c : W → M)
    (hd : ∀ w, t.repr (c w) w = 1) (ht : ∀ w y, y ≠ w → t.repr (c w) y ≠ 0 → ℓ y < ℓ w) :
    Module.Basis W A M :=
  Module.Basis.basisOfTriangular t.equivFun.toLinearMap t.equivFun.injective c ℓ
    (fun w => by simp [hd w]) (fun w y hy h0 => ht w y hy (by simpa using h0))

@[simp] theorem basisOfLeading_apply [DecidableEq W] (t : Module.Basis W A M) (ℓ : W → ℕ) (c : W → M)
    (hd : ∀ w, t.repr (c w) w = 1) (ht : ∀ w y, y ≠ w → t.repr (c w) y ≠ 0 → ℓ y < ℓ w) (w : W) :
    basisOfLeading t ℓ c hd ht w = c w := by
  rw [basisOfLeading, basisOfTriangular, Module.Basis.mk_apply]

end Module.Basis.SelfDual
