/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A sum over strand orders absorbs neutral words

Let `S` be an element of an algebra with `σ i * S = c • S` for every crossing `σ i` and one unit `c`. Then a signed word acts as `c ^ writhe` (`word_mul`). A word of writhe zero
fixes `S` (`neutral_mul`), and any weighted sum of such words multiplies `S` by the sum of the weights (`neutral_sum_mul`). For the
crossing with `σ² = (q - q⁻¹) σ + 1` the unit `c` is `q` or `-q⁻¹` (`scalar_cases`). So neutral photon words neither change the
strand-order sum nor tell the two values of `c` apart. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.StrandOrderAbsorption

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A signed word: letter `i` with `true` for `σ i` and `false` for its inverse. -/
abbrev Word (ι : Type*) := List (ι × Bool)

/-- The value of a word in units `σ i`. -/
def eval (σ : ι → Aˣ) (w : Word ι) : Aˣ := (w.map fun x => if x.2 then σ x.1 else (σ x.1)⁻¹).prod

/-- The number of positive letters less the number of negative ones. -/
def writhe (w : Word ι) : ℤ := (w.map fun x => if x.2 then (1 : ℤ) else -1).sum

theorem inv_mul_eq {s : Aˣ} {c : Rˣ} {S : A} (h : (s : A) * S = (c : R) • S) :
    ((s⁻¹ : Aˣ) : A) * S = ((c⁻¹ : Rˣ) : R) • S := by
  have h' := congrArg (fun x => ((c⁻¹ : Rˣ) : R) • (((s⁻¹ : Aˣ) : A) * x)) h
  simp only [mul_smul_comm, smul_smul, Units.inv_mul, one_smul, Units.inv_mul_cancel_left] at h'
  exact h'.symm

/-- A word acts on `S` as `c ^ writhe`. -/
theorem word_mul (σ : ι → Aˣ) (c : Rˣ) (S : A) (h : ∀ i, (σ i : A) * S = (c : R) • S) (w : Word ι) :
    ((eval σ w : Aˣ) : A) * S = ((c ^ writhe w : Rˣ) : R) • S := by
  induction w with
  | nil => simp [eval, writhe]
  | cons x w ih =>
    have e : eval σ (x :: w) = (if x.2 then σ x.1 else (σ x.1)⁻¹) * eval σ w := by simp [eval]
    have t : writhe (x :: w) = (if x.2 then (1 : ℤ) else -1) + writhe w := by simp [writhe]
    rw [e, t, Units.val_mul, mul_assoc, ih, mul_smul_comm, zpow_add, Units.val_mul, mul_comm, mul_smul]
    congr 1
    rcases x with ⟨i, b⟩
    cases b
    · simpa using inv_mul_eq (h i)
    · simpa using h i

/-- A word of writhe zero fixes `S`. -/
theorem neutral_mul (σ : ι → Aˣ) (c : Rˣ) (S : A) (h : ∀ i, (σ i : A) * S = (c : R) • S) (w : Word ι)
    (hw : writhe w = 0) : ((eval σ w : Aˣ) : A) * S = S := by
  rw [word_mul σ c S h, hw, zpow_zero, Units.val_one, one_smul]

/-- A weighted sum of neutral words multiplies `S` by the sum of the weights. -/
theorem neutral_sum_mul {κ : Type*} (σ : ι → Aˣ) (c : Rˣ) (S : A) (h : ∀ i, (σ i : A) * S = (c : R) • S)
    (s : Finset κ) (w : κ → Word ι) (hw : ∀ j ∈ s, writhe (w j) = 0) (a : κ → R) :
    (∑ j ∈ s, a j • ((eval σ (w j) : Aˣ) : A)) * S = (∑ j ∈ s, a j) • S := by
  rw [Finset.sum_mul, Finset.sum_smul]
  exact Finset.sum_congr rfl fun j hj => by rw [smul_mul_assoc, neutral_mul σ c S h _ (hw j hj)]

/-- The two values: `c² = (q - p) c + 1` with `q p = 1` gives `c = q` or `c = -p`. -/
theorem scalar_cases {K : Type*} [CommRing K] [NoZeroDivisors K] {q p c : K} (hq : q * p = 1)
    (h : c ^ 2 = (q - p) * c + 1) : c = q ∨ c = -p := by
  have : (c - q) * (c + p) = 0 := by linear_combination h - hq
  rcases mul_eq_zero.1 this with h | h
  · exact Or.inl (sub_eq_zero.1 h)
  · exact Or.inr (eq_neg_of_add_eq_zero_left h)

end QOU.StrandOrderAbsorption
