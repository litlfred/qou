import QOU.MassTheory.DiagramBlochClass

/-!
# The Bloch class of the Whitehead link from its braid word

`whitehead_diagramClass`: the twenty-five tiles of the closed braid `σ₁ σ₂⁻¹ σ₁ σ₂⁻²` have the class `-4 [i]`, over
every commutative ring with `i² + 1 = 0` in which `10` is a unit.

This is the class of four tetrahedra of the shape `i`, with the opposite orientation, as in the known ideal octahedron, which is not used in the computation. The proof
writes the difference as a sum of five-term relations and of the relations for `1/z` and `1 - z`, with integer
coefficients, so the equality is exact.
-/

set_option autoImplicit false

namespace QOU.Archimedean.DiagramBlochClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.PreBlochSymmetry
  MathlibExt.TileIntegral

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

private theorem whitehead_c0 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    crossingClass (whitehead 0) (whiteheadPoint i) = cls (-1) + cls (-4) + cls ((-25*i - 75) * c ^ 2) - cls ((25*i + 75) * c ^ 2) - cls (i + 3) := by
  refine crossingClass_eq (b := 1) (l := (-25) * c ^ 2) (r := -1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [whitehead_0, whiteheadPoint_1]; ring
  · simp only [whitehead_0, whiteheadPoint_0]; linear_combination (10*c + 1) * hc
  · simp only [whitehead_0, whiteheadPoint_3]; ring
  · simp only [whitehead_0, whiteheadPoint_3]; ring
  · simp only [whitehead_0, whiteheadPoint_0]; ring
  · simp only [whitehead_0, whiteheadPoint_1, whiteheadPoint_2]; ring
  · simp only [whitehead_0, whiteheadPoint_2]; ring
  · simp only [whitehead_0, whiteheadPoint_2]; ring

private theorem whitehead_c1 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    crossingClass (whitehead 1) (whiteheadPoint i) = cls (-2*i) + cls (i + 3) + cls ((25 - 25*i) * c ^ 2) - cls ((-5*i - 5) * c ^ 1) - cls ((10 - 5*i) * c ^ 1) := by
  refine crossingClass_eq (b := -1) (l := (i - 3) * c ^ 1) (r := (-5*i) * c ^ 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [whitehead_1, whiteheadPoint_3]; ring
  · simp only [whitehead_1, whiteheadPoint_2]; linear_combination (-c) * h + (1) * hc
  · simp only [whitehead_1, whiteheadPoint_6]; linear_combination (-10*c) * h + (1) * hc
  · simp only [whitehead_1, whiteheadPoint_6]; ring
  · simp only [whitehead_1, whiteheadPoint_2]; ring
  · simp only [whitehead_1, whiteheadPoint_3, whiteheadPoint_4]; linear_combination (10*i*c^2 - 25*c^2) * h
  · simp only [whitehead_1, whiteheadPoint_4]; linear_combination (2*c) * h
  · simp only [whitehead_1, whiteheadPoint_4]; linear_combination (-10*c) * h

private theorem whitehead_c2 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    crossingClass (whitehead 2) (whiteheadPoint i) = cls ((-5*i - 5) * c ^ 1) + cls ((12 - 4*i) * c ^ 1) + cls ((25 - 25*i) * c ^ 2) - cls ((-25) * c ^ 2) - cls ((2 - 4*i) * c ^ 1) := by
  refine crossingClass_eq (b := (i - 3) * c ^ 1) (l := (-25) * c ^ 2) (r := (2 - 4*i) * c ^ 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [whitehead_2, whiteheadPoint_2]; linear_combination (-c) * h + (1) * hc
  · simp only [whitehead_2, whiteheadPoint_0]; linear_combination (10*c + 1) * hc
  · simp only [whitehead_2, whiteheadPoint_4]; linear_combination (-8*c) * h + (1) * hc
  · simp only [whitehead_2, whiteheadPoint_4]; linear_combination (2*c) * h
  · simp only [whitehead_2, whiteheadPoint_0]; ring
  · simp only [whitehead_2, whiteheadPoint_1, whiteheadPoint_2]; linear_combination (-100*c^3) * h + (-25*i*c^2 + 25*c^2) * hc
  · simp only [whitehead_2, whiteheadPoint_1]; ring
  · simp only [whitehead_2, whiteheadPoint_1]; ring

private theorem whitehead_c3 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    crossingClass (whitehead 3) (whiteheadPoint i) = cls ((4*i + 8) * c ^ 1) + cls ((2 - 4*i) * c ^ 1) + cls (2 - i) - cls (2) - cls (-i) := by
  refine crossingClass_eq (b := (2 - 4*i) * c ^ 1) (l := 1) (r := (-5*i) * c ^ 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [whitehead_3, whiteheadPoint_4]; linear_combination (-8*c) * h + (1) * hc
  · simp only [whitehead_3, whiteheadPoint_1]; ring
  · simp only [whitehead_3, whiteheadPoint_6]; linear_combination (-10*c) * h + (1) * hc
  · simp only [whitehead_3, whiteheadPoint_6]; linear_combination (-8*c) * h
  · simp only [whitehead_3, whiteheadPoint_1]; ring
  · simp only [whitehead_3, whiteheadPoint_4, whiteheadPoint_5]; linear_combination (-20*c) * h + (2 - i) * hc
  · simp only [whitehead_3, whiteheadPoint_5]; ring
  · simp only [whitehead_3, whiteheadPoint_5]; linear_combination (-i) * hc

private theorem whitehead_c4 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    crossingClass (whitehead 4) (whiteheadPoint i) = cls (i) + cls ((5) * c ^ 1) + cls (i) - cls (-1) - cls ((5*i) * c ^ 1) := by
  refine crossingClass_eq (b := (5) * c ^ 1) (l := 1) (r := (-5*i) * c ^ 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [whitehead_4, whiteheadPoint_5]; linear_combination (1) * hc
  · simp only [whitehead_4, whiteheadPoint_1]; ring
  · simp only [whitehead_4, whiteheadPoint_6]; linear_combination (-10*c) * h + (1) * hc
  · simp only [whitehead_4, whiteheadPoint_6]; linear_combination (i) * hc
  · simp only [whitehead_4, whiteheadPoint_1]; ring
  · simp only [whitehead_4, whiteheadPoint_3, whiteheadPoint_5]; linear_combination (i) * hc
  · simp only [whitehead_4, whiteheadPoint_3]; ring
  · simp only [whitehead_4, whiteheadPoint_3]; ring

private theorem whitehead_f0 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-i) + cls (-1) + cls (i) = cls (i) + cls (-i) := by
  have e := five_term (x := -i) (y := i) (t := -1) (s := i)
    ⟨(unit_of (y := i) (by linear_combination (-1) * h)), (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)),
      (unit_of (y := -i) (by linear_combination (-1) * h)), (unit_of (y := (5*i + 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)), (unit_of (y := (5*i) * c ^ 1) (by linear_combination (-10*c) * h + (1) * hc))⟩
    (by ring) (by linear_combination (-1) * h)
  rwa [show (-1) * (i) = -i by ring] at e

private theorem whitehead_f1 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-i) + cls ((5*i) * c ^ 1) + cls (2*i + 2) = cls ((5) * c ^ 1) + cls (i - 1) := by
  have e := five_term (x := -i) (y := (5) * c ^ 1) (t := (5*i) * c ^ 1) (s := 2*i + 2)
    ⟨(unit_of (y := i) (by linear_combination (-1) * h)), (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)),
      (unit_of (y := 2) (by linear_combination (1) * hc)), (unit_of (y := 2) (by linear_combination (-1) * hc)), (unit_of (y := (8*i - 4) * c ^ 1) (by linear_combination (-8*c) * h + (-4*i*c + 2*c + 1) * hc))⟩
    (by linear_combination (-5*c) * h) (by linear_combination (-i - 1) * hc)
  rwa [show ((5*i) * c ^ 1) * (2*i + 2) = i - 1 by linear_combination (10*c) * h + (i - 1) * hc] at e

private theorem whitehead_f2 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-i) + cls (-i - 2) + cls ((5*i) * c ^ 1) = cls (2*i - 1) + cls ((5 - 10*i) * c ^ 1) := by
  have e := five_term (x := -i) (y := 2*i - 1) (t := -i - 2) (s := (5*i) * c ^ 1)
    ⟨(unit_of (y := i) (by linear_combination (-1) * h)), (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)),
      (unit_of (y := (-4*i - 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)), (unit_of (y := (25*i + 25) * c ^ 2) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc)), (unit_of (y := (3*i + 1) * c ^ 1) (by linear_combination (-9*c) * h + (1) * hc))⟩
    (by linear_combination (1) * h) (by linear_combination (-10*c) * h + (i + 1) * hc)
  rwa [show (-i - 2) * ((5*i) * c ^ 1) = (5 - 10*i) * c ^ 1 by linear_combination (-5*c) * h] at e

private theorem whitehead_f3 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (i) + cls (-i - 2) + cls ((-5*i - 5) * c ^ 1) = cls (1 - 2*i) + cls ((15*i + 5) * c ^ 1) := by
  have e := five_term (x := i) (y := 1 - 2*i) (t := -i - 2) (s := (-5*i - 5) * c ^ 1)
    ⟨(unit_of (y := -i) (by linear_combination (-1) * h)), (unit_of (y := (5*i + 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)),
      (unit_of (y := (4*i + 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)), (unit_of (y := (-5*i) * c ^ 1) (by linear_combination (-10*c) * h + (1) * hc)), (unit_of (y := (-3*i - 1) * c ^ 1) (by linear_combination (-9*c) * h + (1) * hc))⟩
    (by linear_combination (-1) * h) (by linear_combination (-10*c) * h + (1 - i) * hc)
  rwa [show (-i - 2) * ((-5*i - 5) * c ^ 1) = (15*i + 5) * c ^ 1 by linear_combination (5*c) * h] at e

private theorem whitehead_f4 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((-5*i - 5) * c ^ 1) + cls (-4) + cls ((5*i - 5) * c ^ 1) = cls (2*i + 2) + cls (2 - 2*i) := by
  have e := five_term (x := (-5*i - 5) * c ^ 1) (y := 2*i + 2) (t := -4) (s := (5*i - 5) * c ^ 1)
    ⟨(unit_of (y := i - 1) (by linear_combination (-5*c) * h + (1) * hc)), (unit_of (y := (6 - 2*i) * c ^ 1) (by linear_combination (-10*c^2) * h + (2*i*c + 4*c + 1) * hc)),
      (unit_of (y := (25 - 25*i) * c ^ 2) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc)), (unit_of (y := (4*i - 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)), (unit_of (y := (2*i - 2) * c ^ 1) (by linear_combination (-10*c^2 - 4*c) * h + (2*c + 1) * hc))⟩
    (by linear_combination (2*i + 2) * hc) (by linear_combination (-10*c) * h + (1) * hc)
  rwa [show (-4) * ((5*i - 5) * c ^ 1) = 2 - 2*i by linear_combination (2 - 2*i) * hc] at e

private theorem whitehead_f5 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-i - 1) + cls ((-25*i - 75) * c ^ 2) + cls (2*i) = cls ((10*i + 5) * c ^ 1) + cls ((5 - 15*i) * c ^ 1) := by
  have e := five_term (x := -i - 1) (y := (10*i + 5) * c ^ 1) (t := (-25*i - 75) * c ^ 2) (s := 2*i)
    ⟨(unit_of (y := (5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)), (unit_of (y := (4 - 2*i) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)),
      (unit_of (y := (4 - 8*i) * c ^ 1) (by linear_combination (-80*c^2) * h + (10*c + 1) * hc)), (unit_of (y := (8*i + 4) * c ^ 1) (by linear_combination (-80*c^2) * h + (-8*i*c + 6*c + 1) * hc)), (unit_of (y := (32*i - 24) * c ^ 2) (by linear_combination (-320*c^3 - 32*c^2) * h + (8*i*c^2 + 44*c^2 + 10*c + 1) * hc))⟩
    (by linear_combination (25*c^2) * h + (10*i*c + 5*c) * hc) (by linear_combination (-20*c) * h + (2 - i) * hc)
  rwa [show ((-25*i - 75) * c ^ 2) * (2*i) = (5 - 15*i) * c ^ 1 by linear_combination (-50*c^2) * h + (-15*i*c + 5*c) * hc] at e

private theorem whitehead_f6 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-2*i) + cls ((-25) * c ^ 2) + cls (2*i) = cls ((5*i) * c ^ 1) + cls ((-5*i) * c ^ 1) := by
  have e := five_term (x := -2*i) (y := (5*i) * c ^ 1) (t := (-25) * c ^ 2) (s := 2*i)
    ⟨(unit_of (y := (5*i) * c ^ 1) (by linear_combination (-10*c) * h + (1) * hc)), (unit_of (y := (2 - 4*i) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)),
      (unit_of (y := -2*i) (by linear_combination (-10*c) * h + (1) * hc)), (unit_of (y := (4*i + 8) * c ^ 1) (by linear_combination (-20*c^2) * h + (-4*i*c + 2*c + 1) * hc)), (unit_of (y := (4*i) * c ^ 1) (by linear_combination (-20*c^2 - 8*c) * h + (2*c + 1) * hc))⟩
    (by linear_combination (5*i*c) * hc) (by linear_combination (-10*c) * h + (1) * hc)
  rwa [show ((-25) * c ^ 2) * (2*i) = (-5*i) * c ^ 1 by linear_combination (-5*i*c) * hc] at e

private theorem whitehead_r0 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-1) + cls (2) = cls (-i - 2) + cls (i + 3) :=
  refl_eq (unit_of (y := -1) (by ring)) (unit_of (y := (5) * c ^ 1) (by linear_combination (1) * hc)) (unit_of (y := (2*i - 4) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := (3 - i) * c ^ 1) (by linear_combination (-c) * h + (1) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc))
    (by ring) (by ring)

private theorem whitehead_r1 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (2*i) + cls (1 - 2*i) = cls ((4*i + 8) * c ^ 1) + cls ((2 - 4*i) * c ^ 1) :=
  refl_eq (unit_of (y := (-5*i) * c ^ 1) (by linear_combination (-10*c) * h + (1) * hc)) (unit_of (y := (4*i + 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (10 - 5*i) * c ^ 1) (by linear_combination (-20*c^2) * h + (10*c + 1) * hc)) (unit_of (y := 2*i + 1) (by linear_combination (-8*c) * h + (-2*i) * hc)) (unit_of (y := (-50*i - 25) * c ^ 2) (by linear_combination (200*c^3 - 100*c^2) * h + (50*i*c^2 + 10*c + 1) * hc))
    (by ring) (by linear_combination (-1) * hc)

private theorem whitehead_r2 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (i - 1) + cls (2 - i) = cls ((5 - 10*i) * c ^ 1) + cls ((10*i + 5) * c ^ 1) :=
  refl_eq (unit_of (y := (-5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (2*i + 4) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := (8*i + 4) * c ^ 1) (by linear_combination (-80*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (4 - 8*i) * c ^ 1) (by linear_combination (-80*c^2) * h + (8*i*c + 6*c + 1) * hc)) (unit_of (y := (-32*i - 24) * c ^ 2) (by linear_combination (-320*c^3 - 32*c^2) * h + (-8*i*c^2 + 44*c^2 + 10*c + 1) * hc))
    (by ring) (by linear_combination (-1) * hc)

private theorem whitehead_r3 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((5) * c ^ 1) + cls ((5) * c ^ 1) = cls (-2*i - 1) + cls (2*i + 2) :=
  refl_eq (unit_of (y := 2) (by linear_combination (1) * hc)) (unit_of (y := 2) (by linear_combination (-1) * hc)) (unit_of (y := (4*i - 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (25 - 25*i) * c ^ 2) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (24 - 32*i) * c ^ 2) (by linear_combination (-64*c^2) * h + (-16*i*c^2 + 12*c^2 + 10*c + 1) * hc))
    (by linear_combination (-1) * hc) (by ring)

private theorem whitehead_r4 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-i - 2) + cls (i + 3) = cls (2*i - 1) + cls (2 - 2*i) :=
  refl_eq (unit_of (y := (2*i - 4) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := (3 - i) * c ^ 1) (by linear_combination (-c) * h + (1) * hc)) (unit_of (y := (-4*i - 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (25*i + 25) * c ^ 2) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (3*i - 1) * c ^ 1) (by linear_combination (-9*c) * h + (1) * hc))
    (by ring) (by ring)

private theorem whitehead_r5 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((5 - 15*i) * c ^ 1) + cls ((15*i + 5) * c ^ 1) = cls ((25*i + 75) * c ^ 2) + cls ((25 - 25*i) * c ^ 2) :=
  refl_eq (unit_of (y := (6*i + 2) * c ^ 1) (by linear_combination (-90*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (2 - 6*i) * c ^ 1) (by linear_combination (-90*c^2) * h + (6*i*c + 8*c + 1) * hc)) (unit_of (y := (12 - 4*i) * c ^ 1) (by linear_combination (-100*c^3) * h + (100*c^2 + 10*c + 1) * hc)) (unit_of (y := 2*i + 2) (by linear_combination (-50*c^2) * h + (-20*i*c - 2*i - 10*c - 1) * hc)) (unit_of (y := (56*i - 8) * c ^ 2) (by linear_combination (-1400*c^4 - 840*c^3) * h + (-400*i*c^3 + 200*c^3 + 100*c^2 + 10*c + 1) * hc))
    (by linear_combination (-1) * hc) (by linear_combination (-10*c - 1) * hc)

private theorem whitehead_r6 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((2 - 4*i) * c ^ 1) + cls ((4*i + 8) * c ^ 1) = cls ((4*i - 2) * c ^ 1) + cls ((12 - 4*i) * c ^ 1) :=
  refl_eq (unit_of (y := 2*i + 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (10 - 5*i) * c ^ 1) (by linear_combination (-20*c^2) * h + (5*i*c + 1) * hc)) (unit_of (y := -2*i - 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (25*i + 75) * c ^ 2) (by linear_combination (-100*c^3) * h + (-25*i*c^2 + 25*c^2 + 10*c + 1) * hc)) (unit_of (y := (10*i + 5) * c ^ 1) (by linear_combination (-80*c^2) * h + (10*c + 1) * hc))
    (by linear_combination (-1) * hc) (by linear_combination (-1) * hc)

private theorem whitehead_m0 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (i) + cls (-i) + (cls ((25 - 25*i) * c ^ 2) + cls (2*i + 2)) = cls ((25*i + 25) * c ^ 2) + cls (2 - 2*i) :=
  inv_mul (by linear_combination (-1) * h) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc)
    (unit_of (y := (5*i + 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (12 - 4*i) * c ^ 1) (by linear_combination (-100*c^3) * h + (40*i*c^2 + 4*i*c - 20*c^2 - 2*c + 1) * hc)) (unit_of (y := (4*i + 12) * c ^ 1) (by linear_combination (100*i*c^3 + 200*c^3) * h + (-40*i*c^2 - 4*i*c - 20*c^2 - 2*c + 1) * hc))
    (by linear_combination (-25*c^2) * h) (by linear_combination (-2) * h)

private theorem whitehead_m1 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((-5*i) * c ^ 1) + cls (2*i) + (cls ((5*i - 5) * c ^ 1) + cls (-i - 1)) = cls ((25*i + 25) * c ^ 2) + cls (2 - 2*i) :=
  inv_mul (by linear_combination (-10*c) * h + (1) * hc) (by linear_combination (-5*c) * h + (1) * hc)
    (unit_of (y := (8 - 4*i) * c ^ 1) (by linear_combination (-20*c^2) * h + (4*i*c + 2*c + 1) * hc)) (unit_of (y := (2*i + 6) * c ^ 1) (by linear_combination (-10*c^2) * h + (-2*i*c + 4*c + 1) * hc)) (unit_of (y := (4*i + 12) * c ^ 1) (by linear_combination (100*i*c^3 + 200*c^3) * h + (-40*i*c^2 - 4*i*c - 20*c^2 - 2*c + 1) * hc))
    (by linear_combination (-25*c^2) * h) (by linear_combination (-2) * h)

private theorem whitehead_m2 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-2*i - 1) + cls ((4*i - 2) * c ^ 1) + (cls ((5*i + 5) * c ^ 1) + cls (1 - i)) = cls ((5 - 15*i) * c ^ 1) + cls ((6*i + 2) * c ^ 1) :=
  inv_mul (by linear_combination (-8*c) * h + (1) * hc) (by linear_combination (-5*c) * h + (1) * hc)
    (unit_of (y := (25 - 25*i) * c ^ 2) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc)) (unit_of (y := i + 1) (by linear_combination (-5*c) * h + (-i) * hc)) (unit_of (y := (2 - 6*i) * c ^ 1) (by linear_combination (-60*i*c^2 - 70*c^2) * h + (6*i*c + 8*c + 1) * hc))
    (by linear_combination (-10*c) * h) (by linear_combination (-4*c) * h)

private theorem whitehead_m3 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((5*i + 5) * c ^ 1) + cls (1 - i) + (cls ((4*i + 8) * c ^ 1) + cls ((10 - 5*i) * c ^ 1)) = cls ((6*i + 2) * c ^ 1) + cls ((5 - 15*i) * c ^ 1) :=
  inv_mul (by linear_combination (-5*c) * h + (1) * hc) (by linear_combination (-20*c^2) * h + (10*c + 1) * hc)
    (unit_of (y := i + 1) (by linear_combination (-5*c) * h + (-i) * hc)) (unit_of (y := 2*i + 1) (by linear_combination (-8*c) * h + (-2*i) * hc)) (unit_of (y := (6*i + 8) * c ^ 1) (by linear_combination (-120*i*c^3 - 520*c^3) * h + (-60*i*c^2 - 6*i*c + 20*c^2 + 2*c + 1) * hc))
    (by linear_combination (20*c^2) * h + (6*i*c + 2*c) * hc) (by linear_combination (5*c) * h)

/-- **The class of the diagram**: the class of the twenty-five tiles is `-4 [i]`, if `10` is a unit. -/
theorem whitehead_diagramClass {i : F} (h : i ^ 2 + 1 = 0) (hu : IsUnit (10 : F)) :
    diagramClass whitehead (whiteheadPoint i) = -((4 : ℕ) • cls i) := by
  obtain ⟨c, hc0⟩ := hu.exists_right_inv
  have hc : 10 * c - 1 = 0 := by linear_combination hc0
  have hs : diagramClass whitehead (whiteheadPoint i) =
      crossingClass (whitehead 0) (whiteheadPoint i) - crossingClass (whitehead 1) (whiteheadPoint i) + crossingClass (whitehead 2) (whiteheadPoint i) - crossingClass (whitehead 3) (whiteheadPoint i) - crossingClass (whitehead 4) (whiteheadPoint i) := by
    simp only [diagramClass, Fin.sum_univ_succ, Fin.sum_univ_zero]
    simp [whitehead_0, whitehead_1, whitehead_2, whitehead_3, whitehead_4, sub_eq_add_neg, add_assoc]
  rw [hs, whitehead_c0 h hc, whitehead_c1 h hc, whitehead_c2 h hc, whitehead_c3 h hc, whitehead_c4 h hc]
  linear_combination (norm := module) (1 : ℤ) • whitehead_f0 h hc + (-1 : ℤ) • whitehead_f1 h hc + (1 : ℤ) • whitehead_f2 h hc +
    (1 : ℤ) • whitehead_f3 h hc + (1 : ℤ) • whitehead_f4 h hc + (1 : ℤ) • whitehead_f5 h hc +
    (-1 : ℤ) • whitehead_f6 h hc + (1 : ℤ) • whitehead_r0 h hc + (1 : ℤ) • whitehead_r1 h hc +
    (-1 : ℤ) • whitehead_r2 h hc + (-1 : ℤ) • whitehead_r3 h hc + (-1 : ℤ) • whitehead_r4 h hc +
    (1 : ℤ) • whitehead_r5 h hc + (-1 : ℤ) • whitehead_r6 h hc + (1 : ℤ) • whitehead_m0 h hc +
    (-1 : ℤ) • whitehead_m1 h hc + (-1 : ℤ) • whitehead_m2 h hc + (1 : ℤ) • whitehead_m3 h hc

end

end QOU.Archimedean.DiagramBlochClass
