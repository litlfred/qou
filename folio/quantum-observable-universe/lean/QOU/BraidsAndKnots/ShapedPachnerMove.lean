import QCalculus.QuantumPlaneRing
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# One shaped 2–3 move as the classical limit of the quantum-plane pentagon

Five points on the projective line span a bipyramid. It is cut into two tetrahedra along the
face `{0, 2, 4}`, or into three tetrahedra around the axis `{1, 3}`. The tetrahedron `Δ_k` omits
the point `k`, and its shape is a cross-ratio of its four vertices.

The pentagon `e_q(a) e_q(b) = e_q(b) e_q(-ba) e_q(a)` with `ab = q·ba` has two factors on the
left and three on the right. Conjugate the argument of each factor by the factors that stand to
its left:

* left: `A = a` and `B = e(a) b e(a)⁻¹`;
* right: `U = b`, `C = e(b)(-ba)e(b)⁻¹` and `T = e(b)e(-ba) a (e(b)e(-ba))⁻¹`.

`dressed_relations` proves, in the completed quantum plane,

  `B = b(1 - a)`,  `(1 - b) C = -ba`,  `(1 - b)(1 - C) T = a`.

`shape_relations` proves the same three relations, over a commutative ring, for the shapes of the
five tetrahedra, with `a` and `b` replaced by the shapes of `Δ₁` and `Δ₂`:

| factor | `e(a)` | `e(b)` | `e(b)` | `e(-ba)` | `e(a)` |
|---|---|---|---|---|---|
| side | left | left | right | right | right |
| dressed argument | `A` | `B` | `U` | `C` | `T` |
| tetrahedron | `Δ₁` | `Δ₃` | `Δ₂` | `Δ₀` | `Δ₄` |

So the left factors are the two tetrahedra that share a face, and the right factors are the three
that share the axis. In a commutative ring the relations determine `B`, `C` and `T`
(`dressed_unique`), and every admissible pair of shapes is realised by five points
(`shape_points`).

No numerical value and no hyperbolic volume enters.
-/

namespace QOU.ShapedPachnerMove

open QCalculus.KirillovPentagon

section Quantum

/-! ### The dressed arguments in a ring -/

variable {S : Type*} [Ring S]

/-- If `e(b)` and `e(c)`, `c = -ba`, move `a` across themselves as the quantum exponentials do,
the conjugated arguments satisfy the three dressing relations. -/
theorem dressed_of_intertwiners {a b : S} (eA eB eC : Sˣ)
    (hA : (eA : S) * b = b * (1 - a) * eA) (hb : (eB : S) * b = b * eB)
    (hB : a * (eB : S) = (1 - b) * eB * a)
    (hC : a * (eC : S) = (1 + b * a) * eC * a) :
    (eA * b * ↑eA⁻¹ : S) = b * (1 - a) ∧
    (1 - b) * (eB * -(b * a) * ↑eB⁻¹ : S) = -(b * a) ∧
    (1 - b) * (1 - (eB * -(b * a) * ↑eB⁻¹ : S)) *
      (eB * eC * a * (↑eC⁻¹ * ↑eB⁻¹) : S) = a := by
  have hA' : (1 - b) * (eB * a * ↑eB⁻¹ : S) = a := by
    rw [← mul_assoc, ← mul_assoc, ← hB, mul_assoc, Units.mul_inv, mul_one]
  have hC' : (eB * -(b * a) * ↑eB⁻¹ : S) = -(b * (eB * a * ↑eB⁻¹)) := by
    rw [mul_neg, neg_mul, ← mul_assoc, hb]
    simp only [mul_assoc]
  have hcomm : (1 - b) * b = b * (1 - b) := by rw [sub_mul, mul_sub, one_mul, mul_one]
  have h1 : (1 - (eB * -(b * a) * ↑eB⁻¹) : S) = eB * (1 + b * a) * ↑eB⁻¹ := by
    rw [mul_add, add_mul, mul_one, Units.mul_inv, mul_neg, neg_mul, sub_neg_eq_add]
  refine ⟨?_, ?_, ?_⟩
  · rw [hA, mul_assoc, Units.mul_inv, mul_one]
  · rw [hC', mul_neg, ← mul_assoc, hcomm, mul_assoc, hA']
  · rw [h1]
    have h2 : (eB * (1 + b * a) * ↑eB⁻¹ : S) * (eB * eC * a * (↑eC⁻¹ * ↑eB⁻¹)) =
        eB * ((1 + b * a) * eC * a * ↑eC⁻¹) * ↑eB⁻¹ := by
      simp only [mul_assoc, Units.inv_mul_cancel_left]
    rw [mul_assoc, h2, ← hC, Units.mul_inv_cancel_right, hA']

variable {K : Type*} [CommRing K] (q : K)

/-- The unit `e_q(a)` of the completed quantum plane. -/
noncomputable def uA : (QPlane q)ˣ := (QPlane.isUnit_expA q).unit

/-- The unit `e_q(b)` of the completed quantum plane. -/
noncomputable def uB : (QPlane q)ˣ := (QPlane.isUnit_expB q).unit

/-- The unit `e_q(-ba)` of the completed quantum plane. -/
noncomputable def uC : (QPlane q)ˣ := (QPlane.isUnit_expC q).unit

/-- The pentagon, as an identity of units: two factors on the left, three on the right. -/
theorem pentagon_units (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) :
    uA q * uB q = uB q * uC q * uA q :=
  Units.ext (QPlane.pentagon q hq)

/-- The argument `b` of the second left factor, conjugated by the first. -/
noncomputable def dressedB : QPlane q := uA q * QPlane.b q * ↑(uA q)⁻¹

/-- The argument `-ba` of the second right factor, conjugated by the first. -/
noncomputable def dressedC : QPlane q := uB q * -(QPlane.b q * QPlane.a q) * ↑(uB q)⁻¹

/-- The argument `a` of the third right factor, conjugated by the first two. -/
noncomputable def dressedT : QPlane q :=
  uB q * uC q * QPlane.a q * (↑(uC q)⁻¹ * ↑(uB q)⁻¹)

/-- **Dressing relations of the pentagon** in the completed quantum plane. -/
theorem dressed_relations (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) :
    dressedB q = QPlane.b q * (1 - QPlane.a q) ∧
    (1 - QPlane.b q) * dressedC q = -(QPlane.b q * QPlane.a q) ∧
    (1 - QPlane.b q) * (1 - dressedC q) * dressedT q = QPlane.a q :=
  dressed_of_intertwiners (uA q) (uB q) (uC q) (QPlane.expA_mul_b hq) QPlane.expB_mul_b
    (QPlane.a_mul_expB hq) (QPlane.a_mul_expC hq)

end Quantum

section Shapes

/-! ### Shapes of the five tetrahedra -/

variable {R : Type*} [CommRing R]

/-- The bracket `[ij] = xᵢyⱼ - xⱼyᵢ` of two points of the projective line. -/
def bracket (P : Fin 5 → R × R) (i j : Fin 5) : R := (P i).1 * (P j).2 - (P j).1 * (P i).2

/-- Five points of the projective line are in general position when all brackets are units. -/
def GeneralPosition (P : Fin 5 → R × R) : Prop := ∀ i j, i < j → IsUnit (bracket P i j)

/-- The cross-ratio `[il][jk] / ([ik][jl])` of four of the points. -/
noncomputable def crossRatio (P : Fin 5 → R × R) (i j k l : Fin 5) : R :=
  bracket P i l * bracket P j k * Ring.inverse (bracket P i k * bracket P j l)

theorem bracket_isUnit {P : Fin 5 → R × R} (hP : GeneralPosition P) {i j : Fin 5} (h : i ≠ j) :
    IsUnit (bracket P i j) := by
  rcases lt_or_gt_of_ne h with h | h
  · exact hP i j h
  · have := (hP j i h).neg
    rwa [show -bracket P j i = bracket P i j by simp only [bracket]; ring] at this

theorem crossRatio_mul {P : Fin 5 → R × R} (hP : GeneralPosition P) {i j k l : Fin 5}
    (h₁ : i ≠ k) (h₂ : j ≠ l) :
    crossRatio P i j k l * (bracket P i k * bracket P j l) = bracket P i l * bracket P j k := by
  rw [crossRatio, mul_assoc,
    Ring.inverse_mul_cancel _ ((bracket_isUnit hP h₁).mul (bracket_isUnit hP h₂)), mul_one]

/-- The vertex order that fixes the shape of the tetrahedron `Δ_k`. Each order is an even
permutation of the increasing one, so all five shapes use the same orientation convention. -/
def vertexOrder : Fin 5 → Fin 4 → Fin 5
  | 0 => ![1, 2, 3, 4]
  | 1 => ![0, 2, 3, 4]
  | 2 => ![0, 4, 1, 3]
  | 3 => ![0, 4, 1, 2]
  | 4 => ![0, 2, 3, 1]

/-- The shape of the tetrahedron `Δ_k`. -/
noncomputable def shape (P : Fin 5 → R × R) (k : Fin 5) : R :=
  crossRatio P (vertexOrder k 0) (vertexOrder k 1) (vertexOrder k 2) (vertexOrder k 3)

/-- The vertices of `Δ_k` are the four points other than `k`. -/
theorem image_vertexOrder (k : Fin 5) :
    Finset.univ.image (vertexOrder k) = Finset.univ.erase k := by
  revert k; decide

/-- The two sides of the bipyramid: `Δ_k` contains the face `{0, 2, 4}` exactly for
`k ∈ {1, 3}`, and contains the axis `{1, 3}` exactly for `k ∈ {0, 2, 4}`. -/
theorem sides (k : Fin 5) :
    (({0, 2, 4} : Finset (Fin 5)) ⊆ Finset.univ.erase k ↔ k = 1 ∨ k = 3) ∧
    (({1, 3} : Finset (Fin 5)) ⊆ Finset.univ.erase k ↔ k = 0 ∨ k = 2 ∨ k = 4) := by
  revert k; decide

/-- **The shapes satisfy the dressing relations of the pentagon**, with `a`, `b` replaced by
the shapes of `Δ₁`, `Δ₂`. -/
theorem shape_relations {P : Fin 5 → R × R} (hP : GeneralPosition P) :
    shape P 3 = shape P 2 * (1 - shape P 1) ∧
    (1 - shape P 2) * shape P 0 = -(shape P 2 * shape P 1) ∧
    (1 - shape P 2) * (1 - shape P 0) * shape P 4 = shape P 1 := by
  have hu : shape P 2 * (bracket P 0 1 * bracket P 4 3) = bracket P 0 3 * bracket P 4 1 :=
    crossRatio_mul hP (by decide) (by decide)
  have hv : shape P 1 * (bracket P 0 3 * bracket P 2 4) = bracket P 0 4 * bracket P 2 3 :=
    crossRatio_mul hP (by decide) (by decide)
  have hB : shape P 3 * (bracket P 0 1 * bracket P 4 2) = bracket P 0 2 * bracket P 4 1 :=
    crossRatio_mul hP (by decide) (by decide)
  have hC : shape P 0 * (bracket P 1 3 * bracket P 2 4) = bracket P 1 4 * bracket P 2 3 :=
    crossRatio_mul hP (by decide) (by decide)
  have hT : shape P 4 * (bracket P 0 3 * bracket P 2 1) = bracket P 0 1 * bracket P 2 3 :=
    crossRatio_mul hP (by decide) (by decide)
  have U {i j : Fin 5} (h : i ≠ j) : IsUnit (bracket P i j) := bracket_isUnit hP h
  have hD₁ := (((U (i := 0) (j := 1) (by decide)).mul (U (i := 4) (j := 2) (by decide))).mul
    (U (i := 4) (j := 3) (by decide))).mul
    ((U (i := 0) (j := 3) (by decide)).mul (U (i := 2) (j := 4) (by decide)))
  have hD₂ := (((U (i := 0) (j := 1) (by decide)).mul (U (i := 4) (j := 3) (by decide))).mul
    (U (i := 1) (j := 3) (by decide))).mul
    ((U (i := 0) (j := 3) (by decide)).mul (U (i := 2) (j := 4) (by decide)))
  have hD₃ := hD₂.mul (U (i := 2) (j := 1) (by decide))
  generalize shape P 0 = C at *
  generalize shape P 1 = v at *
  generalize shape P 2 = u at *
  generalize shape P 3 = B at *
  generalize shape P 4 = T at *
  simp only [bracket] at *
  generalize P 0 = p₀ at *
  generalize P 1 = p₁ at *
  generalize P 2 = p₂ at *
  generalize P 3 = p₃ at *
  generalize P 4 = p₄ at *
  obtain ⟨x₀, y₀⟩ := p₀
  obtain ⟨x₁, y₁⟩ := p₁
  obtain ⟨x₂, y₂⟩ := p₂
  obtain ⟨x₃, y₃⟩ := p₃
  obtain ⟨x₄, y₄⟩ := p₄
  dsimp only at *
  refine ⟨hD₁.mul_right_cancel ?_, hD₂.mul_right_cancel ?_, hD₃.mul_right_cancel ?_⟩
  · linear_combination ((x₄ * y₃ - x₃ * y₄) * (x₀ * y₃ - x₃ * y₀) * (x₂ * y₄ - x₄ * y₂)) * hB - (1 - v) * (x₀ * y₃ - x₃ * y₀) * (x₂ * y₄ - x₄ * y₂) * (x₄ * y₂ - x₂ * y₄) * hu +
      (x₀ * y₃ - x₃ * y₀) * (x₄ * y₁ - x₁ * y₄) * (x₄ * y₂ - x₂ * y₄) * hv
  · linear_combination (1 - u) * (x₀ * y₁ - x₁ * y₀) * (x₄ * y₃ - x₃ * y₄) * (x₀ * y₃ - x₃ * y₀) * hC - (x₁ * y₄ - x₄ * y₁) * (x₂ * y₃ - x₃ * y₂) * (x₀ * y₃ - x₃ * y₀) * hu +
      v * (x₀ * y₃ - x₃ * y₀) * (x₂ * y₄ - x₄ * y₂) * (x₁ * y₃ - x₃ * y₁) * hu + (x₀ * y₃ - x₃ * y₀) * (x₄ * y₁ - x₁ * y₄) * (x₁ * y₃ - x₃ * y₁) * hv
  · linear_combination (1 - u) * (1 - C) * (x₀ * y₁ - x₁ * y₀) * (x₄ * y₃ - x₃ * y₄) * (x₁ * y₃ - x₃ * y₁) * (x₂ * y₄ - x₄ * y₂) * hT -
      (1 - u) * (x₀ * y₁ - x₁ * y₀) * (x₄ * y₃ - x₃ * y₄) * (x₀ * y₁ - x₁ * y₀) * (x₂ * y₃ - x₃ * y₂) * hC -
      ((x₁ * y₃ - x₃ * y₁) * (x₂ * y₄ - x₄ * y₂) - (x₁ * y₄ - x₄ * y₁) * (x₂ * y₃ - x₃ * y₂)) * (x₀ * y₁ - x₁ * y₀) * (x₂ * y₃ - x₃ * y₂) * hu - (x₀ * y₁ - x₁ * y₀) * (x₄ * y₃ - x₃ * y₄) * (x₁ * y₃ - x₃ * y₁) * (x₂ * y₁ - x₁ * y₂) * hv

/-- In a commutative ring the dressing relations determine the three dressed arguments. -/
theorem dressed_unique {u v B C T B' C' T' : R} (h₁ : IsUnit (1 - u))
    (h₂ : IsUnit (1 - u * (1 - v)))
    (h : B = u * (1 - v) ∧ (1 - u) * C = -(u * v) ∧ (1 - u) * (1 - C) * T = v)
    (h' : B' = u * (1 - v) ∧ (1 - u) * C' = -(u * v) ∧ (1 - u) * (1 - C') * T' = v) :
    B = B' ∧ C = C' ∧ T = T' := by
  obtain ⟨hB, hC, hT⟩ := h
  obtain ⟨hB', hC', hT'⟩ := h'
  refine ⟨hB.trans hB'.symm, h₁.mul_left_cancel (hC.trans hC'.symm), h₂.mul_left_cancel ?_⟩
  linear_combination hT - hT' + T * hC - T' * hC'

/-- Five points with prescribed shapes `v` of `Δ₁` and `u` of `Δ₂`. -/
def points (u v : R) : Fin 5 → R × R := ![(1, 0), (u, 1), (1, 1 - v), (1, 1), (0, 1)]

/-- Every admissible pair of shapes is realised by five points in general position. -/
theorem shape_points {u v : R} (hu : IsUnit u) (hv : IsUnit v) (hu' : IsUnit (1 - u))
    (hv' : IsUnit (1 - v)) (huv : IsUnit (1 - u * (1 - v))) :
    GeneralPosition (points u v) ∧ shape (points u v) 1 = v ∧ shape (points u v) 2 = u := by
  have hP : GeneralPosition (points u v) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd hij (by decide) | skip
    all_goals simp only [bracket, points]
    · simp
    · simpa using hv'
    · simp
    · simp
    · simpa [neg_sub] using huv.neg
    · simpa [neg_sub] using hu'.neg
    · simpa using hu
    · simpa using hv
    · simp
    · simp
  refine ⟨hP, ?_, ?_⟩
  · have h : shape (points u v) 1 * _ = _ :=
      crossRatio_mul hP (i := 0) (j := 2) (k := 3) (l := 4) (by decide) (by decide)
    simpa [bracket, points] using h
  · have h : shape (points u v) 2 * _ = _ :=
      crossRatio_mul hP (i := 0) (j := 4) (k := 1) (l := 3) (by decide) (by decide)
    simpa [bracket, points] using h

end Shapes

end QOU.ShapedPachnerMove
