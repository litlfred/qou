import QOU.Nuclear.OctahedralShelling
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum

/-!
# The shelling rule for cell weights is not a rule for contact energies

Bean `qou-a8bo`, issue #12801. `OctahedralShelling` derives the octahedral weight `b ρ⁴` from two inputs:
the shelling rule `W = C ∏ f(d_i)`, the same for every order of the vertices, and the weight `b ρ²` of the
tetrahedron. Here `f(d)` is the factor of a vertex that touches `d` earlier ones. This file decides both
inputs. The edge has weight `b` and the face `b ρ`; `T` is the tetrahedron and `W` the octahedron.

* `apart_mul`: let `w` be the weight that the rule gives to two nucleons that do not touch. Then
  `T w = b² ρ²` and `W w³ = b⁴ ρ⁴`. So `T = b ρ²` **exactly when** `w = b` (`tet_iff_apart`): the pair that
  does not touch weighs as much as a bond.
* `eq_zero_of_apart`: if `w = 0`, the rule gives `0` to the octahedron.
* `chain_mul`, `tet_iff_chain`, `chain_ne_zero`: the same with connected orders only, and the open chain of
  three nucleons in place of the pair: `T P = b² ρ³`, and `T = b ρ²` exactly when the open chain weighs as
  much as the closed triangle.
* `face_orders`, `octahedron_free`: the orders that start with a triangle all have the back-degrees
  `0, 1, 2, 2, 3, 4`. They impose nothing, and the octahedron can have every weight `b ρ³ s`.
* `face_not_rational`: `ρ² = [2][3]/[4] = (q⁴ + q² + 1)/(q⁴ + 1)` is not the square of a rational function
  of `q`. So a rule with values in `ℚ(q)` can give `T / b = ρ²`, but not a face with ratio `ρ`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CellWeightShelling

open QOU.Nuclear.OctahedralShelling

section Apart

variable {K : Type*} [CommRing K] [NoZeroDivisors K] {C W b ρ T : K} {f : ℕ → K}

omit [NoZeroDivisors K] in
/-- If two nucleons that do not touch have weight `0`, so has the octahedron. -/
theorem eq_zero_of_apart [h : ShellingProductWeight C W f] (hw : C * f 0 * f 0 = 0) : W = 0 := by
  rw [← h.o4, hw]; ring

/-- **The tetrahedron and the octahedron in terms of the pair that does not touch.** -/
theorem apart_mul [h : ShellingProductWeight C W f] (hb : b ≠ 0) (hW : W ≠ 0)
    (hedge : C * f 0 * f 1 = b) (hface : C * f 0 * f 1 * f 2 = b * ρ)
    (htet : C * f 0 * f 1 * f 2 * f 3 = T) :
    T * (C * f 0 * f 0) = b ^ 2 * ρ ^ 2 ∧ W * (C * f 0 * f 0) ^ 3 = b ^ 4 * ρ ^ 4 := by
  obtain ⟨e1, e2, e3⟩ := oct_forces_geometric (C := C) (W := W) (f := f) hW
  have nz := h.o1 ▸ hW
  have h1 : f 1 ≠ 0 := by intro e; apply nz; simp [e]
  have h2 : f 2 ≠ 0 := by intro e; apply nz; simp [e]
  have hf2 : f 2 = ρ := by
    apply mul_left_cancel₀ hb
    linear_combination hface - f 2 * hedge
  have e4 : f 0 * f 3 = f 1 * f 2 := by
    apply mul_left_cancel₀ h1
    linear_combination -(f 0) * e2 - f 2 * e1
  have e5 : f 0 * f 4 = f 2 ^ 2 := by
    apply mul_left_cancel₀ h2
    linear_combination -(f 0) * e3 + f 3 * e4 - f 2 * e2
  have k3 : (C * f 0 * f 0) * f 3 = b * ρ := by linear_combination C * f 0 * e4 + hface
  have k4 : (C * f 0 * f 0) ^ 2 * f 4 = b ^ 2 * ρ := by
    linear_combination C ^ 2 * f 0 ^ 3 * e5 - C ^ 2 * f 0 ^ 2 * f 2 * e1
      + f 2 * (C * f 0 * f 1 + b) * hedge + b ^ 2 * hf2
  have hT : T = b * ρ * f 3 := by linear_combination -htet + f 3 * hface
  have hW' : W = b * ρ ^ 2 * f 3 * f 4 := by
    linear_combination -h.o1 + f 2 * f 3 * f 4 * hface + b * ρ * f 3 * f 4 * hf2
  constructor
  · linear_combination C * f 0 * f 0 * hT + b * ρ * k3
  · linear_combination (C * f 0 * f 0) ^ 3 * hW'
      + b * ρ ^ 2 * (C * f 0 * f 0) ^ 2 * f 4 * k3 + b ^ 2 * ρ ^ 3 * k4

/-- **The tetrahedron is `b ρ²` exactly when a pair that does not touch weighs as much as a bond.** -/
theorem tet_iff_apart [ShellingProductWeight C W f] (hb : b ≠ 0) (hρ : ρ ≠ 0) (hW : W ≠ 0)
    (hedge : C * f 0 * f 1 = b) (hface : C * f 0 * f 1 * f 2 = b * ρ)
    (htet : C * f 0 * f 1 * f 2 * f 3 = T) : T = b * ρ ^ 2 ↔ C * f 0 * f 0 = b := by
  have h := (apart_mul (T := T) hb hW hedge hface htet).1
  have hbρ : b * ρ ^ 2 ≠ 0 := mul_ne_zero hb (pow_ne_zero 2 hρ)
  constructor
  · intro e
    apply mul_left_cancel₀ hbρ
    rw [← e, h, e]; ring
  · intro e
    rw [e] at h
    apply mul_right_cancel₀ hb
    rw [h]; ring

end Apart

section Chain

variable {K : Type*} [CommRing K] [NoZeroDivisors K] {C W b ρ T : K} {f : ℕ → K}

/-- The shelling rule for connected orders only: three of the five back-degree sequences. -/
structure ConnectedShelling (C W : K) (f : ℕ → K) : Prop where
  o1 : C * f 0 * f 1 * f 2 * f 2 * f 3 * f 4 = W
  o2 : C * f 0 * f 1 * f 1 * f 3 * f 3 * f 4 = W
  o3 : C * f 0 * f 1 * f 1 * f 2 * f 4 * f 4 = W

/-- **The tetrahedron and the octahedron in terms of the open chain** `C f₀ f₁ f₁`. -/
theorem chain_mul (h : ConnectedShelling C W f) (hb : b ≠ 0) (hW : W ≠ 0)
    (hedge : C * f 0 * f 1 = b) (hface : C * f 0 * f 1 * f 2 = b * ρ)
    (htet : C * f 0 * f 1 * f 2 * f 3 = T) :
    T * (C * f 0 * f 1 * f 1) = b ^ 2 * ρ ^ 3 ∧ W * (C * f 0 * f 1 * f 1) ^ 3 = b ^ 4 * ρ ^ 7 := by
  have nz := h.o1 ▸ hW
  have h2 : f 2 ≠ 0 := by intro e; apply nz; simp [e]
  have h3 : f 3 ≠ 0 := by intro e; apply nz; simp [e]
  have h4 : f 4 ≠ 0 := by intro e; apply nz; simp [e]
  have hf2 : f 2 = ρ := by
    apply mul_left_cancel₀ hb
    linear_combination hface - f 2 * hedge
  have e2 : f 1 * f 3 = f 2 ^ 2 := by
    apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero hb h3) h4)
    linear_combination h.o2 - h.o1 + (f 2 ^ 2 * f 3 * f 4 - f 1 * f 3 ^ 2 * f 4) * hedge
  have e3 : f 1 * f 4 = f 2 * f 3 := by
    apply mul_left_cancel₀ (mul_ne_zero (mul_ne_zero hb h2) h4)
    linear_combination h.o3 - h.o1 + (f 2 ^ 2 * f 3 * f 4 - f 1 * f 2 * f 4 ^ 2) * hedge
  have hP : C * f 0 * f 1 * f 1 = b * f 1 := by linear_combination f 1 * hedge
  have hT : T = b * ρ * f 3 := by linear_combination -htet + f 3 * hface
  have hW' : W = b * ρ ^ 2 * f 3 * f 4 := by
    linear_combination -h.o1 + f 2 * f 3 * f 4 * hface + b * ρ * f 3 * f 4 * hf2
  rw [hP, hT, hW']
  subst hf2
  constructor
  · linear_combination b ^ 2 * f 2 * e2
  · linear_combination b ^ 4 * f 2 ^ 2 * f 1 * f 1 * f 4 * e2 + b ^ 4 * f 2 ^ 4 * f 1 * e3
      + b ^ 4 * f 2 ^ 5 * e2

/-- **The tetrahedron is `b ρ²` exactly when the open chain weighs as much as the triangle.** -/
theorem tet_iff_chain (h : ConnectedShelling C W f) (hb : b ≠ 0) (hρ : ρ ≠ 0) (hW : W ≠ 0)
    (hedge : C * f 0 * f 1 = b) (hface : C * f 0 * f 1 * f 2 = b * ρ)
    (htet : C * f 0 * f 1 * f 2 * f 3 = T) : T = b * ρ ^ 2 ↔ C * f 0 * f 1 * f 1 = b * ρ := by
  have h := (chain_mul (T := T) h hb hW hedge hface htet).1
  constructor
  · intro e
    apply mul_left_cancel₀ (mul_ne_zero hb (pow_ne_zero 2 hρ))
    rw [← e, h, e]; ring
  · intro e
    rw [e] at h
    apply mul_right_cancel₀ (mul_ne_zero hb hρ)
    rw [h]; ring

/-- With connected orders, an open chain of weight `0` is impossible. -/
theorem chain_ne_zero (h : ConnectedShelling C W f) (hb : b ≠ 0) (hρ : ρ ≠ 0) (hW : W ≠ 0)
    (hedge : C * f 0 * f 1 = b) (hface : C * f 0 * f 1 * f 2 = b * ρ) : C * f 0 * f 1 * f 1 ≠ 0 := by
  intro e
  have h := (chain_mul h hb hW hedge hface rfl).1
  rw [e, mul_zero] at h
  exact mul_ne_zero (pow_ne_zero 2 hb) (pow_ne_zero 3 hρ) h.symm

end Chain

section Face

/-- Every order of the octahedron that starts with a triangle has the back-degrees
`0, 1, 2, 2, 3, 4`. -/
theorem face_orders : ∀ o ∈ List.permutations' [0, 1, 2, 3, 4, 5],
    (backDeg o).take 3 = [0, 1, 2] → backDeg o = [0, 1, 2, 2, 3, 4] := by decide +kernel

/-- Edge, face and tetrahedron leave the octahedron free: it can be `b ρ³ s` for every `s`. -/
theorem octahedron_free {K : Type*} [CommRing K] (b ρ s : K) : ∃ (C : K) (f : ℕ → K),
    C * f 0 * f 1 = b ∧ C * f 0 * f 1 * f 2 = b * ρ ∧ C * f 0 * f 1 * f 2 * f 3 = b * ρ ^ 2 ∧
      C * f 0 * f 1 * f 2 * f 2 * f 3 * f 4 = b * ρ ^ 3 * s :=
  ⟨b, fun n => if n ≤ 1 then 1 else if n ≤ 3 then ρ else s, by
    refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num <;> ring⟩

end Face

section Rational

open Polynomial

theorem sq_values {x y : ℚ} (h : 17 * x ^ 2 = 21 * y ^ 2) : x = 0 ∧ y = 0 := by
  have hy : y = 0 := by
    by_contra hy
    have hi : y * y⁻¹ = 1 := mul_inv_cancel₀ hy
    have h1 : IsSquare ((357 : ℕ) : ℚ) := ⟨17 * x * y⁻¹, by
      push_cast
      linear_combination (-(17 * y⁻¹ ^ 2)) * h - 357 * (y * y⁻¹ + 1) * hi⟩
    rw [Rat.isSquare_natCast_iff] at h1
    obtain ⟨r, hr⟩ := h1
    have : r < 19 := by nlinarith
    interval_cases r <;> omega
  refine ⟨?_, hy⟩
  rw [hy] at h
  exact pow_eq_zero_iff (two_ne_zero) |>.1 (by linear_combination h / 17)

/-- **`ρ²` is not the square of a rational function of `q`**: `(q⁴ + 1) x² = (q⁴ + q² + 1) y²` has only the
solution `y = 0` in polynomials. -/
theorem face_not_rational : ∀ (n : ℕ) (x y : ℚ[X]), y.natDegree ≤ n →
    (X ^ 4 + 1) * x ^ 2 = (X ^ 4 + X ^ 2 + 1) * y ^ 2 → y = 0 := by
  intro n
  induction n with
  | zero =>
    intro x y hn h
    have hv := congrArg (eval 2) h
    simp only [eval_mul, eval_add, eval_pow, eval_X, eval_one] at hv
    rw [eq_C_of_natDegree_le_zero hn] at hv ⊢
    have := (sq_values (x := eval 2 x) (y := y.coeff 0) (by simp only [eval_C] at hv; linear_combination hv)).2
    rw [this, C_0]
  | succ n ih =>
    intro x y hn h
    have hv := congrArg (eval 2) h
    simp only [eval_mul, eval_add, eval_pow, eval_X, eval_one] at hv
    obtain ⟨hx, hy⟩ := sq_values (x := eval 2 x) (y := eval 2 y) (by linear_combination hv)
    obtain ⟨x', rfl⟩ := dvd_iff_isRoot.2 hx
    obtain ⟨y', rfl⟩ := dvd_iff_isRoot.2 hy
    have hX : (X - C (2 : ℚ)) ≠ 0 := X_sub_C_ne_zero 2
    have h' : (X ^ 4 + 1) * x' ^ 2 = (X ^ 4 + X ^ 2 + 1) * y' ^ 2 := by
      apply mul_left_cancel₀ (pow_ne_zero 2 hX)
      linear_combination h
    by_cases h0 : y' = 0
    · rw [h0, mul_zero]
    · rw [natDegree_mul hX h0, natDegree_X_sub_C] at hn
      exact absurd (ih x' y' (by omega) h') h0

end Rational

end QOU.Nuclear.CellWeightShelling
