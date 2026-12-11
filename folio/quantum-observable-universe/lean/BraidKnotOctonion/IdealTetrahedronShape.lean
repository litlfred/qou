import BraidKnotOctonion.GluingData
import QOU.Core.BlochWignerArgumentAlgebra
import QOU.Core.IdealTetrahedronShapeCycle
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination

/-!
# Ideal tetrahedra and ideal triangulations: the shape algebra

An ideal tetrahedron is carried by its shape parameter, a point `z` of the upper half
plane `ℍ`. Its three edge parameters are `z`, `z′ = 1/(1 − z)` and `z″ = 1 − 1/z`, and
they multiply to `−1`. Relabelling the vertices by `z ↦ 1/(1 − z)` cycles the three edge
parameters. An ideal triangulation is a family of `n` ideal tetrahedra, and the edge
gluing equations say that, around each edge class, the product of the edge parameters
glued there is `1`.

All of this is algebra in `ℂ` with the sign of an imaginary part: no angle, no
logarithm, no volume. The edge-parameter identities are the `ℂ` reading of the
commutative-ring statements in `QOU.Core.BlochWignerArgumentAlgebra` (`tet_shape_prod`)
and `QOU.Core.IdealTetrahedronShapeCycle`, with `Ring.inverse` read as `⁻¹`.

Split out of `QOU/Transcendental/BraidKnotOctonion/IdealTriangulation.lean` (per-theorem
transcendental strangler, bean `qou-tnz6`). The dihedral angles (arguments), the volume
(the Bloch–Wigner function) and the angle form of the gluing equations stay behind the
boundary there; the declarations here keep their names in `QOU.MathlibExt`.

-- Ref: [thurston1978] Ch. 4 (ideal tetrahedra, gluing)
-- Ref: [neumann-zagier1985] eq. (37)–(39)
-/

namespace QOU.MathlibExt

open scoped UpperHalfPlane

/-! ### The Möbius maps preserve the upper half plane -/

/-- `z ↦ 1/(1 − z)` and `z ↦ 1 − 1/z` preserve the upper half plane:
`Im (1/(1 − z)) = Im z / |1 − z|²` and `Im (1 − 1/z) = Im z / |z|²`. -/
theorem mobius_im_pos (z : ℂ) (hz : 0 < z.im) :
    0 < (1 / (1 - z)).im ∧ 0 < (1 - 1 / z).im := by
  have hz0 : z ≠ 0 := by
    intro h; rw [h] at hz; simp at hz
  have h1z : (1 : ℂ) - z ≠ 0 := by
    intro h
    have h' : ((1 : ℂ) - z).im = 0 := by rw [h]; simp
    simp only [Complex.sub_im, Complex.one_im, zero_sub, neg_eq_zero] at h'
    exact absurd h' (ne_of_gt hz)
  have hnz : 0 < Complex.normSq z := Complex.normSq_pos.mpr hz0
  have hn1z : 0 < Complex.normSq (1 - z) := Complex.normSq_pos.mpr h1z
  constructor
  · rw [one_div, Complex.inv_im]
    have him : ((1 : ℂ) - z).im = -z.im := by simp
    rw [him, show - -z.im / Complex.normSq (1 - z)
        = z.im / Complex.normSq (1 - z) by ring]
    exact div_pos hz hn1z
  · have him : ((1 : ℂ) - 1 / z).im = -(1 / z).im := by simp
    rw [him, one_div, Complex.inv_im,
      show -(-z.im / Complex.normSq z) = z.im / Complex.normSq z by ring]
    exact div_pos hz hnz

/-! ### Ideal tetrahedra -/

/-- An **ideal tetrahedron**, as its shape parameter.

Four ideal vertices on the sphere at infinity, normalised to `0, 1, ∞, z`.  The
condition `0 < Im z` says the tetrahedron is nondegenerate and positively
oriented; degenerate (flat) tetrahedra are exactly the real shapes, and are
excluded.

The shape is a point of Mathlib's upper half plane `ℍ` (bean `qou-m8xt`), so the
positivity is carried by the type rather than by a separate field: `im_pos` below is
`UpperHalfPlane.im_pos`, and `shape_ne_zero` is `UpperHalfPlane.ne_zero`.  Wherever a
complex number is expected, `T.shape` coerces to `(T.shape : ℂ)`. -/
structure IdealTetrahedron where
  /-- The shape parameter, a point of the upper half plane. -/
  shape : ℍ

namespace IdealTetrahedron

/-- Build an ideal tetrahedron from a complex shape with positive imaginary part. -/
def ofIm (z : ℂ) (hz : 0 < z.im) : IdealTetrahedron := ⟨UpperHalfPlane.mk z hz⟩

@[simp] theorem ofIm_shape (z : ℂ) (hz : 0 < z.im) : ((ofIm z hz).shape : ℂ) = z := rfl

variable (T : IdealTetrahedron)

/-- **Nondegenerate and positively oriented** — `UpperHalfPlane.im_pos`, read through the
coercion `ℍ → ℂ`. -/
theorem im_pos : 0 < (T.shape : ℂ).im := T.shape.im_pos

/-! #### Edge parameters

Each of the three edge-pairs carries its own shape: `z`, `z′ = 1/(1−z)`,
`z″ = 1 − 1/z`.  These are what the gluing equations multiply. -/

/-- The three edge parameters, indexed to match the dihedral angles. -/
noncomputable def param : Fin 3 → ℂ
  | 0 => T.shape
  | 1 => 1 / (1 - T.shape)
  | 2 => 1 - 1 / T.shape

@[simp] theorem param_zero : T.param 0 = T.shape := rfl
@[simp] theorem param_one : T.param 1 = 1 / (1 - T.shape) := rfl
@[simp] theorem param_two : T.param 2 = 1 - 1 / T.shape := rfl

theorem shape_ne_zero : (T.shape : ℂ) ≠ 0 := T.shape.ne_zero

/-- `1 − z ≠ 0`: the shape is not real, so in particular not `1`. -/
theorem one_sub_shape_ne_zero : (1 : ℂ) - T.shape ≠ 0 := by
  intro h
  have h1 : (T.shape : ℂ) = 1 := by linear_combination -h
  have := T.im_pos
  rw [h1] at this
  simp at this

/-- **`z · z′ · z″ = −1`** — pure algebra, and the source of the `π` in the angle
sum.  The `ℂ` reading of the ring identity `tet_shape_prod`. -/
theorem param_prod : T.param 0 * T.param 1 * T.param 2 = -1 := by
  simpa only [param_zero, param_one, param_two, Ring.inverse_eq_inv, one_div] using
    QOU.Core.BlochWignerArgumentAlgebra.tet_shape_prod (T.shape : ℂ) T.shape_ne_zero.isUnit T.one_sub_shape_ne_zero.isUnit

/-- Every edge parameter lies in the upper half plane: the upper half plane is
preserved by the two Möbius maps. -/
theorem param_im_pos : ∀ i, 0 < (T.param i).im
  | 0 => T.im_pos
  | 1 => (mobius_im_pos _ T.im_pos).1
  | 2 => (mobius_im_pos _ T.im_pos).2

/-! #### Relabelling

`z ↦ 1/(1−z)` does not change the tetrahedron — it changes which edge-pair is
called "first".  The edge parameters are cyclically permuted. -/

/-- `1/(1 − 1/(1−z)) = 1 − 1/z`: the second edge parameter of the rotated
tetrahedron is the third of the original.  The `ℂ` reading of
`QOU.Core.IdealTetrahedronShapeCycle.inverse_one_sub_inverse_one_sub`. -/
theorem shape_cycle₂ (hz0 : (T.shape : ℂ) ≠ 0) (h1z : (1:ℂ) - T.shape ≠ 0) :
    (1 : ℂ) / (1 - 1 / (1 - T.shape)) = 1 - 1 / T.shape := by
  simpa only [Ring.inverse_eq_inv, one_div] using
    QOU.Core.IdealTetrahedronShapeCycle.inverse_one_sub_inverse_one_sub
      hz0.isUnit h1z.isUnit

/-- `1 − 1/(1/(1−z)) = z`: the third edge parameter of the rotated tetrahedron is
the first of the original.

Needs **no** non-vanishing hypothesis: Lean's `1/0 = 0` makes both sides `1` in the
degenerate case `1 − z = 0`, so the identity holds unconditionally. -/
theorem shape_cycle₃ :
    (1 : ℂ) - 1 / (1 / (1 - T.shape)) = T.shape := by
  rw [one_div_one_div, sub_sub_cancel]

/-- The same tetrahedron, relabelled: shape `1/(1−z)`. -/
noncomputable def rotate : IdealTetrahedron :=
  ofIm (1 / (1 - T.shape)) (mobius_im_pos _ T.im_pos).1

@[simp] theorem rotate_shape : (T.rotate.shape : ℂ) = 1 / (1 - T.shape) := rfl

end IdealTetrahedron

/-! ### Ideal triangulations -/

/-- An **ideal triangulation** by `n` ideal tetrahedra.

Only the geometric data is carried here — the shapes.  The *combinatorial* data
(face pairings, edge classes) lives separately in `GluingData`, and the
condition it imposes is `SatisfiesEdgeEquations` below (the angle form is
`SatisfiesAngleEquations`, behind the transcendental boundary).  Neither certifies that
the triangulation is *of* a given manifold. -/
structure IdealTriangulation (n : ℕ) where
  /-- The tetrahedra. -/
  tet : Fin n → IdealTetrahedron

namespace IdealTriangulation

/-- A triangulation all of whose tetrahedra have the same shape. -/
def const (n : ℕ) (S : IdealTetrahedron) : IdealTriangulation n :=
  ⟨fun _ => S⟩

variable {n : ℕ}

/-- Relabel the `i`-th tetrahedron of a triangulation, leaving the others alone. -/
noncomputable def rotateAt (T : IdealTriangulation n) (i : Fin n) :
    IdealTriangulation n :=
  ⟨Function.update T.tet i (T.tet i).rotate⟩

@[simp] theorem rotateAt_tet_self (T : IdealTriangulation n) (i : Fin n) :
    (T.rotateAt i).tet i = (T.tet i).rotate := by
  simp [rotateAt]

@[simp] theorem rotateAt_tet_of_ne (T : IdealTriangulation n) {i j : Fin n} (h : j ≠ i) :
    (T.rotateAt i).tet j = T.tet j := by
  simp [rotateAt, Function.update_of_ne h]

end IdealTriangulation

variable {n e : ℕ}

/-- **The edge gluing equations**, in product form: around each edge class `k`, the
product of the edge parameters glued there, with multiplicity `G.exp k i j`, is `1`.
This constrains modulus *and* argument. -/
def SatisfiesEdgeEquations (T : IdealTriangulation n) (G : GluingData n e) : Prop :=
  ∀ k, (∏ i, ∏ j, (T.tet i).param j ^ G.exp k i j) = 1

/-- Every edge parameter is nonzero, so the products above are units. -/
theorem param_ne_zero (T : IdealTriangulation n) (i : Fin n) (j : Fin 3) :
    (T.tet i).param j ≠ 0 := by
  intro h
  have := (T.tet i).param_im_pos j
  rw [h] at this
  simp at this

end QOU.MathlibExt
