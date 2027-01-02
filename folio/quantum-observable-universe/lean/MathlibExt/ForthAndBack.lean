import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Commutator
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# A crossing there and back, and what is left at each order in `h`

`R` is a commutative ring and `A` an `R`-algebra.

* `forth_back`: if `x` has the inverse `y` and `x + c y = e`, then `(1 + f x) (1 + f c y) = 1 + f e + f² c`. The strands are
  back where they were, and a scalar is left.
* `forth_back_crossing`: for a crossing with `σ - σ⁻¹ = h` the scalar is `1 + f h - f²`.
* `forth_back_word`: a word of such steps played back in the opposite order leaves the product of the scalars.
* `level`: for a homomorphism `ρ` from a group to the units of `A`, the elements with `ρ g = 1 + hᵏ x` form a normal subgroup.
* `square_mem_level`: if `ρ s - ρ s⁻¹ = h`, then `s²` has level one. So two elements that agree modulo the squares of such `s`
  have images that differ by a multiple of `h` (`sub_eq_of_same_class`).
* `commutator_mem_level`: levels add under commutators; the `n`-th term of the lower central series of a subgroup of level
  one has level `n + 1` (`lowerCentralSeries_le_level`).
-/

set_option autoImplicit false

open scoped commutatorElement

namespace MathlibExt.ForthAndBack

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **There and back leaves a scalar.** -/
theorem forth_back {x y : A} {c e : R} (f : R) (hxy : x * y = 1) (hq : x + c • y = e • (1 : A)) :
    (1 + f • x) * (1 + (f * c) • y) = (1 + f * e + f ^ 2 * c) • (1 : A) := by
  have h1 : (1 + f • x) * (1 + (f * c) • y) = 1 + f • (x + c • y) + (f * (f * c)) • (x * y) := by
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]; module
  rw [h1, hxy, hq]; module

/-- **The crossing of two equal strands**: `σ - σ⁻¹ = h`. -/
theorem forth_back_crossing {x y : A} {h : R} (f : R) (hxy : x * y = 1) (hq : x - y = h • (1 : A)) :
    (1 + f • x) * (1 - f • y) = (1 + f * h - f ^ 2) • (1 : A) := by
  have := forth_back (c := -1) (e := h) f hxy (by rw [← hq]; module)
  rw [show (1 : A) - f • y = 1 + (f * -1) • y by module, this]; module

/-- **The way back is determined**: with the weight `g` on the way back, a multiple `f + g` of the crossing is left. -/
theorem return_weight {x y : A} {h : R} (f g : R) (hxy : x * y = 1) (hq : x - y = h • (1 : A)) :
    (1 + f • x) * (1 + g • y) = (1 + f * g - g * h) • (1 : A) + (f + g) • x := by
  have hy : y = x - h • (1 : A) := by rw [← hq]; abel
  have h1 : (1 + f • x) * (1 + g • y) = 1 + f • x + g • y + (f * g) • (x * y) := by
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]; abel
  rw [h1, hxy, hy]; module

/-- **A word and its way back**: each step `a` is undone by `b` up to the scalar `s`. -/
theorem forth_back_word (l : List (A × A × R)) (hl : ∀ t ∈ l, t.1 * t.2.1 = t.2.2 • (1 : A)) :
    (l.map fun t => t.1).prod * (l.reverse.map fun t => t.2.1).prod = (l.map fun t => t.2.2).prod • (1 : A) := by
  induction l with
  | nil => simp
  | cons t l ih =>
    have ih' := ih fun s hs => hl s (List.mem_cons_of_mem _ hs)
    have ht := hl t List.mem_cons_self
    simp only [List.map_cons, List.prod_cons, List.reverse_cons, List.map_append, List.prod_append, List.map_nil,
      List.prod_nil, mul_one]
    rw [mul_assoc, ← mul_assoc _ _ t.2.1, ih', smul_mul_assoc, one_mul, mul_smul_comm, ht, smul_smul, mul_comm]

/-- The square of a crossing with `σ - σ⁻¹ = h` is `1 + h σ`. -/
theorem square_eq {x y : A} {h : R} (hyx : y * x = 1) (hq : x - y = h • (1 : A)) : x * x = 1 + h • x := by
  have := congrArg (· * x) hq
  simp only [sub_mul, hyx, smul_mul_assoc, one_mul] at this
  rw [← this]; abel

section Levels

variable {G : Type*} [Group G]

/-- The elements `g` with `ρ g = 1 + hᵏ x` for some `x`. -/
def level (ρ : G →* Aˣ) (h : R) (k : ℕ) : Subgroup G where
  carrier := {g | ∃ x : A, (ρ g : A) = 1 + h ^ k • x}
  one_mem' := ⟨0, by simp⟩
  mul_mem' := by
    rintro a b ⟨x, hx⟩ ⟨y, hy⟩
    refine ⟨x + y + h ^ k • (x * y), ?_⟩
    rw [map_mul, Units.val_mul, hx, hy]
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]; module
  inv_mem' := by
    rintro a ⟨x, hx⟩
    refine ⟨-(x * (ρ a⁻¹ : Aˣ)), ?_⟩
    have e : (ρ a : A) * (ρ a⁻¹ : Aˣ) = 1 := by rw [← Units.val_mul, ← map_mul]; simp
    rw [hx, add_mul, one_mul, smul_mul_assoc] at e
    rw [smul_neg]; exact eq_add_neg_of_add_eq e

instance (ρ : G →* Aˣ) (h : R) (k : ℕ) : (level ρ h k).Normal where
  conj_mem := by
    rintro a ⟨x, hx⟩ g
    refine ⟨(ρ g : A) * x * (ρ g⁻¹ : Aˣ), ?_⟩
    have e : (ρ g : A) * (ρ g⁻¹ : Aˣ) = 1 := by rw [← Units.val_mul, ← map_mul]; simp
    rw [map_mul, map_mul, Units.val_mul, Units.val_mul, hx, mul_add, mul_one, add_mul, e, mul_smul_comm, smul_mul_assoc]

/-- The square of a crossing with `σ - σ⁻¹ = h` has level one. -/
theorem square_mem_level {ρ : G →* Aˣ} {h : R} {s : G} (hs : (ρ s : A) - (ρ s⁻¹ : Aˣ) = h • (1 : A)) :
    s ^ 2 ∈ level ρ h 1 := by
  refine ⟨ρ s, ?_⟩
  have e : (ρ s⁻¹ : A) * (ρ s : A) = 1 := by rw [← Units.val_mul, ← map_mul]; simp
  rw [map_pow, Units.val_pow_eq_pow_val, pow_two, pow_one, square_eq e hs]

/-- **What is the same modulo the squares of the crossings differs by a multiple of `h`.** For the braid group and its
generators, if all of them satisfy `hS`, the quotient is the symmetric group, so two braids with the same permutation have images that differ by a multiple of `h`. -/
theorem sub_eq_of_same_class {ρ : G →* Aˣ} {h : R} {S : Set G}
    (hS : ∀ s ∈ S, (ρ s : A) - (ρ s⁻¹ : Aˣ) = h • (1 : A)) {a b : G}
    (hab : a * b⁻¹ ∈ Subgroup.normalClosure ((· ^ 2) '' S)) : ∃ x : A, (ρ a : A) - ρ b = h • x := by
  have hle : Subgroup.normalClosure ((· ^ 2) '' S) ≤ level ρ h 1 :=
    Subgroup.normalClosure_le_normal (by rintro _ ⟨s, hs, rfl⟩; exact square_mem_level (hS s hs))
  obtain ⟨x, hx⟩ := hle hab
  refine ⟨x * ρ b, ?_⟩
  have e : (ρ a : A) = (ρ (a * b⁻¹) : Aˣ) * (ρ b : A) := by rw [← Units.val_mul, ← map_mul]; simp
  rw [e, hx, pow_one, add_mul, one_mul, smul_mul_assoc]; abel

/-- **Levels add under commutators.** -/
theorem commutator_mem_level {ρ : G →* Aˣ} {h : R} {j k : ℕ} {a b : G} (ha : a ∈ level ρ h j) (hb : b ∈ level ρ h k) :
    ⁅a, b⁆ ∈ level ρ h (j + k) := by
  obtain ⟨x, hx⟩ := ha
  obtain ⟨y, hy⟩ := hb
  refine ⟨(x * y - y * x) * (ρ (b * a)⁻¹ : Aˣ), ?_⟩
  have e : (ρ (b * a) : A) * (ρ (b * a)⁻¹ : Aˣ) = 1 := by rw [← Units.val_mul, ← map_mul]; simp
  have c : (ρ (a * b) : A) = ρ (b * a) + h ^ (j + k) • (x * y - y * x) := by
    rw [map_mul, map_mul, Units.val_mul, Units.val_mul, hx, hy, pow_add]
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm, smul_sub, mul_comm (h ^ k) (h ^ j)]; abel
  have g : ⁅a, b⁆ = (a * b) * (b * a)⁻¹ := by rw [commutatorElement_def, mul_inv_rev, mul_assoc (a * b)]
  rw [g, map_mul, Units.val_mul, c, add_mul, e, smul_mul_assoc]

/-- The `n`-th term of the lower central series of a subgroup of level one has level `n + 1`. -/
theorem lowerCentralSeries_le_level {ρ : G →* Aˣ} {h : R} {P : Subgroup G} (hP : P ≤ level ρ h 1) (n : ℕ) :
    P.lowerCentralSeries n ≤ level ρ h (n + 1) := by
  induction n with
  | zero => simpa using hP
  | succ n ih =>
    rw [Subgroup.lowerCentralSeries_succ, Subgroup.commutator_le]
    exact fun a ha b hb => commutator_mem_level (ih ha) (hP hb)

end Levels

/-- `h = q - q⁻¹` is a multiple of the quantum Planck constant `1 - q⁻¹`. -/
theorem h_eq_planck (q : Rˣ) : (q : R) - (q⁻¹ : Rˣ) = (1 - (q⁻¹ : Rˣ)) * (q + 1) := by
  linear_combination q.inv_mul

end MathlibExt.ForthAndBack
