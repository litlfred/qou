import MathlibExt.TileIntegral.Regions
import Mathlib.Algebra.BigOperators.Fin

/-!
# `4₁`, `5₂` and the Whitehead link from their diagrams

Each link is the closure of a braid word. Its regions and crossings are read off the word, and nothing else about the link
is used. Over every commutative ring the region equations have the points

* `figureEight_regions`: with `ω² - ω + 1 = 0`;
* `fiveTwo_regions`: with `ε³ + ε² - 1 = 0`;
* `whitehead_regions`: with `i² + 1 = 0`.

These are the rings of the gluing equations of the three links. Only existence of the points is shown. That a point belongs
to the complete hyperbolic structure is a statement about its class, and is not made here.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R]



/-- The closure of the braid `σ₁ σ₂⁻¹ σ₁ σ₂⁻¹`: the knot `4₁`. -/
def figureEight : Fin 4 → Crossing (Fin 6) :=
  ![⟨1, 3, 2, 0, 1⟩,
    ⟨3, 5, 4, 2, -1⟩,
    ⟨2, 4, 1, 0, 1⟩,
    ⟨4, 5, 3, 1, -1⟩]

/-- The values of the regions. -/
def figureEightPoint (ω : R) : Fin 6 → R := ![1, 2*ω, 1 - 2*ω, -2*ω, ω + 1, 1 - ω]

theorem figureEight_regions {ω : R} (h : ω ^ 2 - ω + 1 = 0) (r : Fin 6) :
    ∏ x, (figureEight x).regNum (figureEightPoint ω) r = ∏ x, (figureEight x).regDen (figureEightPoint ω) r := by
  simp only [Fin.prod_univ_succ, Fin.prod_univ_zero]
  fin_cases r <;> simp [figureEight, figureEightPoint, Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx]
  · linear_combination (4*ω) * h
  · linear_combination (64*ω^4 - 64*ω^3) * h
  · linear_combination (64*ω^4 - 32*ω^3 + 8*ω^2 - 4*ω) * h
  · linear_combination (-64*ω^3) * h
  · linear_combination (-36*ω^4 - 28*ω^3 + 4*ω^2 - 4*ω) * h
  · linear_combination (-4*ω^2 + 4*ω) * h

@[simp] theorem figureEight_0 : (figureEight 0) = ⟨1, 3, 2, 0, 1⟩ := rfl
@[simp] theorem figureEight_1 : (figureEight 1) = ⟨3, 5, 4, 2, -1⟩ := rfl
@[simp] theorem figureEight_2 : (figureEight 2) = ⟨2, 4, 1, 0, 1⟩ := rfl
@[simp] theorem figureEight_3 : (figureEight 3) = ⟨4, 5, 3, 1, -1⟩ := rfl
@[simp] theorem figureEightPoint_0 (ω : R) : figureEightPoint ω 0 = 1 := rfl
@[simp] theorem figureEightPoint_1 (ω : R) : figureEightPoint ω 1 = 2*ω := rfl
@[simp] theorem figureEightPoint_2 (ω : R) : figureEightPoint ω 2 = 1 - 2*ω := rfl
@[simp] theorem figureEightPoint_3 (ω : R) : figureEightPoint ω 3 = -2*ω := rfl
@[simp] theorem figureEightPoint_4 (ω : R) : figureEightPoint ω 4 = ω + 1 := rfl
@[simp] theorem figureEightPoint_5 (ω : R) : figureEightPoint ω 5 = 1 - ω := rfl

/-- The closure of the braid `σ₁³ σ₂ σ₁⁻¹ σ₂`: the knot `5₂`. -/
def fiveTwo : Fin 6 → Crossing (Fin 8) :=
  ![⟨1, 5, 2, 0, 1⟩,
    ⟨2, 5, 3, 0, 1⟩,
    ⟨3, 5, 4, 0, 1⟩,
    ⟨5, 7, 6, 4, 1⟩,
    ⟨4, 6, 1, 0, -1⟩,
    ⟨6, 7, 5, 1, 1⟩]

/-- The values of the regions. -/
def fiveTwoPoint (ε : R) : Fin 8 → R := ![ε^2 + ε - 3, -2*ε^2 - ε + 1, ε^2 + 3*ε - 1, -ε^2 - 1, ε^2, ε + 1, 1, 2*ε + 1]

theorem fiveTwo_regions {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (r : Fin 8) :
    ∏ x, (fiveTwo x).regNum (fiveTwoPoint ε) r = ∏ x, (fiveTwo x).regDen (fiveTwoPoint ε) r := by
  simp only [Fin.prod_univ_succ, Fin.prod_univ_zero]
  fin_cases r <;> simp [fiveTwo, fiveTwoPoint, Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx]
  · linear_combination (6*ε^12 + 34*ε^11 - 96*ε^10 - 280*ε^9 + 278*ε^8 - 20*ε^7 - 252*ε^6 + 1892*ε^5 - 380*ε^4 - 2450*ε^3 + 748*ε^2 + 840*ε - 288) * h
  · linear_combination (-48*ε^9 - 224*ε^8 - 244*ε^7 + 160*ε^6 + 316*ε^5 + 8*ε^4 - 80*ε^3) * h
  · linear_combination (2*ε^5 + 14*ε^4 + 20*ε^3 - 22*ε^2 - 22*ε + 8) * h
  · linear_combination (-3*ε^5 - 4*ε^4 - 8*ε^3 - 5*ε + 4) * h
  · linear_combination (ε^8 - 13*ε^6 + 2*ε^5 + 34*ε^4 - 7*ε^3 - 15*ε^2) * h
  · linear_combination (-12*ε^15 - 72*ε^14 - 136*ε^13 - 44*ε^12 + 260*ε^11 + 580*ε^10 + 604*ε^9 + 296*ε^8 - 264*ε^7 - 628*ε^6 - 276*ε^5 + 124*ε^4 + 80*ε^3) * h
  · linear_combination (-16*ε^6 - 24*ε^5 + 20*ε^3 + 12*ε^2) * h
  · linear_combination (8*ε^3 + 4*ε^2) * h

@[simp] theorem fiveTwo_0 : (fiveTwo 0) = ⟨1, 5, 2, 0, 1⟩ := rfl
@[simp] theorem fiveTwo_1 : (fiveTwo 1) = ⟨2, 5, 3, 0, 1⟩ := rfl
@[simp] theorem fiveTwo_2 : (fiveTwo 2) = ⟨3, 5, 4, 0, 1⟩ := rfl
@[simp] theorem fiveTwo_3 : (fiveTwo 3) = ⟨5, 7, 6, 4, 1⟩ := rfl
@[simp] theorem fiveTwo_4 : (fiveTwo 4) = ⟨4, 6, 1, 0, -1⟩ := rfl
@[simp] theorem fiveTwo_5 : (fiveTwo 5) = ⟨6, 7, 5, 1, 1⟩ := rfl
@[simp] theorem fiveTwoPoint_0 (ε : R) : fiveTwoPoint ε 0 = ε^2 + ε - 3 := rfl
@[simp] theorem fiveTwoPoint_1 (ε : R) : fiveTwoPoint ε 1 = -2*ε^2 - ε + 1 := rfl
@[simp] theorem fiveTwoPoint_2 (ε : R) : fiveTwoPoint ε 2 = ε^2 + 3*ε - 1 := rfl
@[simp] theorem fiveTwoPoint_3 (ε : R) : fiveTwoPoint ε 3 = -ε^2 - 1 := rfl
@[simp] theorem fiveTwoPoint_4 (ε : R) : fiveTwoPoint ε 4 = ε^2 := rfl
@[simp] theorem fiveTwoPoint_5 (ε : R) : fiveTwoPoint ε 5 = ε + 1 := rfl
@[simp] theorem fiveTwoPoint_6 (ε : R) : fiveTwoPoint ε 6 = 1 := rfl
@[simp] theorem fiveTwoPoint_7 (ε : R) : fiveTwoPoint ε 7 = 2*ε + 1 := rfl

/-- The closure of the braid `σ₁ σ₂⁻¹ σ₁ σ₂⁻²`: the Whitehead link. -/
def whitehead : Fin 5 → Crossing (Fin 7) :=
  ![⟨1, 3, 2, 0, 1⟩,
    ⟨3, 6, 4, 2, -1⟩,
    ⟨2, 4, 1, 0, 1⟩,
    ⟨4, 6, 5, 1, -1⟩,
    ⟨5, 6, 3, 1, -1⟩]

/-- The values of the regions. -/
def whiteheadPoint (i : R) : Fin 7 → R := ![1, i, i, 2*i + 1, i - 2, 2*i - 3, -3]

theorem whitehead_regions {i : R} (h : i ^ 2 + 1 = 0) (r : Fin 7) :
    ∏ x, (whitehead x).regNum (whiteheadPoint i) r = ∏ x, (whitehead x).regDen (whiteheadPoint i) r := by
  simp only [Fin.prod_univ_succ, Fin.prod_univ_zero]
  fin_cases r <;> simp [whitehead, whiteheadPoint, Crossing.regNum, Crossing.regDen, Crossing.upper, Crossing.lower, Crossing.xx]
  · linear_combination (3 - i) * h
  · linear_combination (8*i^6 - 42*i^5 + 88*i^4 - 72*i^3 - 48*i^2 + 66*i) * h
  · linear_combination (-2*i^4 + 6*i^3 + 2*i^2 - 6*i) * h
  · linear_combination (4*i^4 - 50*i^3 - 126*i^2 - 94*i - 22) * h
  · linear_combination (4*i^4 - 12*i^3 + 20*i^2 - 4*i - 40) * h
  · linear_combination (-4*i^2 - 6*i + 18) * h
  · linear_combination (132*i^3 + 180*i^2 + 12*i - 36) * h

@[simp] theorem whitehead_0 : (whitehead 0) = ⟨1, 3, 2, 0, 1⟩ := rfl
@[simp] theorem whitehead_1 : (whitehead 1) = ⟨3, 6, 4, 2, -1⟩ := rfl
@[simp] theorem whitehead_2 : (whitehead 2) = ⟨2, 4, 1, 0, 1⟩ := rfl
@[simp] theorem whitehead_3 : (whitehead 3) = ⟨4, 6, 5, 1, -1⟩ := rfl
@[simp] theorem whitehead_4 : (whitehead 4) = ⟨5, 6, 3, 1, -1⟩ := rfl
@[simp] theorem whiteheadPoint_0 (i : R) : whiteheadPoint i 0 = 1 := rfl
@[simp] theorem whiteheadPoint_1 (i : R) : whiteheadPoint i 1 = i := rfl
@[simp] theorem whiteheadPoint_2 (i : R) : whiteheadPoint i 2 = i := rfl
@[simp] theorem whiteheadPoint_3 (i : R) : whiteheadPoint i 3 = 2*i + 1 := rfl
@[simp] theorem whiteheadPoint_4 (i : R) : whiteheadPoint i 4 = i - 2 := rfl
@[simp] theorem whiteheadPoint_5 (i : R) : whiteheadPoint i 5 = 2*i - 3 := rfl
@[simp] theorem whiteheadPoint_6 (i : R) : whiteheadPoint i 6 = -3 := rfl

end MathlibExt.TileIntegral
