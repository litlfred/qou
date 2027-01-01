import QOU.MassTheory.DiagramBlochClass

/-!
# The Bloch class of the knot `5₂` from its braid word

`fiveTwo_diagramClass`: the thirty tiles of the closed braid `σ₁³ σ₂ σ₁⁻¹ σ₂` have the class `3 [ε³]`, up to `6`, over every
commutative ring with `ε³ + ε² - 1 = 0` in which `35` is a unit.

This is the class of the known ideal triangulation by three tetrahedra, which is not used in the computation. The proof
writes the difference as a sum of five-term relations and of the relations for `1/z` and `1 - z`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.DiagramBlochClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.PreBlochSymmetry
  MathlibExt.TileIntegral

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

private theorem fiveTwo_c0 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 0) (fiveTwoPoint ε) = cls ((21*ε^2 + 49*ε + 42) * c ^ 1) + cls (-ε - 1) + cls (ε^2 + ε - 1) - cls ((21*ε^2 + 14*ε + 7) * c ^ 1) - cls (-ε^2) := by
  refine crossingClass_eq (b := (14*ε^2 + 21*ε + 28) * c ^ 1) (l := (-21*ε^2 - 14*ε - 7) * c ^ 1) (r := ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_0, fiveTwoPoint_1]; linear_combination (-14*ε*c - 21*c) * h + (1) * hc
  · simp only [fiveTwo_0, fiveTwoPoint_0]; linear_combination (-21*ε*c + 28*c) * h + (1) * hc
  · simp only [fiveTwo_0, fiveTwoPoint_5]; linear_combination (1) * h + (0) * hc
  · simp only [fiveTwo_0, fiveTwoPoint_5]; linear_combination (14*c) * h + (0) * hc
  · simp only [fiveTwo_0, fiveTwoPoint_0]; linear_combination (14*ε*c - 7*c) * h + (-ε - 1) * hc
  · simp only [fiveTwo_0, fiveTwoPoint_1, fiveTwoPoint_2]; linear_combination (-21*ε^3*c - 14*ε^2*c + 35*ε*c - 35*c) * h + (ε^2 + ε - 1) * hc
  · simp only [fiveTwo_0, fiveTwoPoint_2]; ring
  · simp only [fiveTwo_0, fiveTwoPoint_2]; ring

private theorem fiveTwo_c1 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 1) (fiveTwoPoint ε) = cls (-ε - 1) + cls (-ε^2 + ε + 1) + cls ((-21*ε^2 + 21*ε + 28) * c ^ 1) - cls ((-21*ε^2 - 49*ε - 7) * c ^ 1) - cls (ε^2 + 2*ε - 1) := by
  refine crossingClass_eq (b := -1) (l := (-21*ε^2 - 14*ε - 7) * c ^ 1) (r := ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_1, fiveTwoPoint_2]; ring
  · simp only [fiveTwo_1, fiveTwoPoint_0]; linear_combination (-21*ε*c + 28*c) * h + (1) * hc
  · simp only [fiveTwo_1, fiveTwoPoint_5]; linear_combination (1) * h + (0) * hc
  · simp only [fiveTwo_1, fiveTwoPoint_5]; ring
  · simp only [fiveTwo_1, fiveTwoPoint_0]; ring
  · simp only [fiveTwo_1, fiveTwoPoint_2, fiveTwoPoint_3]; linear_combination (42*ε^3*c + 7*ε^2*c + 21*ε*c + 28*c) * h + (0) * hc
  · simp only [fiveTwo_1, fiveTwoPoint_3]; linear_combination (-42*ε*c - 7*c) * h + (0) * hc
  · simp only [fiveTwo_1, fiveTwoPoint_3]; linear_combination (2*ε - 1) * h + (0) * hc

private theorem fiveTwo_c2 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 2) (fiveTwoPoint ε) = cls ((15*ε^2 + 25*ε + 5) * c ^ 1) + cls ((-25*ε^2 - 30*ε + 15) * c ^ 1) + cls ((-14*ε^2 - 21*ε + 42) * c ^ 1) - cls ((14*ε^2 + 21*ε - 7) * c ^ 1) - cls (-ε^2 - ε + 1) := by
  refine crossingClass_eq (b := (-5*ε^2 + 15*ε + 10) * c ^ 1) (l := (-21*ε^2 - 14*ε - 7) * c ^ 1) (r := ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_2, fiveTwoPoint_3]; linear_combination (-10*ε*c + 35*c) * h + (1) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_0]; linear_combination (-21*ε*c + 28*c) * h + (1) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_5]; linear_combination (1) * h + (0) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_5]; linear_combination (-5*c) * h + (0) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_0]; linear_combination (-5*ε*c + 25*c) * h + (0) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_3, fiveTwoPoint_4]; linear_combination (42*ε^5*c + 7*ε^4*c + 21*ε^3*c + 28*ε^2*c - 21*ε*c + 42*c) * h + (0) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_4]; linear_combination (21*ε*c - 7*c) * h + (0) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_4]; linear_combination (1 - ε) * h + (0) * hc

private theorem fiveTwo_c3 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 3) (fiveTwoPoint ε) = cls (ε^2 + ε) + cls (-ε^2 - ε + 1) + cls (-ε^2 - ε) - cls (-ε - 1) - cls (1 - ε^2) := by
  refine crossingClass_eq (b := ε^2) (l := -ε - 1) (r := 1 - ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_3, fiveTwoPoint_5]; linear_combination (1) * h + (0) * hc
  · simp only [fiveTwo_3, fiveTwoPoint_4]; linear_combination (1) * h + (0) * hc
  · simp only [fiveTwo_3, fiveTwoPoint_7]; linear_combination (-ε) * h + (0) * hc
  · simp only [fiveTwo_3, fiveTwoPoint_7]; linear_combination (ε) * h + (0) * hc
  · simp only [fiveTwo_3, fiveTwoPoint_4]; linear_combination (1 - ε) * h + (0) * hc
  · simp only [fiveTwo_3, fiveTwoPoint_5, fiveTwoPoint_6]; linear_combination (ε + 1) * h + (0) * hc
  · simp only [fiveTwo_3, fiveTwoPoint_6]; ring
  · simp only [fiveTwo_3, fiveTwoPoint_6]; ring

private theorem fiveTwo_c4 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 4) (fiveTwoPoint ε) = cls (-ε - 1) + cls (ε^2 + 2*ε) + cls (ε^2 + ε - 1) - cls (-ε^2) - cls (-ε^2 - ε + 2) := by
  refine crossingClass_eq (b := -ε - 1) (l := (-21*ε^2 - 14*ε - 7) * c ^ 1) (r := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_4, fiveTwoPoint_4]; linear_combination (1) * h + (0) * hc
  · simp only [fiveTwo_4, fiveTwoPoint_0]; linear_combination (-21*ε*c + 28*c) * h + (1) * hc
  · simp only [fiveTwo_4, fiveTwoPoint_6]; ring
  · simp only [fiveTwo_4, fiveTwoPoint_6]; ring
  · simp only [fiveTwo_4, fiveTwoPoint_0]; linear_combination (-1) * h + (0) * hc
  · simp only [fiveTwo_4, fiveTwoPoint_1, fiveTwoPoint_4]; linear_combination (-21*ε^3*c - 14*ε^2*c + 35*ε*c - 35*c) * h + (ε^2 + ε - 1) * hc
  · simp only [fiveTwo_4, fiveTwoPoint_1]; linear_combination (21*ε*c + 14*c) * h + (-ε^2) * hc
  · simp only [fiveTwo_4, fiveTwoPoint_1]; ring

private theorem fiveTwo_c5 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 5) (fiveTwoPoint ε) = cls (ε^2 + ε + 1) + cls (-ε^2 - ε + 2) + cls ((7*ε^2 + 28*ε + 14) * c ^ 1) - cls ((21*ε^2 + 49*ε + 42) * c ^ 1) - cls (ε) := by
  refine crossingClass_eq (b := 1) (l := (14*ε^2 + 21*ε + 28) * c ^ 1) (r := 1 - ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_5, fiveTwoPoint_6]; ring
  · simp only [fiveTwo_5, fiveTwoPoint_1]; linear_combination (-14*ε*c - 21*c) * h + (1) * hc
  · simp only [fiveTwo_5, fiveTwoPoint_7]; linear_combination (-ε) * h + (0) * hc
  · simp only [fiveTwo_5, fiveTwoPoint_7]; ring
  · simp only [fiveTwo_5, fiveTwoPoint_1]; ring
  · simp only [fiveTwo_5, fiveTwoPoint_5, fiveTwoPoint_6]; linear_combination (-14*ε^2*c - 21*ε*c - 14*c) * h + (0) * hc
  · simp only [fiveTwo_5, fiveTwoPoint_5]; linear_combination (14*c) * h + (0) * hc
  · simp only [fiveTwo_5, fiveTwoPoint_5]; linear_combination (-1) * h + (0) * hc

private theorem fiveTwo_f0 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + 2*ε) + cls (ε^2 + ε) + cls (-2*ε^2 + ε + 1) = cls (ε + 2) + cls (ε^2 - ε + 1) := by
  have e := five_term (x := ε^2 + 2*ε) (y := ε + 2) (t := ε^2 + ε) (s := -2*ε^2 + ε + 1)
    ⟨(unit_of (y := (14*ε^2 + 21*ε - 7) * c ^ 1) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)), (unit_of (y := (-15*ε^2 - 25*ε - 5) * c ^ 1) (by linear_combination (15*ε*c + 40*c) * h + (1) * hc)),
      (unit_of (y := (7*ε^2 - 7*ε + 14) * c ^ 1) (by linear_combination (7*c) * h + (1) * hc)), (unit_of (y := -ε^2) (by linear_combination (1) * h + (0) * hc)), (unit_of (y := (-14*ε^2 - 21*ε - 28) * c ^ 1) (by linear_combination (-14*ε*c - 21*c) * h + (1) * hc))⟩
    (by linear_combination (ε + 2) * h + (0) * hc) (by linear_combination (2) * h + (0) * hc)
  rwa [show (ε^2 + ε) * (-2*ε^2 + ε + 1) = ε^2 - ε + 1 by linear_combination (1 - 2*ε) * h + (0) * hc] at e

private theorem fiveTwo_f1 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + 2*ε) + cls ((15*ε^2 + 25*ε + 5) * c ^ 1) + cls (-ε^2 - 3*ε + 4) = cls ((15*ε^2 + 25*ε + 40) * c ^ 1) + cls (ε^2 + 2*ε - 1) := by
  have e := five_term (x := ε^2 + 2*ε) (y := (15*ε^2 + 25*ε + 40) * c ^ 1) (t := (15*ε^2 + 25*ε + 5) * c ^ 1) (s := -ε^2 - 3*ε + 4)
    ⟨(unit_of (y := (14*ε^2 + 21*ε - 7) * c ^ 1) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)), (unit_of (y := (-15*ε^2 - 25*ε - 5) * c ^ 1) (by linear_combination (15*ε*c + 40*c) * h + (1) * hc)),
      (unit_of (y := (-14*ε^2 - 21*ε + 42) * c ^ 1) (by linear_combination (-210*ε*c^2 - 455*c^2) * h + (35*c + 1) * hc)), (unit_of (y := -ε^2 - 2*ε + 1) (by linear_combination (15*ε*c + 40*c) * h + (ε^2 + 2*ε) * hc)), (unit_of (y := (77*ε^2 + 133*ε + 84) * c ^ 1) (by linear_combination (ε*(-1155*c^2 + 77*c) - 2765*c^2 + 210*c) * h + (-140*ε^2*c - 245*ε*c - 175*c + 1) * hc))⟩
    (by linear_combination (15*ε*c + 40*c) * h + (0) * hc) (by linear_combination (15*ε*c + 55*c) * h + (ε - 3) * hc)
  rwa [show ((15*ε^2 + 25*ε + 5) * c ^ 1) * (-ε^2 - 3*ε + 4) = ε^2 + 2*ε - 1 by linear_combination (-15*ε*c - 55*c) * h + (ε^2 + 2*ε - 1) * hc] at e

private theorem fiveTwo_f2 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + 2*ε + 2) + cls (ε) + cls ((14*ε^2 + 21*ε + 28) * c ^ 1) = cls (ε^2 + 2*ε + 1) + cls ((7*ε^2 + 28*ε + 14) * c ^ 1) := by
  have e := five_term (x := ε^2 + 2*ε + 2) (y := ε^2 + 2*ε + 1) (t := ε) (s := (14*ε^2 + 21*ε + 28) * c ^ 1)
    ⟨(unit_of (y := 1 - ε) (by linear_combination (-1) * h + (0) * hc)), (unit_of (y := -ε^2 - ε + 1) (by linear_combination (ε + 2) * h + (0) * hc)),
      (unit_of (y := ε^2 + ε - 1) (by linear_combination (ε + 2) * h + (0) * hc)), (unit_of (y := (-14*ε^2 - 21*ε + 7) * c ^ 1) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)), (unit_of (y := 1) (by ring))⟩
    (by linear_combination (1) * h + (0) * hc) (by linear_combination (-14*ε*c - 35*c) * h + (-ε^2 - 2*ε - 1) * hc)
  rwa [show (ε) * ((14*ε^2 + 21*ε + 28) * c ^ 1) = (7*ε^2 + 28*ε + 14) * c ^ 1 by linear_combination (14*c) * h + (0) * hc] at e

private theorem fiveTwo_f3 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + 2*ε + 2) + cls (ε^2 - ε) + cls (-ε - 1) = cls (-ε) + cls (ε^2 + ε - 1) := by
  have e := five_term (x := ε^2 + 2*ε + 2) (y := -ε) (t := ε^2 - ε) (s := -ε - 1)
    ⟨(unit_of (y := 1 - ε) (by linear_combination (-1) * h + (0) * hc)), (unit_of (y := -ε^2 - ε + 1) (by linear_combination (ε + 2) * h + (0) * hc)),
      (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h + (0) * hc)), (unit_of (y := ε^2) (by linear_combination (1) * h + (0) * hc)), (unit_of (y := (28*ε^2 + 7*ε - 14) * c ^ 1) (by linear_combination (28*ε*c + 63*c) * h + (1) * hc))⟩
    (by linear_combination (ε) * h + (0) * hc) (by ring)
  rwa [show (ε^2 - ε) * (-ε - 1) = ε^2 + ε - 1 by linear_combination (-1) * h + (0) * hc] at e

private theorem fiveTwo_f4 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε^2 - ε - 1) + cls ((-5*ε^2 - 20*ε + 10) * c ^ 1) + cls ((63*ε^2 + 112*ε + 126) * c ^ 1) = cls ((-5*ε^2 + 15*ε + 10) * c ^ 1) + cls ((-21*ε^2 - 49*ε - 7) * c ^ 1) := by
  have e := five_term (x := -ε^2 - ε - 1) (y := (-5*ε^2 + 15*ε + 10) * c ^ 1) (t := (-5*ε^2 - 20*ε + 10) * c ^ 1) (s := (63*ε^2 + 112*ε + 126) * c ^ 1)
    ⟨(unit_of (y := ε^2 - 1) (by linear_combination (-ε) * h + (0) * hc)), (unit_of (y := (-10*ε^2 - 5*ε + 20) * c ^ 1) (by linear_combination (-10*ε*c - 5*c) * h + (1) * hc)),
      (unit_of (y := 2*ε^2 + ε) (by linear_combination (-10*ε*c + 35*c) * h + (1) * hc)), (unit_of (y := (7*ε^2 + 28*ε + 49) * c ^ 1) (by linear_combination (35*ε*c^2) * h + (-7*ε^2*c - 28*ε*c - 14*c + 1) * hc)), (unit_of (y := 2*ε^2 + 2*ε - 3) (by linear_combination (ε*(10*c - 2) - 30*c - 2) * h + (-ε^2 + ε) * hc))⟩
    (by linear_combination (5*ε*c + 20*c) * h + (0) * hc) (by linear_combination (315*ε*c^2 - 700*c^2) * h + (-28*ε^2*c + ε^2 - 77*ε*c + ε - 56*c + 2) * hc)
  rwa [show ((-5*ε^2 - 20*ε + 10) * c ^ 1) * ((63*ε^2 + 112*ε + 126) * c ^ 1) = (-21*ε^2 - 49*ε - 7) * c ^ 1 by linear_combination (-315*ε*c^2 - 1505*c^2) * h + (-21*ε^2*c - 49*ε*c - 7*c) * hc] at e

private theorem fiveTwo_f5 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε^2 - ε - 1) + cls (ε^2) + cls (2 - ε^2) = cls (-ε^2 - ε) + cls (ε^2 - ε + 1) := by
  have e := five_term (x := -ε^2 - ε - 1) (y := -ε^2 - ε) (t := ε^2) (s := 2 - ε^2)
    ⟨(unit_of (y := ε^2 - 1) (by linear_combination (-ε) * h + (0) * hc)), (unit_of (y := (-10*ε^2 - 5*ε + 20) * c ^ 1) (by linear_combination (-10*ε*c - 5*c) * h + (1) * hc)),
      (unit_of (y := -ε) (by linear_combination (1) * h + (0) * hc)), (unit_of (y := 1 - ε^2) (by linear_combination (-ε) * h + (0) * hc)), (unit_of (y := -1) (by ring))⟩
    (by linear_combination (-ε) * h + (0) * hc) (by linear_combination (-ε) * h + (0) * hc)
  rwa [show (ε^2) * (2 - ε^2) = ε^2 - ε + 1 by linear_combination (1 - ε) * h + (0) * hc] at e

private theorem fiveTwo_f6 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε^2 - ε - 1) + cls (-ε^2 - ε) + cls ((-21*ε^2 - 49*ε - 7) * c ^ 1) = cls (ε^2 + 2*ε + 1) + cls ((7*ε^2 + 28*ε + 49) * c ^ 1) := by
  have e := five_term (x := -ε^2 - ε - 1) (y := ε^2 + 2*ε + 1) (t := -ε^2 - ε) (s := (-21*ε^2 - 49*ε - 7) * c ^ 1)
    ⟨(unit_of (y := ε^2 - 1) (by linear_combination (-ε) * h + (0) * hc)), (unit_of (y := (-10*ε^2 - 5*ε + 20) * c ^ 1) (by linear_combination (-10*ε*c - 5*c) * h + (1) * hc)),
      (unit_of (y := ε^2 + ε - 1) (by linear_combination (ε + 2) * h + (0) * hc)), (unit_of (y := (-14*ε^2 - 21*ε + 7) * c ^ 1) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)), (unit_of (y := ε^2 - ε) (by linear_combination (1 - 2*ε) * h + (0) * hc))⟩
    (by linear_combination (ε + 1) * h + (0) * hc) (by linear_combination (21*ε*c + 70*c) * h + (ε^2 + ε + 2) * hc)
  rwa [show (-ε^2 - ε) * ((-21*ε^2 - 49*ε - 7) * c ^ 1) = (7*ε^2 + 28*ε + 49) * c ^ 1 by linear_combination (21*ε*c + 49*c) * h + (0) * hc] at e

private theorem fiveTwo_f7 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((30*ε^2 + 15*ε + 10) * c ^ 1) + cls ((7*ε^2 + 28*ε + 49) * c ^ 1) + cls ((-15*ε^2 - 25*ε + 30) * c ^ 1) = cls (ε^2 + ε + 1) + cls ((-21*ε^2 - 14*ε + 28) * c ^ 1) := by
  have e := five_term (x := (30*ε^2 + 15*ε + 10) * c ^ 1) (y := ε^2 + ε + 1) (t := (7*ε^2 + 28*ε + 49) * c ^ 1) (s := (-15*ε^2 - 25*ε + 30) * c ^ 1)
    ⟨(unit_of (y := (-21*ε^2 + 21*ε + 28) * c ^ 1) (by linear_combination (-630*ε*c^2 + 945*c^2) * h + (35*c + 1) * hc)), (unit_of (y := -3*ε^2 - 6*ε - 4) (by linear_combination (90*ε*c + 135*c) * h + (3*ε^2 + 6*ε + 5) * hc)),
      (unit_of (y := 1 - ε^2) (by linear_combination (-ε) * h + (0) * hc)), (unit_of (y := -ε) (by linear_combination (1) * h + (0) * hc)), (unit_of (y := -ε^2 + ε - 1) (by linear_combination (ε*(1 - 30*c) + 45*c - 1) * h + (-2*ε^2 - ε + 1) * hc))⟩
    (by linear_combination (210*ε*c^2 + 735*c^2) * h + (35*ε^2*c + ε^2 + 35*ε*c + ε + 35*c + 1) * hc) (by linear_combination (15*ε*c + 25*c) * h + (1) * hc)
  rwa [show ((7*ε^2 + 28*ε + 49) * c ^ 1) * ((-15*ε^2 - 25*ε + 30) * c ^ 1) = (-21*ε^2 - 14*ε + 28) * c ^ 1 by linear_combination (-105*ε*c^2 - 490*c^2) * h + (-21*ε^2*c - 14*ε*c + 28*c) * hc] at e

private theorem fiveTwo_f8 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 - ε + 1) + cls ((-5*ε^2 - 20*ε + 10) * c ^ 1) + cls ((-21*ε^2 - 14*ε + 28) * c ^ 1) = cls (ε^2 - ε) + cls ((-13*ε^2 - 17*ε + 19) * c ^ 1) := by
  have e := five_term (x := ε^2 - ε + 1) (y := ε^2 - ε) (t := (-5*ε^2 - 20*ε + 10) * c ^ 1) (s := (-21*ε^2 - 14*ε + 28) * c ^ 1)
    ⟨(unit_of (y := (5*ε^2 + 20*ε + 25) * c ^ 1) (by linear_combination (5*ε*c + 10*c) * h + (1) * hc)), (unit_of (y := 2*ε^2 + 3*ε + 2) (by linear_combination (1 - 2*ε) * h + (0) * hc)),
      (unit_of (y := -2*ε^2 - 3*ε - 2) (by linear_combination (1 - 2*ε) * h + (0) * hc)), (unit_of (y := (21*ε^2 + 14*ε + 7) * c ^ 1) (by linear_combination (-21*ε*c + 28*c) * h + (1) * hc)), (unit_of (y := 1) (by ring))⟩
    (by linear_combination (-5*ε*c - 10*c) * h + (ε^2 - ε) * hc) (by linear_combination (21*ε*c - 28*c) * h + (-ε^2 + ε) * hc)
  rwa [show ((-5*ε^2 - 20*ε + 10) * c ^ 1) * ((-21*ε^2 - 14*ε + 28) * c ^ 1) = (-13*ε^2 - 17*ε + 19) * c ^ 1 by linear_combination (105*ε*c^2 + 385*c^2) * h + (-13*ε^2*c - 17*ε*c + 19*c) * hc] at e

private theorem fiveTwo_f9 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + ε + 2) + cls ((15*ε^2 + 25*ε + 5) * c ^ 1) + cls ((7*ε^2 + 28*ε + 14) * c ^ 1) = cls (ε^2 + 2*ε + 1) + cls ((13*ε^2 + 17*ε + 16) * c ^ 1) := by
  have e := five_term (x := ε^2 + ε + 2) (y := ε^2 + 2*ε + 1) (t := (15*ε^2 + 25*ε + 5) * c ^ 1) (s := (7*ε^2 + 28*ε + 14) * c ^ 1)
    ⟨(unit_of (y := (-10*ε^2 - 5*ε + 20) * c ^ 1) (by linear_combination (-10*ε*c - 5*c) * h + (1) * hc)), (unit_of (y := ε^2 - 1) (by linear_combination (-ε) * h + (0) * hc)),
      (unit_of (y := ε^2 + ε - 1) (by linear_combination (ε + 2) * h + (0) * hc)), (unit_of (y := (-14*ε^2 - 21*ε + 7) * c ^ 1) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)), (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc))⟩
    (by linear_combination (15*ε*c + 25*c) * h + (ε^2 + 2*ε + 1) * hc) (by linear_combination (-7*ε*c - 35*c) * h + (-ε^2 - ε - 1) * hc)
  rwa [show ((15*ε^2 + 25*ε + 5) * c ^ 1) * ((7*ε^2 + 28*ε + 14) * c ^ 1) = (13*ε^2 + 17*ε + 16) * c ^ 1 by linear_combination (105*ε*c^2 + 490*c^2) * h + (13*ε^2*c + 17*ε*c + 16*c) * hc] at e

private theorem fiveTwo_i0 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls (-ε^2 - ε - 1) + cls (ε^2 - 1)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (-ε) * h + (0) * hc)
    (unit_of (y := (-10*ε^2 - 5*ε + 20) * c ^ 1) (by linear_combination (-10*ε*c - 5*c) * h + (1) * hc)) (unit_of (y := (7*ε^2 - 7*ε + 14) * c ^ 1) (by linear_combination (7*ε^2*c - 7*ε*c + 21*c) * h + (1) * hc))

private theorem fiveTwo_i1 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((-10*ε^2 - 5*ε + 20) * c ^ 1) + cls (ε^2 + ε + 2)) = 0 :=
  inv_two (a := ε^2) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (by linear_combination (-10*ε*c - 5*c) * h + (1) * hc)
    (unit_of (y := 2 - ε^2) (by linear_combination (-10*ε*c + 5*c) * h + (ε^2 - 1) * hc)) (unit_of (y := (28*ε^2 + 7*ε + 21) * c ^ 1) (by linear_combination (280*ε^3*c^2 - 70*ε^2*c^2 - 245*ε*c^2 + 490*c^2) * h + (-28*ε^2*c - 7*ε*c + 14*c + 1) * hc))

private theorem fiveTwo_i2 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((10*ε^2 + 5*ε + 15) * c ^ 1) + cls (2 - ε^2)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (-10*ε*c + 5*c) * h + (1) * hc)
    (unit_of (y := ε^2 + ε + 2) (by linear_combination (-10*ε*c - 5*c) * h + (-ε^2 - ε - 1) * hc)) (unit_of (y := (7*ε^2 + 28*ε + 49) * c ^ 1) (by linear_combination (-70*ε^2*c^2 - 245*ε*c^2 - 490*c^2) * h + (-7*ε^2*c - 28*ε*c - 14*c + 1) * hc))

private theorem fiveTwo_i3 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((14*ε^2 + 21*ε + 28) * c ^ 1) + cls (-ε^2 - ε + 2)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (-14*ε*c - 21*c) * h + (1) * hc)
    (unit_of (y := -ε^2 - 2*ε) (by linear_combination (14*ε*c + 35*c) * h + (ε^2 + 2*ε + 1) * hc)) (unit_of (y := -3*ε^2 - 5*ε - 3) (by linear_combination (42*ε^2*c + 91*ε*c + 140*c) * h + (3*ε^2 + 5*ε + 4) * hc))

private theorem fiveTwo_i4 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls (ε^2 + ε - 1) + cls (ε^2 + 2*ε + 1)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (ε + 2) * h + (0) * hc)
    (unit_of (y := (14*ε^2 + 21*ε + 28) * c ^ 1) (by linear_combination (-14*ε*c - 21*c) * h + (1) * hc)) (unit_of (y := ε^2 + ε) (by linear_combination (-ε^2 - ε + 1) * h + (0) * hc))

private theorem fiveTwo_i5 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls (ε^2 + 2*ε - 1) + cls ((15*ε^2 + 25*ε + 5) * c ^ 1)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (15*ε*c + 40*c) * h + (1) * hc)
    (unit_of (y := -4*ε^2 - 7*ε - 5) (by linear_combination (4*ε + 11) * h + (0) * hc)) (unit_of (y := 2*ε^2 + 3*ε + 2) (by linear_combination (-2*ε^2 - 5*ε - 1) * h + (0) * hc))

private theorem fiveTwo_i6 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((-21*ε^2 - 49*ε - 7) * c ^ 1) + cls ((-25*ε^2 - 30*ε + 15) * c ^ 1)) = 0 :=
  inv_two (a := -ε^2) (unit_of (y := -ε - 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := (-7*ε^2 + 7*ε + 21) * c ^ 1) (by linear_combination (-7*ε*c + 14*c) * h + (1) * hc)) (by linear_combination (525*ε*c^2 + 1330*c^2) * h + (35*c + 1) * hc)
    (unit_of (y := 2*ε^2 - ε) (by linear_combination (42*ε*c + 35*c) * h + (-2*ε^2 + ε + 1) * hc)) (unit_of (y := 3*ε^2 + 6*ε + 5) (by linear_combination (-63*ε^3*c - 210*ε^2*c - 210*ε*c - 140*c) * h + (-3*ε^2 - 6*ε - 4) * hc))

private theorem fiveTwo_i7 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((25*ε^2 + 30*ε + 20) * c ^ 1) + cls (-2*ε^2 + ε + 1)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (-50*ε*c + 15*c) * h + (1) * hc)
    (unit_of (y := (-21*ε^2 - 49*ε - 7) * c ^ 1) (by linear_combination (525*ε*c^2 + 1330*c^2) * h + (21*ε^2*c + 49*ε*c + 42*c + 1) * hc)) (unit_of (y := -2*ε^2 - 3*ε - 1) (by linear_combination (50*ε^2*c + 85*ε*c + 70*c) * h + (2*ε^2 + 3*ε + 2) * hc))

private theorem fiveTwo_i8 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((14*ε^2 + 21*ε - 7) * c ^ 1) + cls (ε^2 + 2*ε)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)
    (unit_of (y := (15*ε^2 + 25*ε + 40) * c ^ 1) (by linear_combination (-210*ε*c^2 - 455*c^2) * h + (-15*ε^2*c - 25*ε*c - 5*c + 1) * hc)) (unit_of (y := ε^2 + 1) (by linear_combination (-14*ε^2*c - 7*ε*c) * h + (-ε^2) * hc))

private theorem fiveTwo_i9 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((15*ε^2 + 25*ε + 40) * c ^ 1) + cls ((-14*ε^2 - 21*ε + 42) * c ^ 1)) = 0 :=
  inv_two (a := ε^2) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (by linear_combination (-210*ε*c^2 - 455*c^2) * h + (35*c + 1) * hc)
    (unit_of (y := -ε^2 - 2*ε + 1) (by linear_combination (15*ε*c + 40*c) * h + (ε^2 + 2*ε) * hc)) (unit_of (y := -3*ε^2 - 6*ε - 4) (by linear_combination (45*ε^3*c + 120*ε^2*c + 210*ε*c + 175*c) * h + (3*ε^2 + 6*ε + 5) * hc))

private theorem fiveTwo_i10 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls (1 - ε^2) + cls (ε^2 + ε + 1)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (-ε) * h + (0) * hc)
    (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := (14*ε^2 + 21*ε + 28) * c ^ 1) (by linear_combination (14*ε^2*c + 7*ε*c + 7*c) * h + (1) * hc))

private theorem fiveTwo_i11 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls (-ε^2 - ε) + cls (-ε)) = 0 :=
  inv_two (a := ε^2) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (by linear_combination (1) * h + (0) * hc)
    (unit_of (y := 1 - ε^2) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := ε^2) (by linear_combination (ε^3 + 1) * h + (0) * hc))

private theorem fiveTwo_i12 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls (-2*ε^2 - 3*ε - 2) + cls (ε^2 - ε)) = 0 :=
  inv_two (a := ε^2) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (by linear_combination (1 - 2*ε) * h + (0) * hc)
    (unit_of (y := (-21*ε^2 - 14*ε + 28) * c ^ 1) (by linear_combination (-42*ε*c - 49*c) * h + (1) * hc)) (unit_of (y := 1 - ε) (by linear_combination (-2*ε^2 + ε) * h + (0) * hc))

private theorem fiveTwo_i13 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((-21*ε^2 - 14*ε + 28) * c ^ 1) + cls (2*ε^2 + 3*ε + 3)) = 0 :=
  inv_two (a := ε^2) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (by linear_combination (-42*ε*c - 49*c) * h + (1) * hc)
    (unit_of (y := -ε^2 + ε + 1) (by linear_combination (-21*ε*c + 28*c) * h + (ε^2 - ε) * hc)) (unit_of (y := (30*ε^2 + 15*ε + 10) * c ^ 1) (by linear_combination (630*ε^3*c^2 + 105*ε^2*c^2 - 525*ε*c^2 + 875*c^2) * h + (-30*ε^2*c - 15*ε*c + 25*c + 1) * hc))

private theorem fiveTwo_i14 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((21*ε^2 + 14*ε + 7) * c ^ 1) + cls (-ε^2 + ε + 1)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (-21*ε*c + 28*c) * h + (1) * hc)
    (unit_of (y := 2*ε^2 + 3*ε + 3) (by linear_combination (-42*ε*c - 49*c) * h + (-2*ε^2 - 3*ε - 2) * hc)) (unit_of (y := ε + 2) (by linear_combination (-21*ε*c - 35*c) * h + (-ε - 1) * hc))

private theorem fiveTwo_i15 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls (1 - ε) + cls (ε^2 + 2*ε + 2)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (-1) * h + (0) * hc)
    (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := (5*ε^2 + 20*ε + 25) * c ^ 1) (by linear_combination (5*ε*c + 10*c) * h + (1) * hc))

private theorem fiveTwo_i16 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls (ε) + cls (ε^2 + ε)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (1) * h + (0) * hc)
    (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc))

private theorem fiveTwo_i17 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((5*ε^2 + 20*ε + 25) * c ^ 1) + cls (ε^2 - ε + 1)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (5*ε*c + 10*c) * h + (1) * hc)
    (unit_of (y := -2*ε^2 - 3*ε - 1) (by linear_combination (10*ε*c + 45*c) * h + (2*ε^2 + 3*ε + 2) * hc)) (unit_of (y := 4*ε^2 + 7*ε + 6) (by linear_combination (-20*ε^2*c - 95*ε*c - 175*c) * h + (-4*ε^2 - 7*ε - 5) * hc))

private theorem fiveTwo_i18 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((5*ε^2 - 15*ε + 25) * c ^ 1) + cls ((7*ε^2 + 28*ε + 49) * c ^ 1)) = 0 :=
  inv_two (a := -ε^2) (unit_of (y := -ε - 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := (-7*ε^2 + 7*ε + 21) * c ^ 1) (by linear_combination (-7*ε*c + 14*c) * h + (1) * hc)) (by linear_combination (35*ε*c^2) * h + (35*c + 1) * hc)
    (unit_of (y := 2*ε^2 + ε) (by linear_combination (-10*ε*c + 35*c) * h + (-2*ε^2 - ε + 1) * hc)) (unit_of (y := (-7*ε^2 + 14*ε + 21) * c ^ 1) (by linear_combination (-35*ε^3*c^2 + 210*ε^2*c^2 - 490*ε*c^2 + 490*c^2) * h + (7*ε^2*c - 14*ε*c + 14*c + 1) * hc))

private theorem fiveTwo_i19 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((30*ε^2 + 15*ε + 10) * c ^ 1) + cls ((-21*ε^2 + 21*ε + 28) * c ^ 1)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (by linear_combination (-630*ε*c^2 + 945*c^2) * h + (35*c + 1) * hc)
    (unit_of (y := -3*ε^2 - 6*ε - 4) (by linear_combination (90*ε*c + 135*c) * h + (3*ε^2 + 6*ε + 5) * hc)) (unit_of (y := ε^2 + 3*ε + 3) (by linear_combination (-30*ε^2*c - 75*ε*c - 70*c) * h + (-ε^2 - 3*ε - 2) * hc))

private theorem fiveTwo_i20 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((250*ε^2 + 475*ε + 550) * c ^ 2) + cls (-ε^2 - 3*ε + 4)) = 0 :=
  inv_two (a := ε + 1) (unit_of (y := ε^2) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h + (0) * hc)) (by linear_combination (-250*ε*c^2 - 975*c^2) * h + (35*c + 1) * hc)
    (unit_of (y := (63*ε^2 + 112*ε + 126) * c ^ 1) (by linear_combination (-15750*ε*c^3 - 42175*c^3) * h + (-2205*ε^2*c^2 - 63*ε^2*c - 3920*ε*c^2 - 112*ε*c - 3185*c^2 - 91*c + 1) * hc)) (unit_of (y := (-35*ε^2 - 56*ε - 7) * c ^ 1) (by linear_combination (8750*ε^2*c^3 + 30625*ε*c^3 + 47600*c^3) * h + (1225*ε^2*c^2 + 35*ε^2*c + 1960*ε*c^2 + 56*ε*c + 1470*c^2 + 42*c + 1) * hc))

private theorem fiveTwo_i21 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((-250*ε^2 - 475*ε + 675) * c ^ 2) + cls ((63*ε^2 + 112*ε + 126) * c ^ 1)) = 0 :=
  inv_two (a := ε^2 + 1) (unit_of (y := (-7*ε^2 + 7*ε + 21) * c ^ 1) (by linear_combination (-7*ε*c + 14*c) * h + (1) * hc)) (unit_of (y := -ε - 1) (by linear_combination (1) * h + (0) * hc)) (by linear_combination (-15750*ε*c^3 - 42175*c^3) * h + (1225*c^2 + 35*c + 1) * hc)
    (unit_of (y := -ε^2 - 3*ε + 4) (by linear_combination (-250*ε*c^2 - 975*c^2) * h + (35*ε^2*c + ε^2 + 105*ε*c + 3*ε - 105*c - 3) * hc)) (unit_of (y := (35*ε^2 + 20*ε + 10) * c ^ 1) (by linear_combination (8750*ε^3*c^3 + 12875*ε^2*c^3 - 15750*ε*c^3 + 37375*c^3) * h + (-1225*ε^2*c^2 - 35*ε^2*c - 700*ε*c^2 - 20*ε*c + 875*c^2 + 25*c + 1) * hc))

private theorem fiveTwo_r0 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 - 1) + cls (2 - ε^2) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := -ε^2 - ε - 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := (10*ε^2 + 5*ε + 15) * c ^ 1) (by linear_combination (-10*ε*c + 5*c) * h + (1) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := -1) (by ring))
    (by ring) (by ring)

private theorem fiveTwo_r1 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((10*ε^2 + 5*ε + 15) * c ^ 1) + cls ((-10*ε^2 - 5*ε + 20) * c ^ 1) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := 2 - ε^2) (by linear_combination (-10*ε*c + 5*c) * h + (1) * hc)) (unit_of (y := ε^2 + ε + 2) (by linear_combination (-10*ε*c - 5*c) * h + (-ε^2 - ε - 1) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := 3*ε^2 + 4*ε + 3) (by linear_combination (ε*(30*c - 3) + 25*c - 1) * h + (2*ε^2 + 3*ε + 2) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem fiveTwo_r2 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε - 1) + cls (ε + 2) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := -ε^2) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := (7*ε^2 - 7*ε + 14) * c ^ 1) (by linear_combination (7*c) * h + (1) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := ε^2 - 1) (by linear_combination (-ε) * h + (0) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r3 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + ε - 1) + cls (-ε^2 - ε + 2) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := ε^2 + 2*ε + 1) (by linear_combination (ε + 2) * h + (0) * hc)) (unit_of (y := (14*ε^2 + 21*ε + 28) * c ^ 1) (by linear_combination (-14*ε*c - 21*c) * h + (1) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := -ε^2 - 2*ε - 2) (by linear_combination (-1) * h + (0) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r4 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((15*ε^2 + 25*ε + 5) * c ^ 1) + cls ((-15*ε^2 - 25*ε + 30) * c ^ 1) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := ε^2 + 2*ε - 1) (by linear_combination (15*ε*c + 40*c) * h + (1) * hc)) (unit_of (y := 4*ε^2 + 7*ε + 6) (by linear_combination (-60*ε*c - 145*c) * h + (-4*ε^2 - 7*ε - 5) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := (49*ε^2 + 56*ε + 28) * c ^ 1) (by linear_combination (ε*(735*c^2 - 49*c) + 1330*c^2 - 7*c) * h + (21*ε^2*c + 49*ε*c + 42*c + 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem fiveTwo_r5 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((-25*ε^2 - 30*ε + 15) * c ^ 1) + cls ((25*ε^2 + 30*ε + 20) * c ^ 1) = cls (-ε^2 - ε + 1) + cls (ε^2 + ε) :=
  refl_eq (unit_of (y := (-21*ε^2 - 49*ε - 7) * c ^ 1) (by linear_combination (525*ε*c^2 + 1330*c^2) * h + (35*c + 1) * hc)) (unit_of (y := -2*ε^2 + ε + 1) (by linear_combination (-50*ε*c + 15*c) * h + (2*ε^2 - ε) * hc)) (unit_of (y := -ε^2 - 2*ε - 1) (by linear_combination (ε + 2) * h + (0) * hc)) (unit_of (y := ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := -ε^2 - ε - 2) (by linear_combination (ε*(25*c - 1) + 30*c - 1) * h + (ε^2 + 2*ε) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem fiveTwo_r6 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε^2 - ε + 1) + cls (ε^2 + ε) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := -ε^2 - 2*ε - 1) (by linear_combination (ε + 2) * h + (0) * hc)) (unit_of (y := ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := (-7*ε^2 - 28*ε - 14) * c ^ 1) (by linear_combination (14*ε*c + 49*c) * h + (1) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r7 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((14*ε^2 + 21*ε - 7) * c ^ 1) + cls ((-14*ε^2 - 21*ε + 42) * c ^ 1) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := ε^2 + 2*ε) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)) (unit_of (y := (15*ε^2 + 25*ε + 40) * c ^ 1) (by linear_combination (-210*ε*c^2 - 455*c^2) * h + (-15*ε^2*c - 25*ε*c - 5*c + 1) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := -3*ε^2 - 6*ε - 5) (by linear_combination (ε*(3 - 42*c) - 105*c + 3) * h + (-2*ε^2 - 3*ε - 2) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem fiveTwo_r8 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε^2 - ε) + cls (ε^2 + ε + 1) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := -ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := 1 - ε^2) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := (5*ε^2 - 15*ε - 10) * c ^ 1) (by linear_combination (-10*ε*c + 35*c) * h + (1) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r9 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-2*ε^2 - 3*ε - 2) + cls (2*ε^2 + 3*ε + 3) = cls (ε^2 - ε) + cls (-ε^2 + ε + 1) :=
  refl_eq (unit_of (y := ε^2 - ε) (by linear_combination (1 - 2*ε) * h + (0) * hc)) (unit_of (y := (-21*ε^2 - 14*ε + 28) * c ^ 1) (by linear_combination (-42*ε*c - 49*c) * h + (1) * hc)) (unit_of (y := -2*ε^2 - 3*ε - 2) (by linear_combination (1 - 2*ε) * h + (0) * hc)) (unit_of (y := (21*ε^2 + 14*ε + 7) * c ^ 1) (by linear_combination (-21*ε*c + 28*c) * h + (1) * hc)) (unit_of (y := (8*ε^2 - 3*ε - 9) * c ^ 1) (by linear_combination (-24*ε*c + 17*c) * h + (1) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r10 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 - ε) + cls (-ε^2 + ε + 1) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := -2*ε^2 - 3*ε - 2) (by linear_combination (1 - 2*ε) * h + (0) * hc)) (unit_of (y := (21*ε^2 + 14*ε + 7) * c ^ 1) (by linear_combination (-21*ε*c + 28*c) * h + (1) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h + (0) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r11 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((21*ε^2 + 14*ε + 7) * c ^ 1) + cls ((-21*ε^2 - 14*ε + 28) * c ^ 1) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := -ε^2 + ε + 1) (by linear_combination (-21*ε*c + 28*c) * h + (1) * hc)) (unit_of (y := 2*ε^2 + 3*ε + 3) (by linear_combination (-42*ε*c - 49*c) * h + (-2*ε^2 - 3*ε - 2) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := 2*ε^2 + 2*ε + 1) (by linear_combination (ε*(42*c - 2) + 28*c) * h + (ε^2 + 2*ε + 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem fiveTwo_r12 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε) + cls (1 - ε) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := ε^2 + ε) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h + (0) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := 2*ε^2 + 3*ε + 2) (by linear_combination (1 - 2*ε) * h + (0) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r13 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((-5*ε^2 - 20*ε + 10) * c ^ 1) + cls ((5*ε^2 + 20*ε + 25) * c ^ 1) = cls (ε^2 - ε) + cls (-ε^2 + ε + 1) :=
  refl_eq (unit_of (y := -2*ε^2 - 3*ε - 1) (by linear_combination (10*ε*c + 45*c) * h + (1) * hc)) (unit_of (y := ε^2 - ε + 1) (by linear_combination (5*ε*c + 10*c) * h + (-ε^2 + ε) * hc)) (unit_of (y := -2*ε^2 - 3*ε - 2) (by linear_combination (1 - 2*ε) * h + (0) * hc)) (unit_of (y := (21*ε^2 + 14*ε + 7) * c ^ 1) (by linear_combination (-21*ε*c + 28*c) * h + (1) * hc)) (unit_of (y := -7*ε^2 - 13*ε - 10) (by linear_combination (ε*(35*c + 7) + 170*c - 1) * h + (2*ε^2 + 3*ε + 2) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem fiveTwo_r14 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((-5*ε^2 + 15*ε + 10) * c ^ 1) + cls ((5*ε^2 - 15*ε + 25) * c ^ 1) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := 2*ε^2 + ε) (by linear_combination (-10*ε*c + 35*c) * h + (1) * hc)) (unit_of (y := (7*ε^2 + 28*ε + 49) * c ^ 1) (by linear_combination (35*ε*c^2) * h + (-7*ε^2*c - 28*ε*c - 14*c + 1) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := -7*ε^2 - 13*ε - 10) (by linear_combination (ε*(35*c + 7) - 75*c + 6) * h + (-4*ε^2 - 7*ε - 5) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem fiveTwo_r15 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((13*ε^2 + 17*ε + 16) * c ^ 1) + cls ((-13*ε^2 - 17*ε + 19) * c ^ 1) = cls (ε^2 + 1) + cls (-ε^2) :=
  refl_eq (unit_of (y := -4*ε^2 - ε + 4) (by linear_combination (-52*ε*c - 29*c) * h + (1) * hc)) (unit_of (y := -9*ε^2 - 16*ε - 11) (by linear_combination (117*ε*c + 244*c) * h + (9*ε^2 + 16*ε + 12) * hc)) (unit_of (y := (-7*ε^2 + 7*ε + 21) * c ^ 1) (by linear_combination (-7*ε*c + 14*c) * h + (1) * hc)) (unit_of (y := -ε - 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := (-5*ε^2 - 30*ε - 40) * c ^ 1) (by linear_combination (ε*(-65*c^2 + 5*c) - 410*c^2 + 25*c) * h + (-20*ε^2*c - 35*ε*c - 30*c + 1) * hc))
    (by linear_combination (0) * h + (-1) * hc) (by ring)

private theorem fiveTwo_r16 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + 1) + cls (-ε^2) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := (-7*ε^2 + 7*ε + 21) * c ^ 1) (by linear_combination (-7*ε*c + 14*c) * h + (1) * hc)) (unit_of (y := -ε - 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := 1) (by ring))
    (by ring) (by ring)

private theorem fiveTwo_r17 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((250*ε^2 + 475*ε + 550) * c ^ 2) + cls ((-250*ε^2 - 475*ε + 675) * c ^ 2) = cls (ε^2) + cls (1 - ε^2) :=
  refl_eq (unit_of (y := -ε^2 - 3*ε + 4) (by linear_combination (-250*ε*c^2 - 975*c^2) * h + (35*c + 1) * hc)) (unit_of (y := (63*ε^2 + 112*ε + 126) * c ^ 1) (by linear_combination (-15750*ε*c^3 - 42175*c^3) * h + (-2205*ε^2*c^2 - 63*ε^2*c - 3920*ε*c^2 - 112*ε*c - 3185*c^2 - 91*c + 1) * hc)) (unit_of (y := ε + 1) (by linear_combination (1) * h + (0) * hc)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (unit_of (y := (56*ε^2 + 63*ε + 42) * c ^ 1) (by linear_combination (ε*(14000*c^3 - 56*c) + 28350*c^3 - 7*c) * h + (1225*ε^2*c^2 + 35*ε^2*c + 1960*ε*c^2 + 56*ε*c + 1470*c^2 + 42*c + 1) * hc))
    (by linear_combination (0) * h + (-35*c - 1) * hc) (by ring)

private theorem fiveTwo_rs {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (6 : ℕ) • (cls (ε^2) + cls (1 - ε^2)) = 0 :=
  refl_six (x' := ε + 1) (by linear_combination (1) * h + (0) * hc) (unit_of (y := (14*ε^2 + 21*ε + 28) * c ^ 1) (by linear_combination (-14*ε^3*c - 7*ε^2*c - 21*ε*c + 7*c) * h + (1) * hc)) (unit_of (y := (5*ε^2 + 20*ε + 25) * c ^ 1) (by linear_combination (-5*ε^3*c - 15*ε^2*c + 35*c) * h + (1) * hc))
    (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h + (0) * hc)) (by ring)

/-! ### The sum -/

/-- **The knot `5₂` from its braid word.** The thirty tiles of the diagram have the class of three tetrahedra of the shape
`1 - ε² = ε³`, up to `6`. -/
theorem fiveTwo_diagramClass {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hu : IsUnit (35 : F)) :
    (6 : ℕ) • (diagramClass fiveTwo (fiveTwoPoint ε) - ((3 : ℕ) • cls (1 - ε^2))) = 0 := by
  obtain ⟨c, hc0⟩ := hu.exists_right_inv
  have hc : 35 * c - 1 = 0 := by linear_combination hc0
  have hs : diagramClass fiveTwo (fiveTwoPoint ε) =
      crossingClass (fiveTwo 0) (fiveTwoPoint ε) + crossingClass (fiveTwo 1) (fiveTwoPoint ε) + crossingClass (fiveTwo 2) (fiveTwoPoint ε) + crossingClass (fiveTwo 3) (fiveTwoPoint ε) - crossingClass (fiveTwo 4) (fiveTwoPoint ε) + crossingClass (fiveTwo 5) (fiveTwoPoint ε) := by
    simp only [diagramClass, Fin.sum_univ_succ, Fin.sum_univ_zero]
    simp [fiveTwo_0, fiveTwo_1, fiveTwo_2, fiveTwo_3, fiveTwo_4, fiveTwo_5, sub_eq_add_neg, add_assoc]
  rw [hs, fiveTwo_c0 h hc, fiveTwo_c1 h hc, fiveTwo_c2 h hc, fiveTwo_c3 h hc, fiveTwo_c4 h hc, fiveTwo_c5 h hc]
  linear_combination (norm := module) (2 : ℤ) • fiveTwo_f0 h hc + (2 : ℤ) • fiveTwo_f1 h hc + (-4 : ℤ) • fiveTwo_f2 h hc + (-2 : ℤ) • fiveTwo_f3 h hc +
    (2 : ℤ) • fiveTwo_f4 h hc + (4 : ℤ) • fiveTwo_f5 h hc + (-8 : ℤ) • fiveTwo_f6 h hc + (-6 : ℤ) • fiveTwo_f7 h hc +
    (2 : ℤ) • fiveTwo_f8 h hc + (2 : ℤ) • fiveTwo_f9 h hc + (1 : ℤ) • fiveTwo_i0 h hc + (-1 : ℤ) • fiveTwo_i1 h hc +
    (-1 : ℤ) • fiveTwo_i2 h hc + (2 : ℤ) • fiveTwo_i3 h hc + (-5 : ℤ) • fiveTwo_i4 h hc + (-2 : ℤ) • fiveTwo_i5 h hc +
    (2 : ℤ) • fiveTwo_i6 h hc + (-1 : ℤ) • fiveTwo_i7 h hc + (-5 : ℤ) • fiveTwo_i8 h hc + (1 : ℤ) • fiveTwo_i9 h hc +
    (-10 : ℤ) • fiveTwo_i10 h hc + (-1 : ℤ) • fiveTwo_i11 h hc + (2 : ℤ) • fiveTwo_i12 h hc + (2 : ℤ) • fiveTwo_i13 h hc +
    (3 : ℤ) • fiveTwo_i14 h hc + (3 : ℤ) • fiveTwo_i15 h hc + (2 : ℤ) • fiveTwo_i16 h hc + (2 : ℤ) • fiveTwo_i17 h hc +
    (-1 : ℤ) • fiveTwo_i18 h hc + (3 : ℤ) • fiveTwo_i19 h hc + (-1 : ℤ) • fiveTwo_i20 h hc + (-1 : ℤ) • fiveTwo_i21 h hc +
    (-2 : ℤ) • fiveTwo_r0 h hc + (2 : ℤ) • fiveTwo_r1 h hc + (2 : ℤ) • fiveTwo_r2 h hc + (8 : ℤ) • fiveTwo_r3 h hc +
    (6 : ℤ) • fiveTwo_r4 h hc + (2 : ℤ) • fiveTwo_r5 h hc + (2 : ℤ) • fiveTwo_r6 h hc + (4 : ℤ) • fiveTwo_r7 h hc +
    (20 : ℤ) • fiveTwo_r8 h hc + (-4 : ℤ) • fiveTwo_r9 h hc + (-8 : ℤ) • fiveTwo_r10 h hc + (-12 : ℤ) • fiveTwo_r11 h hc +
    (-6 : ℤ) • fiveTwo_r12 h hc + (-4 : ℤ) • fiveTwo_r13 h hc + (2 : ℤ) • fiveTwo_r14 h hc + (2 : ℤ) • fiveTwo_r15 h hc +
    (2 : ℤ) • fiveTwo_r16 h hc + (2 : ℤ) • fiveTwo_r17 h hc + (3 : ℤ) • fiveTwo_rs h hc

end

end QOU.Archimedean.DiagramBlochClass
