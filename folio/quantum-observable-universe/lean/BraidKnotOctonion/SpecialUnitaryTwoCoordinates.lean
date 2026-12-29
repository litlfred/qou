import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler
import Mathlib.LinearAlgebra.CrossProduct

/-!
# The real coordinates of `SU(2)`

An element of `SU(2)` has rows `(a, b)` and `(−b̄, ā)` with `|a|² + |b|² = 1`. The real part `re` of
`a` and the vector `im = (Im a, Re b, Im b)` are the coordinates of the unit quaternion of the
element. The product is

  `re (p q) = re p · re q − im p · im q`, `im (p q) = re p • im q + re q • im p + im p × im q`,

and `(re, im)` is a bijection from `SU(2)` to the unit sphere of `ℝ⁴` (`ext`, `mk`).

The base ring is `ℝ` with `ℂ` above it, since `SU(2)` is Mathlib's special unitary group over `ℂ`.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 7
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open ComplexConjugate

theorem mem_iff : ∀ A, A ∈ SU 2 ↔ (star A * A = 1 ∧ A * star A = 1) ∧
    A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1 := fun A =>
  and_congr Unitary.mem_iff (by rw [← A.det_fin_two]; rfl)

/-- The rows of an element of `SU(2)`. -/
theorem row (p : SU 2) : p.1 1 1 = conj (p.1 0 0) ∧ p.1 1 0 = -conj (p.1 0 1) ∧
    p.1 0 0 * conj (p.1 0 0) + p.1 0 1 * conj (p.1 0 1) = 1 := by
  obtain ⟨⟨-, h3⟩, h2⟩ := (mem_iff p.1).1 p.2
  have e0 : p.1 0 0 * conj (p.1 0 0) + p.1 0 1 * conj (p.1 0 1) = 1 :=
    (Fin.sum_univ_two fun j => p.1 0 j * conj (p.1 0 j)).symm.trans (congrFun (congrFun h3 0) 0)
  have e1 : p.1 1 0 * conj (p.1 0 0) + p.1 1 1 * conj (p.1 0 1) = 0 :=
    (Fin.sum_univ_two fun j => p.1 1 j * conj (p.1 0 j)).symm.trans (congrFun (congrFun h3 1) 0)
  exact ⟨by linear_combination (-(p.1 1 1)) * e0 + conj (p.1 0 0) * h2 + p.1 0 1 * e1,
    by linear_combination (-(p.1 1 0)) * e0 - conj (p.1 0 1) * h2 + p.1 0 0 * e1, e0⟩

/-- The real part of the unit quaternion of an element of `SU(2)`. -/
def re (p : SU 2) : ℝ := (p.1 0 0).re

/-- The imaginary part of the unit quaternion of an element of `SU(2)`. -/
def im (p : SU 2) : Fin 3 → ℝ := ![(p.1 0 0).im, (p.1 0 1).re, (p.1 0 1).im]

theorem norm (p : SU 2) : re p * re p + dotProduct (im p) (im p) = 1 := by
  have h := congrArg Complex.re (row p).2.2
  simp only [Complex.add_re, Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.one_re] at h
  simp only [re, im, dotProduct, Fin.sum_univ_three, Fin.isValue]
  change _ + ((p.1 0 0).im * (p.1 0 0).im + (p.1 0 1).re * (p.1 0 1).re +
    (p.1 0 1).im * (p.1 0 1).im) = 1
  linear_combination h

theorem ext {p q : SU 2} (h0 : re p = re q) (h1 : im p = im q) : p = q := by
  have a : p.1 0 0 = q.1 0 0 := Complex.ext h0 (congrFun h1 0)
  have b : p.1 0 1 = q.1 0 1 := Complex.ext (congrFun h1 1) (congrFun h1 2)
  obtain ⟨p1, p2, -⟩ := row p
  obtain ⟨q1, q2, -⟩ := row q
  refine Subtype.ext (funext fun i => funext fun j => ?_)
  fin_cases i <;> fin_cases j
  exacts [a, b, by simpa [a, b, q2] using p2, by simpa [a, b, q1] using p1]

/-- The rows `(r + v₀ i, v₁ + v₂ i)`, `(−v₁ + v₂ i, r − v₀ i)`. -/
def rows (r : ℝ) (v : Fin 3 → ℝ) : Fin 2 → Fin 2 → ℂ :=
  ![![⟨r, v 0⟩, ⟨v 1, v 2⟩], ![⟨-v 1, v 2⟩, ⟨r, -v 0⟩]]

theorem rows_mem (r : ℝ) (v : Fin 3 → ℝ) (h : r * r + dotProduct v v = 1) : rows r v ∈ SU 2 := by
  have h' : r * r + (v 0 * v 0 + v 1 * v 1 + v 2 * v 2) = 1 := by
    simpa [dotProduct, Fin.sum_univ_three] using h
  refine (mem_iff _).2 ⟨⟨?_, ?_⟩, ?_⟩
  · funext i j
    change ∑ k, star (rows r v k i) * rows r v k j = _
    rw [Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> refine Complex.ext ?_ ?_ <;> simp [rows] <;>
      first | ring1 | linear_combination h'
  · funext i j
    change ∑ k, rows r v i k * star (rows r v j k) = _
    rw [Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> refine Complex.ext ?_ ?_ <;> simp [rows] <;>
      first | ring1 | linear_combination h'
  · refine Complex.ext ?_ ?_ <;> simp [rows] <;> first | ring1 | linear_combination h'

/-- The element of `SU(2)` with given coordinates. -/
def mk (r : ℝ) (v : Fin 3 → ℝ) (h : r * r + dotProduct v v = 1) : SU 2 :=
  ⟨rows r v, rows_mem r v h⟩

theorem re_mk (r : ℝ) (v : Fin 3 → ℝ) (h) : re (mk r v h) = r := rfl

theorem im_mk (r : ℝ) (v : Fin 3 → ℝ) (h) : im (mk r v h) = v := by
  funext i; fin_cases i <;> rfl

theorem mul_00 (p q : SU 2) : (p * q).1 0 0 = p.1 0 0 * q.1 0 0 - p.1 0 1 * conj (q.1 0 1) := by
  refine (Fin.sum_univ_two fun j => p.1 0 j * q.1 j 0).trans ?_
  rw [(row q).2.1]; ring

theorem mul_01 (p q : SU 2) : (p * q).1 0 1 = p.1 0 0 * q.1 0 1 + p.1 0 1 * conj (q.1 0 0) := by
  refine (Fin.sum_univ_two fun j => p.1 0 j * q.1 j 1).trans ?_
  rw [(row q).1]

theorem re_mul (p q : SU 2) : re (p * q) = re p * re q - dotProduct (im p) (im q) := by
  simp only [re, mul_00, im, dotProduct, Fin.sum_univ_three]
  simp; ring

theorem im_mul (p q : SU 2) :
    im (p * q) = re p • im q + re q • im p + crossProduct (im p) (im q) := by
  funext i
  simp only [im, re, mul_00, mul_01, cross_apply]
  fin_cases i <;> simp <;> ring

theorem re_one : re 1 = 1 := by simp [re]

theorem im_one : im 1 = 0 := by
  funext i; fin_cases i <;> simp [im]

theorem inv_eq (p : SU 2) : re p⁻¹ = re p ∧ im p⁻¹ = -im p := by
  have h : p⁻¹ = mk (re p) (-im p) (by simpa using norm p) := by
    refine inv_eq_of_mul_eq_one_right (ext ?_ ?_)
    · rw [re_mul, re_mk, im_mk, re_one, dotProduct_neg, sub_neg_eq_add, norm]
    · rw [im_mul, re_mk, im_mk, im_one, map_neg, cross_self]; simp
  rw [h]; exact ⟨re_mk _ _ _, im_mk _ _ _⟩

end QOU.Eightfold.ButruilleNK.SU2
