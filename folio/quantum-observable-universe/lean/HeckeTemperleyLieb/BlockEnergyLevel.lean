import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Basic

/-!
# The confinement level read from block energies

Every braid word is a unit of the Hecke algebra, so it lies in a two-sided ideal only when that
ideal is everything (`UnitsInIdealFiltrations`): a level defined by membership in a filtration by
ideals is the same for every braid. This file reads the level from the trace instead.

Write the Markov trace in Wedderburn form, `tr_M = ∑_λ y_λ χ^λ`, and give each block `λ` the
index `lev λ` of its energy among the sorted distinct energies `0 = E_0 < E_1 < ⋯ < E_m`. The
**block-energy level** of `β` is the highest energy index of a block on which the trace of `β`
has a nonzero term, `y_λ χ^λ(β) ≠ 0` (and `0` when there is none).

Everything is over any commutative ring `R`, with an algebra `A`, a finite type of blocks and,
for each block, a linear functional `χ λ : A →ₗ[R] R` (the character) and a weight `y λ : R`.

## Main results

* `level_spec`: the trace of `β` has no term on a block above its level;
* `le_level`: every block with a nonzero term lies at or below the level;
* `level_le_iff`: the level is the least `ℓ` with no term above `ℓ`;
* `trace_eq_sum_le`: the trace of `β` is the sum of its terms on the blocks at or below any
  `ℓ` at least the level;
* `level_conj`: when the characters are traces (`χ λ (x y) = χ λ (y x)`), conjugate elements have
  the same level, so the level of a braid depends only on its conjugacy class;
* `level_add_le`, `level_smul_le`: the level of a sum is at most the larger level, and a scalar
  multiple has at most the same level;
* `gradedTrace_eq_zero`, `sum_gradedTrace`: the graded trace (the sum of the terms at one energy
  index) vanishes above the level, and the graded pieces up to the level add up to the trace;
  `map_gradedTrace_eq_zero`: so does any additive image of it, such as a residue.
-/

set_option autoImplicit false

namespace QOU.HeckeTL.BlockEnergyLevel

open Finset

variable {R A Λ : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype Λ] [DecidableEq R]

/-- The term of the trace of `x` on the block `λ`: `y_λ χ^λ(x)`. -/
def term (y : Λ → R) (χ : Λ → A →ₗ[R] R) (x : A) (l : Λ) : R := y l * χ l x

/-- The blocks on which the trace of `x` has a nonzero term. -/
def support (y : Λ → R) (χ : Λ → A →ₗ[R] R) (x : A) : Finset Λ :=
  univ.filter fun l => term y χ x l ≠ 0

/-- **The block-energy level** of `x`: the highest energy index `lev λ` of a block on which the
trace of `x` has a nonzero term, and `0` when there is none. -/
def level (lev : Λ → ℕ) (y : Λ → R) (χ : Λ → A →ₗ[R] R) (x : A) : ℕ :=
  (support y χ x).sup lev

variable (lev : Λ → ℕ) (y : Λ → R) (χ : Λ → A →ₗ[R] R)

theorem mem_support {x : A} {l : Λ} : l ∈ support y χ x ↔ term y χ x l ≠ 0 := by
  simp [support]

/-- Every block with a nonzero term lies at or below the level. -/
theorem le_level {x : A} {l : Λ} (h : term y χ x l ≠ 0) : lev l ≤ level lev y χ x :=
  le_sup ((mem_support y χ).2 h)

/-- **No term above the level**: the trace of `x` vanishes on every block above its level. -/
theorem level_spec {x : A} {l : Λ} (h : level lev y χ x < lev l) : term y χ x l = 0 := by
  by_contra h'
  exact absurd (le_level lev y χ h') (not_le.2 h)

/-- **The level is the least index with no term above it.** -/
theorem level_le_iff {x : A} {ℓ : ℕ} :
    level lev y χ x ≤ ℓ ↔ ∀ l, ℓ < lev l → term y χ x l = 0 := by
  constructor
  · intro h l hl
    exact level_spec lev y χ (lt_of_le_of_lt h hl)
  · intro h
    refine Finset.sup_le fun l hl => ?_
    by_contra h'
    exact (mem_support y χ).1 hl (h l (not_le.1 h'))

/-- The level is at most the top energy index. -/
theorem level_le_top {x : A} : level lev y χ x ≤ univ.sup lev :=
  Finset.sup_mono (subset_univ _)

/-- **The trace lives at or below the level**: for every `ℓ` at least the level, the trace of `x`
is the sum of its terms on the blocks of energy index at most `ℓ`. -/
theorem trace_eq_sum_le {x : A} {ℓ : ℕ} (h : level lev y χ x ≤ ℓ) :
    ∑ l, term y χ x l = ∑ l ∈ univ.filter (fun l => lev l ≤ ℓ), term y χ x l := by
  rw [Finset.sum_filter]
  refine Finset.sum_congr rfl fun l _ => ?_
  split_ifs with hl
  · rfl
  · exact (level_le_iff lev y χ).1 h l (not_le.1 hl)

/-- **The level is a class function** when the characters are traces: conjugate elements have
the same level. -/
theorem level_conj (hχ : ∀ l (a b : A), χ l (a * b) = χ l (b * a)) (u : Aˣ) (x : A) :
    level lev y χ (u * x * ↑u⁻¹) = level lev y χ x := by
  have h : ∀ l, term y χ (u * x * ↑u⁻¹) l = term y χ x l := fun l => by
    simp only [term]
    rw [hχ l, ← mul_assoc, Units.inv_mul, one_mul]
  simp only [level, support, h]

/-- The level of a sum is at most the larger of the two levels. -/
theorem level_add_le (x x' : A) :
    level lev y χ (x + x') ≤ max (level lev y χ x) (level lev y χ x') := by
  refine (level_le_iff lev y χ).2 fun l hl => ?_
  have h1 := level_spec lev y χ (lt_of_le_of_lt (le_max_left _ _) hl)
  have h2 := level_spec lev y χ (lt_of_le_of_lt (le_max_right _ _) hl)
  simp only [term, map_add, mul_add] at h1 h2 ⊢
  rw [h1, h2, add_zero]

/-- A scalar multiple has at most the same level. -/
theorem level_smul_le (c : R) (x : A) : level lev y χ (c • x) ≤ level lev y χ x := by
  refine (level_le_iff lev y χ).2 fun l hl => ?_
  have h := level_spec lev y χ hl
  simp only [term, map_smul, smul_eq_mul] at h ⊢
  rw [mul_left_comm, h, mul_zero]

/-! ### The graded trace -/

/-- **The graded trace** at energy index `ℓ`: the sum of the terms on the blocks of index `ℓ`. -/
def gradedTrace (x : A) (ℓ : ℕ) : R := ∑ l ∈ univ.filter (fun l => lev l = ℓ), term y χ x l

/-- The graded trace vanishes above the level. -/
theorem gradedTrace_eq_zero {x : A} {ℓ : ℕ} (h : level lev y χ x < ℓ) :
    gradedTrace lev y χ x ℓ = 0 :=
  Finset.sum_eq_zero fun l hl => level_spec lev y χ (by rw [(mem_filter.1 hl).2]; exact h)

/-- **The trace is the sum of its graded pieces** up to any `N` at least the level. -/
theorem sum_gradedTrace [DecidableEq Λ] {x : A} {N : ℕ} (h : level lev y χ x ≤ N) :
    ∑ ℓ ∈ range (N + 1), gradedTrace lev y χ x ℓ = ∑ l, term y χ x l := by
  rw [trace_eq_sum_le lev y χ h]
  simp only [gradedTrace]
  rw [← Finset.sum_biUnion]
  · refine Finset.sum_congr ?_ fun _ _ => rfl
    ext l
    simp [Nat.lt_succ_iff]
  · intro a _ b _ hab
    simp only [Function.onFun]
    exact Finset.disjoint_filter.2 fun l _ ha hb => hab (ha.symm.trans hb)

/-- **No term at any index above the level**: for every additive map `res` (a residue, say),
`res` of the graded trace vanishes above the level. -/
theorem map_gradedTrace_eq_zero {M : Type*} [AddCommMonoid M] (res : R →+ M) {x : A} {ℓ : ℕ}
    (h : level lev y χ x < ℓ) : res (gradedTrace lev y χ x ℓ) = 0 := by
  rw [gradedTrace_eq_zero lev y χ h, map_zero]

end QOU.HeckeTL.BlockEnergyLevel
