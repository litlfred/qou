import QOU.MassTheory.DiagramBlochClass

/-!
# The Bloch class of the knot `5₂` from its braid word

`fiveTwo_diagramClass`: the thirty tiles of the closed braid `σ₁³ σ₂ σ₁⁻¹ σ₂` have the class `2 [ε³] - [1 - ε³]`, over every
commutative ring with `ε³ + ε² - 1 = 0` in which `35` is a unit.

This is `3 [ε³] - c` with `c = [ε³] + [1 - ε³]`. So up to `c` it is the class of the known ideal triangulation by three
tetrahedra, which is not used in the computation. The proof
writes the difference as a sum of five-term relations and of the relations for `1/z` and `1 - z`, with integer
coefficients, so the equality is exact.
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
  · simp only [fiveTwo_0, fiveTwoPoint_5]; linear_combination (1) * h
  · simp only [fiveTwo_0, fiveTwoPoint_5]; linear_combination (14*c) * h
  · simp only [fiveTwo_0, fiveTwoPoint_0]; linear_combination (14*ε*c - 7*c) * h + (-ε - 1) * hc
  · simp only [fiveTwo_0, fiveTwoPoint_1, fiveTwoPoint_2]; linear_combination (-21*ε^3*c - 14*ε^2*c + 35*ε*c - 35*c) * h + (ε^2 + ε - 1) * hc
  · simp only [fiveTwo_0, fiveTwoPoint_2]; ring
  · simp only [fiveTwo_0, fiveTwoPoint_2]; ring

private theorem fiveTwo_c1 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 1) (fiveTwoPoint ε) = cls (-ε - 1) + cls (-ε^2 + ε + 1) + cls ((-21*ε^2 + 21*ε + 28) * c ^ 1) - cls ((-21*ε^2 - 49*ε - 7) * c ^ 1) - cls (ε^2 + 2*ε - 1) := by
  refine crossingClass_eq (b := -1) (l := (-21*ε^2 - 14*ε - 7) * c ^ 1) (r := ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_1, fiveTwoPoint_2]; ring
  · simp only [fiveTwo_1, fiveTwoPoint_0]; linear_combination (-21*ε*c + 28*c) * h + (1) * hc
  · simp only [fiveTwo_1, fiveTwoPoint_5]; linear_combination (1) * h
  · simp only [fiveTwo_1, fiveTwoPoint_5]; ring
  · simp only [fiveTwo_1, fiveTwoPoint_0]; ring
  · simp only [fiveTwo_1, fiveTwoPoint_2, fiveTwoPoint_3]; linear_combination (42*ε^3*c + 7*ε^2*c + 21*ε*c + 28*c) * h
  · simp only [fiveTwo_1, fiveTwoPoint_3]; linear_combination (-42*ε*c - 7*c) * h
  · simp only [fiveTwo_1, fiveTwoPoint_3]; linear_combination (2*ε - 1) * h

private theorem fiveTwo_c2 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 2) (fiveTwoPoint ε) = cls ((15*ε^2 + 25*ε + 5) * c ^ 1) + cls ((-25*ε^2 - 30*ε + 15) * c ^ 1) + cls ((-14*ε^2 - 21*ε + 42) * c ^ 1) - cls ((14*ε^2 + 21*ε - 7) * c ^ 1) - cls (-ε^2 - ε + 1) := by
  refine crossingClass_eq (b := (-5*ε^2 + 15*ε + 10) * c ^ 1) (l := (-21*ε^2 - 14*ε - 7) * c ^ 1) (r := ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_2, fiveTwoPoint_3]; linear_combination (-10*ε*c + 35*c) * h + (1) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_0]; linear_combination (-21*ε*c + 28*c) * h + (1) * hc
  · simp only [fiveTwo_2, fiveTwoPoint_5]; linear_combination (1) * h
  · simp only [fiveTwo_2, fiveTwoPoint_5]; linear_combination (-5*c) * h
  · simp only [fiveTwo_2, fiveTwoPoint_0]; linear_combination (-5*ε*c + 25*c) * h
  · simp only [fiveTwo_2, fiveTwoPoint_3, fiveTwoPoint_4]; linear_combination (42*ε^5*c + 7*ε^4*c + 21*ε^3*c + 28*ε^2*c - 21*ε*c + 42*c) * h
  · simp only [fiveTwo_2, fiveTwoPoint_4]; linear_combination (21*ε*c - 7*c) * h
  · simp only [fiveTwo_2, fiveTwoPoint_4]; linear_combination (1 - ε) * h

private theorem fiveTwo_c3 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 3) (fiveTwoPoint ε) = cls (ε^2 + ε) + cls (-ε^2 - ε + 1) + cls (-ε^2 - ε) - cls (-ε - 1) - cls (1 - ε^2) := by
  refine crossingClass_eq (b := ε^2) (l := -ε - 1) (r := 1 - ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_3, fiveTwoPoint_5]; linear_combination (1) * h
  · simp only [fiveTwo_3, fiveTwoPoint_4]; linear_combination (1) * h
  · simp only [fiveTwo_3, fiveTwoPoint_7]; linear_combination (-ε) * h
  · simp only [fiveTwo_3, fiveTwoPoint_7]; linear_combination (ε) * h
  · simp only [fiveTwo_3, fiveTwoPoint_4]; linear_combination (1 - ε) * h
  · simp only [fiveTwo_3, fiveTwoPoint_5, fiveTwoPoint_6]; linear_combination (ε + 1) * h
  · simp only [fiveTwo_3, fiveTwoPoint_6]; ring
  · simp only [fiveTwo_3, fiveTwoPoint_6]; ring

private theorem fiveTwo_c4 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 4) (fiveTwoPoint ε) = cls (-ε - 1) + cls (ε^2 + 2*ε) + cls (ε^2 + ε - 1) - cls (-ε^2) - cls (-ε^2 - ε + 2) := by
  refine crossingClass_eq (b := -ε - 1) (l := (-21*ε^2 - 14*ε - 7) * c ^ 1) (r := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_4, fiveTwoPoint_4]; linear_combination (1) * h
  · simp only [fiveTwo_4, fiveTwoPoint_0]; linear_combination (-21*ε*c + 28*c) * h + (1) * hc
  · simp only [fiveTwo_4, fiveTwoPoint_6]; ring
  · simp only [fiveTwo_4, fiveTwoPoint_6]; ring
  · simp only [fiveTwo_4, fiveTwoPoint_0]; linear_combination (-1) * h
  · simp only [fiveTwo_4, fiveTwoPoint_1, fiveTwoPoint_4]; linear_combination (-21*ε^3*c - 14*ε^2*c + 35*ε*c - 35*c) * h + (ε^2 + ε - 1) * hc
  · simp only [fiveTwo_4, fiveTwoPoint_1]; linear_combination (21*ε*c + 14*c) * h + (-ε^2) * hc
  · simp only [fiveTwo_4, fiveTwoPoint_1]; ring

private theorem fiveTwo_c5 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    crossingClass (fiveTwo 5) (fiveTwoPoint ε) = cls (ε^2 + ε + 1) + cls (-ε^2 - ε + 2) + cls ((7*ε^2 + 28*ε + 14) * c ^ 1) - cls ((21*ε^2 + 49*ε + 42) * c ^ 1) - cls (ε) := by
  refine crossingClass_eq (b := 1) (l := (14*ε^2 + 21*ε + 28) * c ^ 1) (r := 1 - ε^2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · simp only [fiveTwo_5, fiveTwoPoint_6]; ring
  · simp only [fiveTwo_5, fiveTwoPoint_1]; linear_combination (-14*ε*c - 21*c) * h + (1) * hc
  · simp only [fiveTwo_5, fiveTwoPoint_7]; linear_combination (-ε) * h
  · simp only [fiveTwo_5, fiveTwoPoint_7]; ring
  · simp only [fiveTwo_5, fiveTwoPoint_1]; ring
  · simp only [fiveTwo_5, fiveTwoPoint_5, fiveTwoPoint_6]; linear_combination (-14*ε^2*c - 21*ε*c - 14*c) * h
  · simp only [fiveTwo_5, fiveTwoPoint_5]; linear_combination (14*c) * h
  · simp only [fiveTwo_5, fiveTwoPoint_5]; linear_combination (-1) * h

private theorem fiveTwo_f0 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε) + cls (ε) + cls (ε^2) = cls (ε^2) + cls (1 - ε^2) := by
  have e := five_term (x := ε) (y := ε^2) (t := ε) (s := ε^2)
    ⟨(unit_of (y := ε^2 + ε) (by linear_combination (1) * h)), (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h)),
      (unit_of (y := ε + 1) (by linear_combination (1) * h)), (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h)), (unit_of (y := 2*ε^2 + 3*ε + 2) (by linear_combination (1 - 2*ε) * h))⟩
    (by ring) (by linear_combination (1 - ε) * h)
  rwa [show (ε) * (ε^2) = 1 - ε^2 by linear_combination (1) * h] at e

private theorem fiveTwo_f1 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε^2) + cls (ε^2 + ε) + cls (2*ε^2 + ε - 1) = cls (-ε) + cls (-ε^2 + ε + 1) := by
  have e := five_term (x := -ε^2) (y := -ε) (t := ε^2 + ε) (s := 2*ε^2 + ε - 1)
    ⟨(unit_of (y := -ε - 1) (by linear_combination (1) * h)), (unit_of (y := (-7*ε^2 + 7*ε + 21) * c ^ 1) (by linear_combination (-7*ε*c + 14*c) * h + (1) * hc)),
      (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h)), (unit_of (y := ε^2) (by linear_combination (1) * h)), (unit_of (y := 2*ε^2 + 3*ε + 2) (by linear_combination (1 - 2*ε) * h))⟩
    (by linear_combination (-ε) * h) (by linear_combination (2) * h)
  rwa [show (ε^2 + ε) * (2*ε^2 + ε - 1) = -ε^2 + ε + 1 by linear_combination (2*ε + 1) * h] at e

private theorem fiveTwo_f2 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε) + cls (ε^2 + 2*ε - 1) + cls (ε^2 + ε) = cls (ε^2 - ε + 1) + cls (2 - ε^2) := by
  have e := five_term (x := ε) (y := ε^2 - ε + 1) (t := ε^2 + 2*ε - 1) (s := ε^2 + ε)
    ⟨(unit_of (y := ε^2 + ε) (by linear_combination (1) * h)), (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h)),
      (unit_of (y := (5*ε^2 + 20*ε + 25) * c ^ 1) (by linear_combination (5*ε*c + 10*c) * h + (1) * hc)), (unit_of (y := 2*ε^2 + 3*ε + 2) (by linear_combination (1 - 2*ε) * h)), (unit_of (y := -5*ε^2 - 9*ε - 7) (by linear_combination (5*ε - 6) * h))⟩
    (by linear_combination (1) * h) (by linear_combination (1 - ε) * h)
  rwa [show (ε^2 + 2*ε - 1) * (ε^2 + ε) = 2 - ε^2 by linear_combination (ε + 2) * h] at e

private theorem fiveTwo_f3 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε - 1) + cls (-ε^2 + ε) + cls (ε^2 + 2*ε) = cls (-ε^2 - ε + 1) + cls (2*ε^2 - ε) := by
  have e := five_term (x := -ε - 1) (y := -ε^2 - ε + 1) (t := -ε^2 + ε) (s := ε^2 + 2*ε)
    ⟨(unit_of (y := -ε^2) (by linear_combination (1) * h)), (unit_of (y := (7*ε^2 - 7*ε + 14) * c ^ 1) (by linear_combination (7*c) * h + (1) * hc)),
      (unit_of (y := -ε^2 - 2*ε - 1) (by linear_combination (ε + 2) * h)), (unit_of (y := ε) (by linear_combination (1) * h)), (unit_of (y := (-10*ε^2 - 5*ε - 15) * c ^ 1) (by linear_combination (-10*ε*c + 5*c) * h + (1) * hc))⟩
    (by linear_combination (1) * h) (by linear_combination (ε + 2) * h)
  rwa [show (-ε^2 + ε) * (ε^2 + 2*ε) = 2*ε^2 - ε by linear_combination (-ε) * h] at e

private theorem fiveTwo_f4 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε + 1) + cls (ε^2 + ε - 1) + cls (-ε - 1) = cls (ε^2) + cls (-ε^2) := by
  have e := five_term (x := ε + 1) (y := ε^2) (t := ε^2 + ε - 1) (s := -ε - 1)
    ⟨(unit_of (y := ε^2) (by linear_combination (1) * h)), (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h)),
      (unit_of (y := ε + 1) (by linear_combination (1) * h)), (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h)), (unit_of (y := (21*ε^2 + 14*ε + 7) * c ^ 1) (by linear_combination (-21*ε*c + 28*c) * h + (1) * hc))⟩
    (by linear_combination (1) * h) (by linear_combination (1) * h)
  rwa [show (ε^2 + ε - 1) * (-ε - 1) = -ε^2 by linear_combination (-1) * h] at e

private theorem fiveTwo_f5 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (2*ε^2 - ε) + cls (-ε^2 - ε - 1) + cls (ε^2 + ε - 1) = cls (-2*ε^2 - ε + 1) + cls (-ε) := by
  have e := five_term (x := 2*ε^2 - ε) (y := -2*ε^2 - ε + 1) (t := -ε^2 - ε - 1) (s := ε^2 + ε - 1)
    ⟨(unit_of (y := (21*ε^2 + 49*ε + 42) * c ^ 1) (by linear_combination (42*ε*c + 35*c) * h + (1) * hc)), (unit_of (y := (25*ε^2 + 30*ε + 20) * c ^ 1) (by linear_combination (-50*ε*c + 15*c) * h + (1) * hc)),
      (unit_of (y := (-7*ε^2 - 28*ε - 14) * c ^ 1) (by linear_combination (14*ε*c + 49*c) * h + (1) * hc)), (unit_of (y := (-5*ε^2 + 15*ε + 10) * c ^ 1) (by linear_combination (-10*ε*c + 35*c) * h + (1) * hc)), (unit_of (y := (4*ε^2 + 16*ε + 13) * c ^ 1) (by linear_combination (16*ε*c + 48*c) * h + (1) * hc))⟩
    (by linear_combination (1 - 2*ε) * h) (by linear_combination (2*ε + 1) * h)
  rwa [show (-ε^2 - ε - 1) * (ε^2 + ε - 1) = -ε by linear_combination (-ε - 1) * h] at e

private theorem fiveTwo_f6 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2) + cls (2*ε^2 + ε) + cls (-2*ε^2 - 3*ε - 2) = cls (ε^2 + 2*ε - 1) + cls (-3*ε^2 - 6*ε - 4) := by
  have e := five_term (x := ε^2) (y := ε^2 + 2*ε - 1) (t := 2*ε^2 + ε) (s := -2*ε^2 - 3*ε - 2)
    ⟨(unit_of (y := ε + 1) (by linear_combination (1) * h)), (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h)),
      (unit_of (y := (15*ε^2 + 25*ε + 5) * c ^ 1) (by linear_combination (15*ε*c + 40*c) * h + (1) * hc)), (unit_of (y := -4*ε^2 - 7*ε - 5) (by linear_combination (4*ε + 11) * h)), (unit_of (y := (-28*ε^2 - 42*ε - 21) * c ^ 1) (by linear_combination (56*c) * h + (1) * hc))⟩
    (by linear_combination (2*ε - 1) * h) (by linear_combination (2*ε + 5) * h)
  rwa [show (2*ε^2 + ε) * (-2*ε^2 - 3*ε - 2) = -3*ε^2 - 6*ε - 4 by linear_combination (-4*ε - 4) * h] at e

private theorem fiveTwo_i0 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    (2 : ℕ) • (cls ((14*ε^2 + 21*ε - 7) * c ^ 1) + cls (ε^2 + 2*ε)) = 0 :=
  inv_two (a := ε) (unit_of (y := ε^2 + ε) (by linear_combination (1) * h)) (unit_of (y := ε^2 + 2*ε + 2) (by linear_combination (-1) * h)) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)
    (unit_of (y := (15*ε^2 + 25*ε + 40) * c ^ 1) (by linear_combination (-210*ε*c^2 - 455*c^2) * h + (-15*ε^2*c - 25*ε*c - 5*c + 1) * hc)) (unit_of (y := ε^2 + 1) (by linear_combination (-14*ε^2*c - 7*ε*c) * h + (-ε^2) * hc))

private theorem fiveTwo_r0 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2) + cls (1 - ε^2) = cls (ε^2 + ε) + cls (-ε^2 - ε + 1) :=
  refl_eq (unit_of (y := ε + 1) (by linear_combination (1) * h)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h)) (unit_of (y := ε) (by linear_combination (1) * h)) (unit_of (y := -ε^2 - 2*ε - 1) (by linear_combination (ε + 2) * h)) (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h))
    (by ring) (by ring)

private theorem fiveTwo_r1 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2) + cls (1 - ε^2) = cls (-ε^2 - ε) + cls (ε^2 + ε + 1) :=
  refl_eq (unit_of (y := ε + 1) (by linear_combination (1) * h)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h)) (unit_of (y := -ε) (by linear_combination (1) * h)) (unit_of (y := 1 - ε^2) (by linear_combination (-ε) * h)) (unit_of (y := (-5*ε^2 + 15*ε + 10) * c ^ 1) (by linear_combination (-10*ε*c + 35*c) * h + (1) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r2 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2) + cls (1 - ε^2) = cls (2*ε^2 - ε) + cls (-2*ε^2 + ε + 1) :=
  refl_eq (unit_of (y := ε + 1) (by linear_combination (1) * h)) (unit_of (y := ε^2 + ε + 1) (by linear_combination (-ε) * h)) (unit_of (y := (21*ε^2 + 49*ε + 42) * c ^ 1) (by linear_combination (42*ε*c + 35*c) * h + (1) * hc)) (unit_of (y := (25*ε^2 + 30*ε + 20) * c ^ 1) (by linear_combination (-50*ε*c + 15*c) * h + (1) * hc)) (unit_of (y := 2*ε^2 + 3*ε + 2) (by linear_combination (1 - 2*ε) * h))
    (by ring) (by ring)

private theorem fiveTwo_r3 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε) + cls (ε + 1) = cls (-ε^2 - ε) + cls (ε^2 + ε + 1) :=
  refl_eq (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h)) (unit_of (y := ε^2) (by linear_combination (1) * h)) (unit_of (y := -ε) (by linear_combination (1) * h)) (unit_of (y := 1 - ε^2) (by linear_combination (-ε) * h)) (unit_of (y := ε + 1) (by linear_combination (1) * h))
    (by ring) (by ring)

private theorem fiveTwo_r4 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 - 1) + cls (2 - ε^2) = cls ((21*ε^2 - 21*ε + 7) * c ^ 1) + cls ((-21*ε^2 + 21*ε + 28) * c ^ 1) :=
  refl_eq (unit_of (y := -ε^2 - ε - 1) (by linear_combination (-ε) * h)) (unit_of (y := (10*ε^2 + 5*ε + 15) * c ^ 1) (by linear_combination (-10*ε*c + 5*c) * h + (1) * hc)) (unit_of (y := 3*ε^2 + 6*ε + 5) (by linear_combination (63*ε*c) * h + (1) * hc)) (unit_of (y := (30*ε^2 + 15*ε + 10) * c ^ 1) (by linear_combination (-630*ε*c^2 + 945*c^2) * h + (-30*ε^2*c - 15*ε*c + 25*c + 1) * hc)) (unit_of (y := (-15*ε^2 - 25*ε - 40) * c ^ 1) (by linear_combination (ε*(315*c^2 - 15*c) - 105*c^2 - 10*c) * h + (15*ε^2*c - 10*ε*c + 5*c + 1) * hc))
    (by ring) (by linear_combination (-1) * hc)

private theorem fiveTwo_r5 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-ε^2 + ε) + cls (ε^2 - ε + 1) = cls (ε^2 + ε - 1) + cls (-ε^2 - ε + 2) :=
  refl_eq (unit_of (y := 2*ε^2 + 3*ε + 2) (by linear_combination (1 - 2*ε) * h)) (unit_of (y := (5*ε^2 + 20*ε + 25) * c ^ 1) (by linear_combination (5*ε*c + 10*c) * h + (1) * hc)) (unit_of (y := ε^2 + 2*ε + 1) (by linear_combination (ε + 2) * h)) (unit_of (y := (14*ε^2 + 21*ε + 28) * c ^ 1) (by linear_combination (-14*ε*c - 21*c) * h + (1) * hc)) (unit_of (y := -2*ε^2 - 4*ε - 3) (by linear_combination (4*ε + 4) * h))
    (by ring) (by ring)

private theorem fiveTwo_r6 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + ε - 1) + cls (-ε^2 - ε + 2) = cls (-2*ε^2 - 3*ε - 2) + cls (2*ε^2 + 3*ε + 3) :=
  refl_eq (unit_of (y := ε^2 + 2*ε + 1) (by linear_combination (ε + 2) * h)) (unit_of (y := (14*ε^2 + 21*ε + 28) * c ^ 1) (by linear_combination (-14*ε*c - 21*c) * h + (1) * hc)) (unit_of (y := ε^2 - ε) (by linear_combination (1 - 2*ε) * h)) (unit_of (y := (-21*ε^2 - 14*ε + 28) * c ^ 1) (by linear_combination (-42*ε*c - 49*c) * h + (1) * hc)) (unit_of (y := (49*ε^2 + 441*ε - 147) * c ^ 2) (by linear_combination (147*ε*c^2 + 1372*c^2) * h + (35*c + 1) * hc))
    (by ring) (by ring)

private theorem fiveTwo_r7 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (2*ε^2 + ε) + cls (-2*ε^2 - ε + 1) = cls ((25*ε^2 + 30*ε + 20) * c ^ 1) + cls ((-25*ε^2 - 30*ε + 15) * c ^ 1) :=
  refl_eq (unit_of (y := (-5*ε^2 + 15*ε + 10) * c ^ 1) (by linear_combination (-10*ε*c + 35*c) * h + (1) * hc)) (unit_of (y := (-7*ε^2 - 28*ε - 14) * c ^ 1) (by linear_combination (14*ε*c + 49*c) * h + (1) * hc)) (unit_of (y := -2*ε^2 + ε + 1) (by linear_combination (-50*ε*c + 15*c) * h + (1) * hc)) (unit_of (y := (-21*ε^2 - 49*ε - 7) * c ^ 1) (by linear_combination (525*ε*c^2 + 1330*c^2) * h + (21*ε^2*c + 49*ε*c + 42*c + 1) * hc)) (unit_of (y := (28*ε^2 + 77*ε + 56) * c ^ 1) (by linear_combination (ε*(-700*c^2 + 56*c) - 2065*c^2 + 126*c) * h + (-63*ε^2*c - 112*ε*c - 91*c + 1) * hc))
    (by ring) (by linear_combination (-1) * hc)

private theorem fiveTwo_r8 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (-3*ε^2 - 6*ε - 4) + cls (3*ε^2 + 6*ε + 5) = cls ((-21*ε^2 - 49*ε - 7) * c ^ 1) + cls ((21*ε^2 + 49*ε + 42) * c ^ 1) :=
  refl_eq (unit_of (y := (-30*ε^2 - 15*ε + 25) * c ^ 1) (by linear_combination (90*ε*c + 135*c) * h + (1) * hc)) (unit_of (y := (21*ε^2 - 21*ε + 7) * c ^ 1) (by linear_combination (63*ε*c) * h + (1) * hc)) (unit_of (y := (-25*ε^2 - 30*ε + 15) * c ^ 1) (by linear_combination (525*ε*c^2 + 1330*c^2) * h + (35*c + 1) * hc)) (unit_of (y := 2*ε^2 - ε) (by linear_combination (42*ε*c + 35*c) * h + (-2*ε^2 + ε + 1) * hc)) (unit_of (y := (-25*ε^2 + 40*ε - 20) * c ^ 1) (by linear_combination (ε*(-525*c^2 + 75*c) + 140*c^2 - 45*c) * h + (35*ε^2*c - 35*ε*c + 1) * hc))
    (by ring) (by linear_combination (-1) * hc)

private theorem fiveTwo_r9 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls ((14*ε^2 + 21*ε - 7) * c ^ 1) + cls ((-14*ε^2 - 21*ε + 42) * c ^ 1) = cls ((21*ε^2 + 14*ε + 7) * c ^ 1) + cls ((-21*ε^2 - 14*ε + 28) * c ^ 1) :=
  refl_eq (unit_of (y := ε^2 + 2*ε) (by linear_combination (14*ε*c + 35*c) * h + (1) * hc)) (unit_of (y := (15*ε^2 + 25*ε + 40) * c ^ 1) (by linear_combination (-210*ε*c^2 - 455*c^2) * h + (-15*ε^2*c - 25*ε*c - 5*c + 1) * hc)) (unit_of (y := -ε^2 + ε + 1) (by linear_combination (-21*ε*c + 28*c) * h + (1) * hc)) (unit_of (y := 2*ε^2 + 3*ε + 3) (by linear_combination (-42*ε*c - 49*c) * h + (-2*ε^2 - 3*ε - 2) * hc)) (unit_of (y := -ε - 2) (by linear_combination (7*c) * h + (1) * hc))
    (by linear_combination (-1) * hc) (by linear_combination (-1) * hc)

private theorem fiveTwo_m0 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε + 1) + cls (ε^2) + (cls (ε^2 - 1) + cls (-ε^2 - ε - 1)) = cls (-ε) + cls (-ε^2 - ε) :=
  inv_mul (by linear_combination (1) * h) (by linear_combination (-ε) * h)
    (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h)) (unit_of (y := (10*ε^2 + 5*ε + 15) * c ^ 1) (by linear_combination (-10*ε*c + 5*c) * h + (1) * hc)) (unit_of (y := ε^2) (by linear_combination (1 - ε^2) * h))
    (by linear_combination (1) * h) (by linear_combination (-ε) * h)

private theorem fiveTwo_m1 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε + 1) + cls (ε^2) + (cls (2*ε^2 + 3*ε + 3) + cls ((-21*ε^2 - 14*ε + 28) * c ^ 1)) = cls (3*ε^2 + 6*ε + 5) + cls ((21*ε^2 - 21*ε + 7) * c ^ 1) :=
  inv_mul (by linear_combination (1) * h) (by linear_combination (-42*ε*c - 49*c) * h + (1) * hc)
    (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h)) (unit_of (y := ε^2 - ε) (by linear_combination (1 - 2*ε) * h)) (unit_of (y := (-30*ε^2 - 15*ε + 25) * c ^ 1) (by linear_combination (60*ε^2*c + 120*ε*c + 85*c) * h + (1) * hc))
    (by linear_combination (2) * h) (by linear_combination (-21*ε*c + 7*c) * h)

private theorem fiveTwo_m2 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε + 1) + cls (ε^2) + (cls ((15*ε^2 + 25*ε + 5) * c ^ 1) + cls (ε^2 + 2*ε - 1)) = cls ((25*ε^2 + 30*ε + 20) * c ^ 1) + cls (-2*ε^2 + ε + 1) :=
  inv_mul (by linear_combination (1) * h) (by linear_combination (15*ε*c + 40*c) * h + (1) * hc)
    (unit_of (y := -ε^2 - ε) (by linear_combination (1) * h)) (unit_of (y := 4*ε^2 + 7*ε + 6) (by linear_combination (-60*ε*c - 145*c) * h + (-4*ε^2 - 7*ε - 5) * hc)) (unit_of (y := (-21*ε^2 - 49*ε - 7) * c ^ 1) (by linear_combination (315*ε^2*c^2 + 1260*ε*c^2 + 1435*c^2) * h + (21*ε^2*c + 49*ε*c + 42*c + 1) * hc))
    (by linear_combination (15*c) * h) (by linear_combination (ε + 1) * h)

private theorem fiveTwo_m3 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (ε^2 + ε) + cls (ε) + (cls (ε^2 + ε) + cls (ε)) = cls (ε + 1) + cls (ε^2) :=
  inv_mul (by linear_combination (1) * h) (by linear_combination (1) * h)
    (unit_of (y := -ε^2 - 2*ε - 1) (by linear_combination (ε + 2) * h)) (unit_of (y := -ε^2 - 2*ε - 1) (by linear_combination (ε + 2) * h)) (unit_of (y := -ε^2 - ε) (by linear_combination (ε^3 + 2*ε^2 + ε + 1) * h))
    (by linear_combination (ε + 1) * h) (by ring)

private theorem fiveTwo_m4 {ε c : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hc : 35 * c - 1 = 0) :
    cls (2*ε^2 + ε - 1) + cls ((7*ε^2 + 28*ε + 14) * c ^ 1) + (cls ((21*ε^2 + 49*ε + 42) * c ^ 1) + cls (2*ε^2 - ε)) = cls (ε^2 + ε + 1) + cls (1 - ε^2) :=
  inv_mul (by linear_combination (14*ε*c + 49*c) * h + (1) * hc) (by linear_combination (42*ε*c + 35*c) * h + (1) * hc)
    (unit_of (y := 3*ε^2 + 5*ε + 4) (by linear_combination (-6*ε - 7) * h)) (unit_of (y := (-25*ε^2 - 30*ε + 15) * c ^ 1) (by linear_combination (525*ε*c^2 + 1330*c^2) * h + (25*ε^2*c + 30*ε*c + 20*c + 1) * hc)) (unit_of (y := -ε) (by linear_combination (42*ε^2*c + 77*ε*c + 35*c) * h + (ε + 1) * hc))
    (by linear_combination (42*ε*c + 77*c) * h + (ε^2 + ε + 1) * hc) (by linear_combination (14*ε*c + 35*c) * h + (1 - ε^2) * hc)

/-- **The class of the diagram**: the class of the thirty tiles is `2 [ε³] - [1 - ε³]`, if `35` is a unit. Here `ε³ = 1 - ε²`. -/
theorem fiveTwo_diagramClass {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (hu : IsUnit (35 : F)) :
    diagramClass fiveTwo (fiveTwoPoint ε) = (2 : ℕ) • cls (1 - ε^2) - cls (ε^2) := by
  obtain ⟨c, hc0⟩ := hu.exists_right_inv
  have hc : 35 * c - 1 = 0 := by linear_combination hc0
  have hs : diagramClass fiveTwo (fiveTwoPoint ε) =
      crossingClass (fiveTwo 0) (fiveTwoPoint ε) + crossingClass (fiveTwo 1) (fiveTwoPoint ε) + crossingClass (fiveTwo 2) (fiveTwoPoint ε) + crossingClass (fiveTwo 3) (fiveTwoPoint ε) - crossingClass (fiveTwo 4) (fiveTwoPoint ε) + crossingClass (fiveTwo 5) (fiveTwoPoint ε) := by
    simp only [diagramClass, Fin.sum_univ_succ, Fin.sum_univ_zero]
    simp [fiveTwo_0, fiveTwo_1, fiveTwo_2, fiveTwo_3, fiveTwo_4, fiveTwo_5, sub_eq_add_neg, add_assoc]
  rw [hs, fiveTwo_c0 h hc, fiveTwo_c1 h hc, fiveTwo_c2 h hc, fiveTwo_c3 h hc, fiveTwo_c4 h hc, fiveTwo_c5 h hc]
  linear_combination (norm := module) (-1 : ℤ) • fiveTwo_f0 h hc + (-1 : ℤ) • fiveTwo_f1 h hc + (-1 : ℤ) • fiveTwo_f2 h hc + (1 : ℤ) • fiveTwo_f3 h hc +
    (-1 : ℤ) • fiveTwo_f4 h hc + (-1 : ℤ) • fiveTwo_f5 h hc + (1 : ℤ) • fiveTwo_f6 h hc + (-1 : ℤ) • fiveTwo_i0 h hc +
    (-1 : ℤ) • fiveTwo_r0 h hc + (-1 : ℤ) • fiveTwo_r1 h hc + (-1 : ℤ) • fiveTwo_r2 h hc + (-1 : ℤ) • fiveTwo_r3 h hc +
    (-1 : ℤ) • fiveTwo_r4 h hc + (-1 : ℤ) • fiveTwo_r5 h hc + (1 : ℤ) • fiveTwo_r6 h hc + (-1 : ℤ) • fiveTwo_r7 h hc +
    (1 : ℤ) • fiveTwo_r8 h hc + (1 : ℤ) • fiveTwo_r9 h hc + (1 : ℤ) • fiveTwo_m0 h hc + (1 : ℤ) • fiveTwo_m1 h hc +
    (1 : ℤ) • fiveTwo_m2 h hc + (1 : ℤ) • fiveTwo_m3 h hc + (1 : ℤ) • fiveTwo_m4 h hc

end

end QOU.Archimedean.DiagramBlochClass
