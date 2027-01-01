import QOU.MassTheory.DiagramBlochClass

/-!
# The Bloch class of the Whitehead link from its braid word

`whitehead_diagramClass`: the twenty-five tiles of the closed braid `σ₁ σ₂⁻¹ σ₁ σ₂⁻²` have the class `-4 [i]`, up to `4`, over
every commutative ring with `i² + 1 = 0` in which `10` is a unit.

This is the class of four tetrahedra of the shape `i`, as in the known ideal octahedron, which is not used in the computation. The proof
writes the difference as a sum of five-term relations and of the relations for `1/z` and `1 - z`.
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
  · simp only [whitehead_0, whiteheadPoint_0]; linear_combination (0) * h + (10*c + 1) * hc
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
  · simp only [whitehead_1, whiteheadPoint_3, whiteheadPoint_4]; linear_combination (10*i*c^2 - 25*c^2) * h + (0) * hc
  · simp only [whitehead_1, whiteheadPoint_4]; linear_combination (2*c) * h + (0) * hc
  · simp only [whitehead_1, whiteheadPoint_4]; linear_combination (-10*c) * h + (0) * hc

private theorem whitehead_c2 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    crossingClass (whitehead 2) (whiteheadPoint i) = cls ((-5*i - 5) * c ^ 1) + cls ((12 - 4*i) * c ^ 1) + cls ((25 - 25*i) * c ^ 2) - cls ((-25) * c ^ 2) - cls ((2 - 4*i) * c ^ 1) := by
  refine crossingClass_eq (b := (i - 3) * c ^ 1) (l := (-25) * c ^ 2) (r := (2 - 4*i) * c ^ 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [whitehead_2, whiteheadPoint_2]; linear_combination (-c) * h + (1) * hc
  · simp only [whitehead_2, whiteheadPoint_0]; linear_combination (0) * h + (10*c + 1) * hc
  · simp only [whitehead_2, whiteheadPoint_4]; linear_combination (-8*c) * h + (1) * hc
  · simp only [whitehead_2, whiteheadPoint_4]; linear_combination (2*c) * h + (0) * hc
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
  · simp only [whitehead_3, whiteheadPoint_6]; linear_combination (-8*c) * h + (0) * hc
  · simp only [whitehead_3, whiteheadPoint_1]; ring
  · simp only [whitehead_3, whiteheadPoint_4, whiteheadPoint_5]; linear_combination (-20*c) * h + (2 - i) * hc
  · simp only [whitehead_3, whiteheadPoint_5]; ring
  · simp only [whitehead_3, whiteheadPoint_5]; linear_combination (0) * h + (-i) * hc

private theorem whitehead_c4 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    crossingClass (whitehead 4) (whiteheadPoint i) = cls (i) + cls ((5) * c ^ 1) + cls (i) - cls (-1) - cls ((5*i) * c ^ 1) := by
  refine crossingClass_eq (b := (5) * c ^ 1) (l := 1) (r := (-5*i) * c ^ 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [whitehead_4, whiteheadPoint_5]; linear_combination (0) * h + (1) * hc
  · simp only [whitehead_4, whiteheadPoint_1]; ring
  · simp only [whitehead_4, whiteheadPoint_6]; linear_combination (-10*c) * h + (1) * hc
  · simp only [whitehead_4, whiteheadPoint_6]; linear_combination (0) * h + (i) * hc
  · simp only [whitehead_4, whiteheadPoint_1]; ring
  · simp only [whitehead_4, whiteheadPoint_3, whiteheadPoint_5]; linear_combination (0) * h + (i) * hc
  · simp only [whitehead_4, whiteheadPoint_3]; ring
  · simp only [whitehead_4, whiteheadPoint_3]; ring

private theorem whitehead_f0 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((8) * c ^ 1) + cls ((i + 7) * c ^ 1) + cls ((8*i + 44) * c ^ 2) = cls ((8*i + 56) * c ^ 2) + cls ((i + 3) * c ^ 1) := by
  have e := five_term (x := (8) * c ^ 1) (y := (8*i + 56) * c ^ 2) (t := (i + 7) * c ^ 1) (s := (8*i + 44) * c ^ 2)
    ⟨(unit_of (y := (125) * c ^ 2) (by linear_combination (0) * h + (100*c^2 + 10*c + 1) * hc)), (unit_of (y := 5) (by linear_combination (0) * h + (-4) * hc)),
      (unit_of (y := (175 - 25*i) * c ^ 2) (by linear_combination (-200*c^4) * h + (1000*c^3 + 100*c^2 + 10*c + 1) * hc)), (unit_of (y := (4*i + 22) * c ^ 1) (by linear_combination (-32*c^3) * h + (-40*i*c^2 - 4*i*c - 120*c^2 - 12*c + 1) * hc)), (unit_of (y := (125*i + 375) * c ^ 2) (by linear_combination (-1000*c^4) * h + (-1000*i*c^3 - 2000*c^3 + 100*c^2 + 10*c + 1) * hc))⟩
    (by ring) (by linear_combination (-64*c^4) * h + (-80*i*c^3 - 8*i*c^2 - 240*c^3 - 24*c^2 + 2*c + 1) * hc)
  rwa [show ((i + 7) * c ^ 1) * ((8*i + 44) * c ^ 2) = (i + 3) * c ^ 1 by linear_combination (8*c^3) * h + (10*i*c^2 + i*c + 30*c^2 + 3*c) * hc] at e

private theorem whitehead_f1 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((8) * c ^ 1) + cls ((25*i + 75) * c ^ 2) + cls ((2*i + 4) * c ^ 1) = cls ((2*i + 6) * c ^ 1) + cls ((25*i + 25) * c ^ 2) := by
  have e := five_term (x := (8) * c ^ 1) (y := (2*i + 6) * c ^ 1) (t := (25*i + 75) * c ^ 2) (s := (2*i + 4) * c ^ 1)
    ⟨(unit_of (y := (125) * c ^ 2) (by linear_combination (0) * h + (100*c^2 + 10*c + 1) * hc)), (unit_of (y := 5) (by linear_combination (0) * h + (-4) * hc)),
      (unit_of (y := (15 - 5*i) * c ^ 1) (by linear_combination (-10*c^2) * h + (10*c + 1) * hc)), (unit_of (y := i + 2) (by linear_combination (-2*c) * h + (-i - 1) * hc)), (unit_of (y := (25*i + 25) * c ^ 1) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc))⟩
    (by linear_combination (0) * h + (20*i*c^2 + 2*i*c + 60*c^2 + 6*c) * hc) (by linear_combination (-4*c^2) * h + (-2*i*c - 2*c + 1) * hc)
  rwa [show ((25*i + 75) * c ^ 2) * ((2*i + 4) * c ^ 1) = (25*i + 25) * c ^ 2 by linear_combination (50*c^3) * h + (25*i*c^2 + 25*c^2) * hc] at e

private theorem whitehead_f2 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((4 - 8*i) * c ^ 1) + cls ((5*i) * c ^ 1) + cls ((15*i + 5) * c ^ 1) = cls ((2*i + 4) * c ^ 1) + cls ((25*i - 75) * c ^ 2) := by
  have e := five_term (x := (4 - 8*i) * c ^ 1) (y := (2*i + 4) * c ^ 1) (t := (5*i) * c ^ 1) (s := (15*i + 5) * c ^ 1)
    ⟨(unit_of (y := (10*i + 5) * c ^ 1) (by linear_combination (-80*c^2) * h + (10*c + 1) * hc)), (unit_of (y := (6 - 8*i) * c ^ 1) (by linear_combination (-64*c^2) * h + (8*i*c + 4*c + 1) * hc)),
      (unit_of (y := 2 - i) (by linear_combination (-2*c) * h + (1) * hc)), (unit_of (y := (5*i + 15) * c ^ 1) (by linear_combination (-10*c^2) * h + (-5*i*c - 5*c + 1) * hc)), (unit_of (y := i) (by linear_combination (-10*c) * h + (1) * hc))⟩
    (by linear_combination (-40*c^2) * h + (2*i*c + 4*c) * hc) (by linear_combination (-30*c^2) * h + (-7*i*c + c + 1) * hc)
  rwa [show ((5*i) * c ^ 1) * ((15*i + 5) * c ^ 1) = (25*i - 75) * c ^ 2 by linear_combination (75*c^2) * h + (0) * hc] at e

private theorem whitehead_f3 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((4 - 8*i) * c ^ 1) + cls ((25*i + 25) * c ^ 2) + cls (i + 1) = cls ((3 - i) * c ^ 1) + cls ((5*i) * c ^ 1) := by
  have e := five_term (x := (4 - 8*i) * c ^ 1) (y := (3 - i) * c ^ 1) (t := (25*i + 25) * c ^ 2) (s := i + 1)
    ⟨(unit_of (y := (10*i + 5) * c ^ 1) (by linear_combination (-80*c^2) * h + (10*c + 1) * hc)), (unit_of (y := (6 - 8*i) * c ^ 1) (by linear_combination (-64*c^2) * h + (8*i*c + 4*c + 1) * hc)),
      (unit_of (y := i + 3) (by linear_combination (-c) * h + (1) * hc)), (unit_of (y := (14 - 2*i) * c ^ 1) (by linear_combination (-2*c^2) * h + (2*i*c - 4*c + 1) * hc)), (unit_of (y := (14*i + 2) * c ^ 1) (by linear_combination (-98*c^2) * h + (10*c + 1) * hc))⟩
    (by linear_combination (-200*c^3) * h + (-10*i*c^2 - i*c + 30*c^2 + 3*c) * hc) (by linear_combination (c) * h + (-i) * hc)
  rwa [show ((25*i + 25) * c ^ 2) * (i + 1) = (5*i) * c ^ 1 by linear_combination (25*c^2) * h + (5*i*c) * hc] at e

private theorem whitehead_f4 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((2*i + 4) * c ^ 1) + cls (-i - 2) + cls ((25 - 25*i) * c ^ 2) = cls ((-8*i - 6) * c ^ 1) + cls ((25*i - 75) * c ^ 2) := by
  have e := five_term (x := (2*i + 4) * c ^ 1) (y := (-8*i - 6) * c ^ 1) (t := -i - 2) (s := (25 - 25*i) * c ^ 2)
    ⟨(unit_of (y := 2 - i) (by linear_combination (-2*c) * h + (1) * hc)), (unit_of (y := (5*i + 15) * c ^ 1) (by linear_combination (-10*c^2) * h + (-5*i*c - 5*c + 1) * hc)),
      (unit_of (y := (8*i - 6) * c ^ 1) (by linear_combination (-64*c^2) * h + (10*c + 1) * hc)), (unit_of (y := (50 - 25*i) * c ^ 2) (by linear_combination (-200*c^3) * h + (25*i*c^2 + 50*c^2 + 10*c + 1) * hc)), (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc))⟩
    (by linear_combination (-2*c) * h + (0) * hc) (by linear_combination (-200*c^3) * h + (5*i*c^2 - 2*i*c + 35*c^2 + 6*c + 1) * hc)
  rwa [show (-i - 2) * ((25 - 25*i) * c ^ 2) = (25*i - 75) * c ^ 2 by linear_combination (25*c^2) * h + (0) * hc] at e

private theorem whitehead_f5 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((-8*i - 6) * c ^ 1) + cls ((6*i + 8) * c ^ 1) + cls ((12 - 4*i) * c ^ 1) = cls (-i) + cls ((4*i + 12) * c ^ 1) := by
  have e := five_term (x := (-8*i - 6) * c ^ 1) (y := -i) (t := (6*i + 8) * c ^ 1) (s := (12 - 4*i) * c ^ 1)
    ⟨(unit_of (y := (8*i - 6) * c ^ 1) (by linear_combination (-64*c^2) * h + (10*c + 1) * hc)), (unit_of (y := (50 - 25*i) * c ^ 2) (by linear_combination (-200*c^3) * h + (25*i*c^2 + 50*c^2 + 10*c + 1) * hc)),
      (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)), (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)), (unit_of (y := (-5*i - 15) * c ^ 1) (by linear_combination (40*c^2 - 5*c) * h + (15*i*c + 5*c + 1) * hc))⟩
    (by linear_combination (-48*c^2) * h + (-10*i*c - i) * hc) (by linear_combination (-4*c) * h + (1) * hc)
  rwa [show ((6*i + 8) * c ^ 1) * ((12 - 4*i) * c ^ 1) = (4*i + 12) * c ^ 1 by linear_combination (-24*c^2) * h + (4*i*c + 12*c) * hc] at e

private theorem whitehead_f6 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (3 - i) + cls ((5*i) * c ^ 1) + cls (-i - 1) = cls ((15*i + 5) * c ^ 1) + cls ((5 - 5*i) * c ^ 1) := by
  have e := five_term (x := 3 - i) (y := (15*i + 5) * c ^ 1) (t := (5*i) * c ^ 1) (s := -i - 1)
    ⟨(unit_of (y := (i + 3) * c ^ 1) (by linear_combination (-c) * h + (1) * hc)), (unit_of (y := (-2*i - 4) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)),
      (unit_of (y := (2 - 6*i) * c ^ 1) (by linear_combination (-90*c^2) * h + (10*c + 1) * hc)), (unit_of (y := (6*i + 2) * c ^ 1) (by linear_combination (-90*c^2) * h + (-6*i*c + 8*c + 1) * hc)), (unit_of (y := (2*i + 2) * c ^ 1) (by linear_combination (-30*c^2 - 2*c) * h + (-4*i*c + 2*c + 1) * hc))⟩
    (by linear_combination (-5*c) * h + (0) * hc) (by linear_combination (15*c) * h + (2*i - 1) * hc)
  rwa [show ((5*i) * c ^ 1) * (-i - 1) = (5 - 5*i) * c ^ 1 by linear_combination (-5*c) * h + (0) * hc] at e

private theorem whitehead_i0 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls (-4) + cls ((-25) * c ^ 2)) = 0 :=
  inv_two (a := -i - 1) (unit_of (y := (5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (4 - 2*i) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (by linear_combination (0) * h + (10*c + 1) * hc)
    (unit_of (y := (2) * c ^ 1) (by linear_combination (0) * h + (1) * hc)) (unit_of (y := (16*i - 12) * c ^ 2) (by linear_combination (-64*c^2) * h + (10*c + 1) * hc))

private theorem whitehead_i1 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((8) * c ^ 1) + cls ((125) * c ^ 2)) = 0 :=
  inv_two (a := (10 - 5*i) * c ^ 1) (unit_of (y := (4*i + 8) * c ^ 1) (by linear_combination (-20*c^2) * h + (10*c + 1) * hc)) (unit_of (y := -2*i) (by linear_combination (-10*c) * h + (2*i + 1) * hc)) (by linear_combination (0) * h + (100*c^2 + 10*c + 1) * hc)
    (unit_of (y := 5) (by linear_combination (0) * h + (-4) * hc)) (unit_of (y := 1 - 2*i) (by linear_combination (-80*c^2) * h + (20*i*c + 2*i) * hc))

private theorem whitehead_i2 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((3 - i) * c ^ 1) + cls (i + 3)) = 0 :=
  inv_two (a := -i - 1) (unit_of (y := (5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (4 - 2*i) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (by linear_combination (-c) * h + (1) * hc)
    (unit_of (y := (14 - 2*i) * c ^ 1) (by linear_combination (-2*c^2) * h + (2*i*c - 4*c + 1) * hc)) (unit_of (y := (7 - i) * c ^ 1) (by linear_combination (i*c^2 - 9*c^2) * h + (i*c + 3*c + 1) * hc))

private theorem whitehead_i3 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((2*i + 6) * c ^ 1) + cls ((15 - 5*i) * c ^ 1)) = 0 :=
  inv_two (a := -i) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (-10*c^2) * h + (10*c + 1) * hc)
    (unit_of (y := i + 2) (by linear_combination (-2*c) * h + (-i - 1) * hc)) (unit_of (y := (8 - 6*i) * c ^ 1) (by linear_combination (-12*i*c^2 - 20*c^2) * h + (6*i*c + 2*c + 1) * hc))

private theorem whitehead_i4 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls (-i - 1) + cls ((5*i - 5) * c ^ 1)) = 0 :=
  inv_two (a := -i) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (-5*c) * h + (1) * hc)
    (unit_of (y := (4 - 2*i) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := (2*i + 4) * c ^ 1) (by linear_combination (-2*i*c - 6*c) * h + (1) * hc))

private theorem whitehead_i5 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((5) * c ^ 1) + cls (2)) = 0 :=
  inv_two (a := -i) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (0) * h + (1) * hc)
    (unit_of (y := 2) (by linear_combination (0) * h + (-1) * hc)) (unit_of (y := (8 - 4*i) * c ^ 1) (by linear_combination (-20*c^2) * h + (4*i*c + 2*c + 1) * hc))

private theorem whitehead_i6 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((8*i + 44) * c ^ 2) + cls ((22 - 4*i) * c ^ 1)) = 0 :=
  inv_two (a := 2) (unit_of (y := (5) * c ^ 1) (by linear_combination (0) * h + (1) * hc)) (unit_of (y := -1) (by ring)) (by linear_combination (-32*c^3) * h + (100*c^2 + 10*c + 1) * hc)
    (unit_of (y := (25*i + 175) * c ^ 2) (by linear_combination (-200*c^4) * h + (-250*i*c^3 - 25*i*c^2 - 750*c^3 - 75*c^2 + 10*c + 1) * hc)) (unit_of (y := 4*i + 3) (by linear_combination (-64*c^2) * h + (-40*i*c - 4*i - 20*c - 2) * hc))

private theorem whitehead_i7 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((4*i - 12) * c ^ 1) + cls ((-25*i - 75) * c ^ 2)) = 0 :=
  inv_two (a := -1) (unit_of (y := -1) (by ring)) (unit_of (y := (5) * c ^ 1) (by linear_combination (0) * h + (1) * hc)) (by linear_combination (-100*c^3) * h + (100*c^2 + 10*c + 1) * hc)
    (unit_of (y := (8*i + 44) * c ^ 2) (by linear_combination (-32*c^3) * h + (-8*i*c^2 + 56*c^2 + 10*c + 1) * hc)) (unit_of (y := -2*i - 1) (by linear_combination (-8*c) * h + (2*i + 2) * hc))

private theorem whitehead_i8 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((8*i + 56) * c ^ 2) + cls ((175 - 25*i) * c ^ 2)) = 0 :=
  inv_two (a := 2) (unit_of (y := (5) * c ^ 1) (by linear_combination (0) * h + (1) * hc)) (unit_of (y := -1) (by ring)) (by linear_combination (-200*c^4) * h + (1000*c^3 + 100*c^2 + 10*c + 1) * hc)
    (unit_of (y := (4*i + 22) * c ^ 1) (by linear_combination (-32*c^3) * h + (-40*i*c^2 - 4*i*c - 120*c^2 - 12*c + 1) * hc)) (unit_of (y := 4*i - 3) (by linear_combination (-64*c^2) * h + (-40*i*c - 4*i + 40*c + 4) * hc))

private theorem whitehead_i9 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((2*i + 4) * c ^ 1) + cls (2 - i)) = 0 :=
  inv_two (a := -i) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (-2*c) * h + (1) * hc)
    (unit_of (y := (5*i + 15) * c ^ 1) (by linear_combination (-10*c^2) * h + (-5*i*c - 5*c + 1) * hc)) (unit_of (y := (10 - 5*i) * c ^ 1) (by linear_combination (-10*i*c^2) * h + (5*i*c + 1) * hc))

private theorem whitehead_i10 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls (i - 1) + cls ((-5*i - 5) * c ^ 1)) = 0 :=
  inv_two (a := -i) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (-5*c) * h + (1) * hc)
    (unit_of (y := (2*i + 4) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := i) (by linear_combination (i - 1) * h + (0) * hc))

private theorem whitehead_i11 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls (-2*i) + cls ((5*i) * c ^ 1)) = 0 :=
  inv_two (a := -1) (unit_of (y := -1) (by ring)) (unit_of (y := (5) * c ^ 1) (by linear_combination (0) * h + (1) * hc)) (by linear_combination (-10*c) * h + (1) * hc)
    (unit_of (y := (2 - 4*i) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (4*i + 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc))

private theorem whitehead_i12 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((4*i + 8) * c ^ 1) + cls ((10 - 5*i) * c ^ 1)) = 0 :=
  inv_two (a := -i) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (-20*c^2) * h + (10*c + 1) * hc)
    (unit_of (y := 2*i + 1) (by linear_combination (-8*c) * h + (-2*i) * hc)) (unit_of (y := (6 - 8*i) * c ^ 1) (by linear_combination (-32*i*c^2 - 40*c^2) * h + (8*i*c + 4*c + 1) * hc))

private theorem whitehead_i13 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls (-i) + cls (i)) = 0 :=
  inv_two (a := -i) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (-1) * h + (0) * hc)
    (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc))

private theorem whitehead_i14 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((5 - 5*i) * c ^ 1) + cls (i + 1)) = 0 :=
  inv_two (a := -i) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (-5*c) * h + (1) * hc)
    (unit_of (y := 1 - i) (by linear_combination (-5*c) * h + (i) * hc)) (unit_of (y := (6 - 2*i) * c ^ 1) (by linear_combination (10*i*c^2 - 40*c^2) * h + (2*i*c + 4*c + 1) * hc))

private theorem whitehead_i15 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((25*i + 75) * c ^ 2) + cls ((12 - 4*i) * c ^ 1)) = 0 :=
  inv_two (a := -1) (unit_of (y := -1) (by ring)) (unit_of (y := (5) * c ^ 1) (by linear_combination (0) * h + (1) * hc)) (by linear_combination (-100*c^3) * h + (100*c^2 + 10*c + 1) * hc)
    (unit_of (y := 2*i + 2) (by linear_combination (-50*c^2) * h + (-20*i*c - 2*i - 10*c - 1) * hc)) (unit_of (y := (56 - 8*i) * c ^ 2) (by linear_combination (-200*c^4) * h + (80*i*c^3 + 8*i*c^2 + 440*c^3 + 44*c^2 + 10*c + 1) * hc))

private theorem whitehead_i16 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((75 - 25*i) * c ^ 2) + cls ((4*i + 12) * c ^ 1)) = 0 :=
  inv_two (a := -1) (unit_of (y := -1) (by ring)) (unit_of (y := (5) * c ^ 1) (by linear_combination (0) * h + (1) * hc)) (by linear_combination (-100*c^3) * h + (100*c^2 + 10*c + 1) * hc)
    (unit_of (y := 2 - 2*i) (by linear_combination (-50*c^2) * h + (20*i*c + 2*i - 10*c - 1) * hc)) (unit_of (y := (8*i + 56) * c ^ 2) (by linear_combination (-200*c^4) * h + (-80*i*c^3 - 8*i*c^2 + 440*c^3 + 44*c^2 + 10*c + 1) * hc))

private theorem whitehead_i17 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((i + 3) * c ^ 1) + cls (3 - i)) = 0 :=
  inv_two (a := -i - 1) (unit_of (y := (5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (4 - 2*i) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (by linear_combination (-c) * h + (1) * hc)
    (unit_of (y := (2*i + 14) * c ^ 1) (by linear_combination (-2*c^2) * h + (-2*i*c - 4*c + 1) * hc)) (unit_of (y := (75 - 25*i) * c ^ 2) (by linear_combination (-25*i*c^3 - 25*c^3) * h + (25*i*c^2 + 25*c^2 + 10*c + 1) * hc))

private theorem whitehead_i18 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (2 : ℕ) • (cls ((2 - 6*i) * c ^ 1) + cls ((15*i + 5) * c ^ 1)) = 0 :=
  inv_two (a := i) (unit_of (y := -i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5*i + 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (by linear_combination (-90*c^2) * h + (10*c + 1) * hc)
    (unit_of (y := (8 - 6*i) * c ^ 1) (by linear_combination (-36*c^2) * h + (6*i*c + 2*c + 1) * hc)) (unit_of (y := i + 2) (by linear_combination (6*i*c + 10*c) * h + (-i - 1) * hc))

private theorem whitehead_r0 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((-25) * c ^ 2) + cls ((125) * c ^ 2) = cls ((5 - 10*i) * c ^ 1) + cls ((10*i + 5) * c ^ 1) :=
  refl_eq (unit_of (y := -4) (by linear_combination (0) * h + (10*c + 1) * hc)) (unit_of (y := (8) * c ^ 1) (by linear_combination (0) * h + (20*c^2 + 2*c + 1) * hc)) (unit_of (y := (8*i + 4) * c ^ 1) (by linear_combination (-80*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (4 - 8*i) * c ^ 1) (by linear_combination (-80*c^2) * h + (8*i*c + 6*c + 1) * hc)) (unit_of (y := (-64*i - 48) * c ^ 2) (by linear_combination (-640*c^3) * h + (160*i*c^3 + 120*c^3 + 100*c^2 + 10*c + 1) * hc))
    (by linear_combination (0) * h + (-10*c - 1) * hc) (by linear_combination (0) * h + (-1) * hc)

private theorem whitehead_r1 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((5 - 10*i) * c ^ 1) + cls ((10*i + 5) * c ^ 1) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := (8*i + 4) * c ^ 1) (by linear_combination (-80*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (4 - 8*i) * c ^ 1) (by linear_combination (-80*c^2) * h + (8*i*c + 6*c + 1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := 2) (by linear_combination (0) * h + (1 - 2*i) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem whitehead_r2 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-i - 2) + cls (i + 3) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := (2*i - 4) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := (3 - i) * c ^ 1) (by linear_combination (-c) * h + (1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (-5) * c ^ 1) (by linear_combination (0) * h + (1) * hc))
    (by ring) (by ring)

private theorem whitehead_r3 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((3 - i) * c ^ 1) + cls ((i + 7) * c ^ 1) = cls (-i - 1) + cls (i + 2) :=
  refl_eq (unit_of (y := i + 3) (by linear_combination (-c) * h + (1) * hc)) (unit_of (y := (14 - 2*i) * c ^ 1) (by linear_combination (-2*c^2) * h + (2*i*c - 4*c + 1) * hc)) (unit_of (y := (5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (4 - 2*i) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := (52 - 36*i) * c ^ 2) (by linear_combination (36*c^3 - 36*c^2) * h + (-16*i*c^2 + 12*c^2 + 10*c + 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem whitehead_r4 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-i - 1) + cls (i + 2) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := (5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (4 - 2*i) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := -1) (by ring))
    (by ring) (by ring)

private theorem whitehead_r5 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((5*i - 5) * c ^ 1) + cls ((15 - 5*i) * c ^ 1) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := -i - 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (2*i + 6) * c ^ 1) (by linear_combination (-10*c^2) * h + (-2*i*c + 4*c + 1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (-6*i - 2) * c ^ 1) (by linear_combination (-30*c^2 - 6*c) * h + (2*i*c + 4*c + 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem whitehead_r6 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (-1) + cls (2) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := -1) (by ring)) (unit_of (y := (5) * c ^ 1) (by linear_combination (0) * h + (1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (-5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc))
    (by ring) (by ring)

private theorem whitehead_r7 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((4*i - 12) * c ^ 1) + cls ((22 - 4*i) * c ^ 1) = cls (-i - 1) + cls (i + 2) :=
  refl_eq (unit_of (y := (-25*i - 75) * c ^ 2) (by linear_combination (-100*c^3) * h + (100*c^2 + 10*c + 1) * hc)) (unit_of (y := (8*i + 44) * c ^ 2) (by linear_combination (-32*c^3) * h + (-8*i*c^2 + 56*c^2 + 10*c + 1) * hc)) (unit_of (y := (5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (4 - 2*i) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := (-7*i - 1) * c ^ 1) (by linear_combination (-28*c^2 - 7*c) * h + (8*i*c + 4*c + 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem whitehead_r8 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((25*i - 75) * c ^ 2) + cls ((175 - 25*i) * c ^ 2) = cls ((5 - 10*i) * c ^ 1) + cls ((10*i + 5) * c ^ 1) :=
  refl_eq (unit_of (y := (-4*i - 12) * c ^ 1) (by linear_combination (-100*c^3) * h + (100*c^2 + 10*c + 1) * hc)) (unit_of (y := (8*i + 56) * c ^ 2) (by linear_combination (-200*c^4) * h + (-80*i*c^3 - 8*i*c^2 + 440*c^3 + 44*c^2 + 10*c + 1) * hc)) (unit_of (y := (8*i + 4) * c ^ 1) (by linear_combination (-80*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (4 - 8*i) * c ^ 1) (by linear_combination (-80*c^2) * h + (8*i*c + 6*c + 1) * hc)) (unit_of (y := (-4*i - 4) * c ^ 1) (by linear_combination (-100*c^3 - 40*c^2) * h + (20*i*c^2 + 40*c^2 + 10*c + 1) * hc))
    (by linear_combination (0) * h + (-10*c - 1) * hc) (by linear_combination (0) * h + (-1) * hc)

private theorem whitehead_r9 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls (i - 1) + cls (2 - i) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := (-5*i - 5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (2*i + 4) * c ^ 1) (by linear_combination (-2*c) * h + (1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (-4*i - 2) * c ^ 1) (by linear_combination (-8*c) * h + (1) * hc))
    (by ring) (by ring)

private theorem whitehead_r10 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((2 - 4*i) * c ^ 1) + cls ((4*i + 8) * c ^ 1) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := 2*i + 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (10 - 5*i) * c ^ 1) (by linear_combination (-20*c^2) * h + (5*i*c + 1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (5 - 15*i) * c ^ 1) (by linear_combination (60*c^2 - 15*c) * h + (-5*i*c - 5*c + 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem whitehead_r11 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((25 - 25*i) * c ^ 2) + cls ((25*i + 75) * c ^ 2) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := 2*i + 2) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (12 - 4*i) * c ^ 1) (by linear_combination (-100*c^3) * h + (40*i*c^2 + 4*i*c - 20*c^2 - 2*c + 1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (4 - 12*i) * c ^ 1) (by linear_combination (300*c^3 - 12*c) * h + (-40*i*c^2 - 4*i*c - 20*c^2 - 2*c + 1) * hc))
    (by linear_combination (0) * h + (-10*c - 1) * hc) (by ring)

private theorem whitehead_r12 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((25*i + 25) * c ^ 2) + cls ((75 - 25*i) * c ^ 2) = cls ((-4*i - 2) * c ^ 1) + cls ((4*i + 12) * c ^ 1) :=
  refl_eq (unit_of (y := 2 - 2*i) (by linear_combination (-50*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (4*i + 12) * c ^ 1) (by linear_combination (-100*c^3) * h + (-40*i*c^2 - 4*i*c - 20*c^2 - 2*c + 1) * hc)) (unit_of (y := 2*i - 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (75 - 25*i) * c ^ 2) (by linear_combination (-100*c^3) * h + (25*i*c^2 + 25*c^2 + 10*c + 1) * hc)) (unit_of (y := (72 - 104*i) * c ^ 2) (by linear_combination (-2600*c^4 - 416*c^3) * h + (-80*i*c^3 + 440*c^3 + 100*c^2 + 10*c + 1) * hc))
    (by linear_combination (0) * h + (-10*c - 1) * hc) (by linear_combination (0) * h + (-1) * hc)

private theorem whitehead_r13 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((-4*i - 2) * c ^ 1) + cls ((4*i + 12) * c ^ 1) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := 2*i - 1) (by linear_combination (-8*c) * h + (1) * hc)) (unit_of (y := (75 - 25*i) * c ^ 2) (by linear_combination (-100*c^3) * h + (25*i*c^2 + 25*c^2 + 10*c + 1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (-15*i - 5) * c ^ 1) (by linear_combination (60*c^2 - 15*c) * h + (5*i*c - 5*c + 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem whitehead_r14 {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    cls ((2 - 6*i) * c ^ 1) + cls ((6*i + 8) * c ^ 1) = cls (-i) + cls (i + 1) :=
  refl_eq (unit_of (y := (15*i + 5) * c ^ 1) (by linear_combination (-90*c^2) * h + (10*c + 1) * hc)) (unit_of (y := (8 - 6*i) * c ^ 1) (by linear_combination (-36*c^2) * h + (6*i*c + 2*c + 1) * hc)) (unit_of (y := i) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := (5 - 5*i) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := 1 - 2*i) (by linear_combination (12*c - 2) * h + (-i - 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem whitehead_rs {i c : F} (h : i ^ 2 + 1 = 0) (hc : 10 * c - 1 = 0) :
    (6 : ℕ) • (cls (-i) + cls (i + 1)) = 0 :=
  refl_six (x' := i) (by linear_combination (-1) * h + (0) * hc) (unit_of (y := (5) * c ^ 1) (by linear_combination (-5*c) * h + (1) * hc)) (unit_of (y := (4*i + 2) * c ^ 1) (by linear_combination (-4*i*c - 10*c) * h + (1) * hc))
    (unit_of (y := (2 - 4*i) * c ^ 1) (by linear_combination (4*i*c - 10*c) * h + (1) * hc)) (by ring)

/-! ### The sum -/

/-- **The Whitehead link from its braid word.** The twenty-five tiles of the diagram have the class of four tetrahedra of the
shape `i`, with the other orientation, up to `4`. -/
theorem whitehead_diagramClass {i : F} (h : i ^ 2 + 1 = 0) (hu : IsUnit (10 : F)) :
    (4 : ℕ) • (diagramClass whitehead (whiteheadPoint i) + ((4 : ℕ) • cls (i))) = 0 := by
  obtain ⟨c, hc0⟩ := hu.exists_right_inv
  have hc : 10 * c - 1 = 0 := by linear_combination hc0
  have hs : diagramClass whitehead (whiteheadPoint i) =
      crossingClass (whitehead 0) (whiteheadPoint i) - crossingClass (whitehead 1) (whiteheadPoint i) + crossingClass (whitehead 2) (whiteheadPoint i) - crossingClass (whitehead 3) (whiteheadPoint i) - crossingClass (whitehead 4) (whiteheadPoint i) := by
    simp only [diagramClass, Fin.sum_univ_succ, Fin.sum_univ_zero]
    simp [whitehead_0, whitehead_1, whitehead_2, whitehead_3, whitehead_4, sub_eq_add_neg, add_assoc]
  rw [hs, whitehead_c0 h hc, whitehead_c1 h hc, whitehead_c2 h hc, whitehead_c3 h hc, whitehead_c4 h hc]
  linear_combination (norm := module) (-4 : ℤ) • whitehead_f0 h hc + (-4 : ℤ) • whitehead_f1 h hc + (2 : ℤ) • whitehead_f2 h hc + (-2 : ℤ) • whitehead_f3 h hc +
    (2 : ℤ) • whitehead_f4 h hc + (2 : ℤ) • whitehead_f5 h hc + (4 : ℤ) • whitehead_f6 h hc + (2 : ℤ) • whitehead_i0 h hc +
    (4 : ℤ) • whitehead_i1 h hc + (-3 : ℤ) • whitehead_i2 h hc + (-2 : ℤ) • whitehead_i3 h hc + (-2 : ℤ) • whitehead_i4 h hc +
    (-2 : ℤ) • whitehead_i5 h hc + (2 : ℤ) • whitehead_i6 h hc + (2 : ℤ) • whitehead_i7 h hc + (-2 : ℤ) • whitehead_i8 h hc +
    (2 : ℤ) • whitehead_i9 h hc + (4 : ℤ) • whitehead_i10 h hc + (-2 : ℤ) • whitehead_i11 h hc + (2 : ℤ) • whitehead_i12 h hc +
    (4 : ℤ) • whitehead_i13 h hc + (2 : ℤ) • whitehead_i14 h hc + (1 : ℤ) • whitehead_i15 h hc + (1 : ℤ) • whitehead_i16 h hc +
    (-2 : ℤ) • whitehead_i17 h hc + (1 : ℤ) • whitehead_i18 h hc + (-8 : ℤ) • whitehead_r0 h hc + (-4 : ℤ) • whitehead_r1 h hc +
    (-2 : ℤ) • whitehead_r2 h hc + (4 : ℤ) • whitehead_r3 h hc + (4 : ℤ) • whitehead_r5 h hc + (8 : ℤ) • whitehead_r6 h hc +
    (-4 : ℤ) • whitehead_r7 h hc + (4 : ℤ) • whitehead_r8 h hc + (-8 : ℤ) • whitehead_r9 h hc + (-8 : ℤ) • whitehead_r10 h hc +
    (-2 : ℤ) • whitehead_r11 h hc + (-2 : ℤ) • whitehead_r12 h hc + (-2 : ℤ) • whitehead_r13 h hc + (-2 : ℤ) • whitehead_r14 h hc +
    (-3 : ℤ) • whitehead_rs h hc

end

end QOU.Archimedean.DiagramBlochClass
