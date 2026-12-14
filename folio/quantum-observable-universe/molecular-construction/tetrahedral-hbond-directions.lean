import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic

/-!
# QOU.Molecular.Tetrahedral — the four H-bond directions are tetrahedral

The four hydrogen-bond directions of a water in ice (two donor, two
acceptor) point to the vertices of a regular tetrahedron. Taking the four
vertex vectors `(±1,±1,±1)` with an even number of minus signs, they sum
to zero, each has squared length `3`, and any two have dot product `-1`,
thus the bond-angle cosine is

    cos θ₀ = (uᵢ · uⱼ) / (|uᵢ| |uⱼ|) = -1/3,   θ₀ = arccos(-1/3) ≈ 109.47°.

This is the symmetric reference angle `θ₀` of the bent-geometry shift
(`bond_angle_shift`); the lone-pair perturbation displaces the H–O–H angle
from it to `≈ 104.5°`.

## References
- [leitner2026] Ch. 12, Proposition: tetrahedral H-bond directions
-/

namespace QOU.Molecular

/-- Dot product on `ℝ³`. -/
def dot3 (u v : ℝ × ℝ × ℝ) : ℝ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- Four tetrahedral vertex directions. -/
def t1 : ℝ × ℝ × ℝ := (1, 1, 1)
def t2 : ℝ × ℝ × ℝ := (1, -1, -1)
def t3 : ℝ × ℝ × ℝ := (-1, 1, -1)
def t4 : ℝ × ℝ × ℝ := (-1, -1, 1)

/-- The four directions sum to zero (balanced coordination). -/
theorem tetra_sum_zero :
    (t1.1 + t2.1 + t3.1 + t4.1,
     t1.2.1 + t2.2.1 + t3.2.1 + t4.2.1,
     t1.2.2 + t2.2.2 + t3.2.2 + t4.2.2) = (0, 0, 0) := by
  simp [t1, t2, t3, t4]

/-- Each direction has squared length `3` (so `|tᵢ| = √3`). -/
theorem tetra_normSq : dot3 t1 t1 = 3 := by norm_num [dot3, t1]

/-- Any two distinct directions have dot product `-1`. -/
theorem tetra_dot12 : dot3 t1 t2 = -1 := by simp [dot3, t1, t2]

/-- **Tetrahedral bond-angle cosine `= -1/3`** — the symmetric reference
angle `θ₀ = arccos(-1/3) ≈ 109.47°` of the water bent-geometry shift. -/
theorem tetrahedral_cos : dot3 t1 t2 / dot3 t1 t1 = -1 / 3 := by
  simp [dot3, t1, t2]; norm_num

/-! ## All four directions, all six pairs, and the forced value of the cosine

The theorems above check one vector and one pair. The block states the facts for
every vector and every pair, so they are proved below over the indexed family
`tetraDir : Fin 4 → ℝ × ℝ × ℝ`, and `tetrahedral_hbond_directions` conjoins them.

`cos_eq_neg_third_of_sum_zero` is the coordinate-free content: in any real inner
product space, four unit vectors that sum to zero and have one common pairwise
inner product `c` force `c = -1/3`. The cube vertices are one realisation of it
(`tetrahedral_hbond_directions`, part (v)), so the value `-1/3` is not an artefact
of the chosen coordinates. No measured angle enters any statement here.
-/

open InnerProductSpace

/-- The four tetrahedral directions as an indexed family `u₁, u₂, u₃, u₄`. -/
def tetraDir : Fin 4 → ℝ × ℝ × ℝ := ![t1, t2, t3, t4]

/-- The four directions sum to zero, as vectors of `ℝ × ℝ × ℝ`. -/
theorem tetraDir_sum_zero : ∑ i, tetraDir i = 0 := by
  simp [Fin.sum_univ_four, tetraDir, t1, t2, t3, t4, Prod.ext_iff]

/-- Every direction has squared length `3`. -/
theorem tetraDir_normSq (i : Fin 4) : dot3 (tetraDir i) (tetraDir i) = 3 := by
  fin_cases i <;> norm_num [tetraDir, dot3, t1, t2, t3, t4]

/-- Any two distinct directions have dot product `-1`. -/
theorem tetraDir_dot_of_ne (i j : Fin 4) (hij : i ≠ j) :
    dot3 (tetraDir i) (tetraDir j) = -1 := by
  fin_cases i <;> fin_cases j <;> first
    | exact absurd rfl hij
    | norm_num [tetraDir, dot3, t1, t2, t3, t4]

/-- Any two distinct endpoints are at squared distance `8`: the endpoints are the
vertices of a regular tetrahedron. -/
theorem tetraDir_distSq_of_ne (i j : Fin 4) (hij : i ≠ j) :
    dot3 (tetraDir i - tetraDir j) (tetraDir i - tetraDir j) = 8 := by
  fin_cases i <;> fin_cases j <;> first
    | exact absurd rfl hij
    | norm_num [tetraDir, dot3, t1, t2, t3, t4]

/-- **The bond-angle cosine of every pair**, with the Euclidean lengths
`|uᵢ| = √(uᵢ · uᵢ)` written out: `(uᵢ · uⱼ) / (|uᵢ| |uⱼ|) = -1/3` for `i ≠ j`. -/
theorem tetraDir_cos_of_ne (i j : Fin 4) (hij : i ≠ j) :
    dot3 (tetraDir i) (tetraDir j) /
        (Real.sqrt (dot3 (tetraDir i) (tetraDir i)) *
          Real.sqrt (dot3 (tetraDir j) (tetraDir j))) = -1 / 3 := by
  rw [tetraDir_dot_of_ne i j hij, tetraDir_normSq, tetraDir_normSq,
    Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 3)]

/-- **Coordinate-free form.** In a real inner product space, four unit vectors with
zero sum and one common pairwise inner product `c` have `c = -1/3`.

Proof: `0 = ⟪u₀, Σ uᵢ⟫ = ‖u₀‖² + 3c = 1 + 3c`. -/
theorem cos_eq_neg_third_of_sum_zero {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (u : Fin 4 → E) (hsum : ∑ i, u i = 0)
    (hnorm : ∀ i, ‖u i‖ = 1) (c : ℝ) (hc : ∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = c) :
    c = -1 / 3 := by
  have h : ⟪u 0, ∑ i, u i⟫_ℝ = 0 := by rw [hsum, inner_zero_right]
  rw [inner_sum, Fin.sum_univ_four, real_inner_self_eq_norm_sq, hnorm 0,
    hc 0 1 (by decide), hc 0 2 (by decide), hc 0 3 (by decide)] at h
  linarith

/-- **Proposition `prop:tetrahedral-hbond-directions`.** The four vectors
`(±1, ±1, ±1)` with an even number of minus signs (i) sum to zero, (ii) each have
squared length `3`, (iii) have dot product `-1` for every pair of distinct
indices, (iv) have bond-angle cosine `(uᵢ · uⱼ)/(|uᵢ| |uⱼ|) = -1/3` for every such
pair, with endpoints pairwise at squared distance `8` (a regular tetrahedron), and
(v) the value `-1/3` is forced: any four unit vectors of a real inner product
space with zero sum and a common pairwise inner product have that inner product
equal to `-1/3`. -/
theorem tetrahedral_hbond_directions :
    (∑ i, tetraDir i = 0) ∧
    (∀ i, dot3 (tetraDir i) (tetraDir i) = 3) ∧
    (∀ i j, i ≠ j → dot3 (tetraDir i) (tetraDir j) = -1) ∧
    (∀ i j, i ≠ j →
      dot3 (tetraDir i) (tetraDir j) /
          (Real.sqrt (dot3 (tetraDir i) (tetraDir i)) *
            Real.sqrt (dot3 (tetraDir j) (tetraDir j))) = -1 / 3 ∧
      dot3 (tetraDir i - tetraDir j) (tetraDir i - tetraDir j) = 8) ∧
    (∀ {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (u : Fin 4 → E),
      ∑ i, u i = 0 → (∀ i, ‖u i‖ = 1) →
      ∀ c : ℝ, (∀ i j, i ≠ j → ⟪u i, u j⟫_ℝ = c) → c = -1 / 3) :=
  ⟨tetraDir_sum_zero, tetraDir_normSq, tetraDir_dot_of_ne,
    fun i j hij => ⟨tetraDir_cos_of_ne i j hij, tetraDir_distSq_of_ne i j hij⟩,
    fun u hsum hnorm c hc => cos_eq_neg_third_of_sum_zero u hsum hnorm c hc⟩

end QOU.Molecular
