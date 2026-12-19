import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.FieldTheory.Separable

/-!
# The branch locus of the colour cubic, and residues of exact forms

Bean `qou-w8z3`, the algebraic steps of `prf:sw-period-residue-sum`, over a commutative ring `R`.
The branch points are the zeros of `Δ(z) = 16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16`
(the discriminant of the colour cubic is `-Δ`).

* `branch_palindromic`: `z⁶ Δ(z⁻¹) = Δ(z)` for a unit `z` (with `z * zi = 1`).
* `branch_reduction`: `z⁻³ Δ(z) = C(z + z⁻¹)`, `C(w) = 16w³ + 24w² - 13w + 2`.
* `cubic_values`: `C(-2) = -4`, `C(-1) = 23`, `C(2) = 200`, and the discriminant of `C` is
  `-80000`.
* `branchPoly_separable`, `cubicPoly_separable`: explicit Bézout identities
  `S Δ + T Δ' = 8000` and `S' C + T' C' = 25`, so `Δ` and `C` are separable over every
  commutative ring in which `8000` (resp. `25`) is a unit; over `ℂ` this says that the six
  branch points are distinct.
* `cubic_sub_cubic`, `cubic_root_unique`: over an ordered commutative ring, `C` has at most one
  root `w₀` with `125 w₀ < -243`: the cofactor of `w - w₀` in `C(w) - C(w₀)` is a positive
  quadratic there. Over `ℝ` this is the uniqueness of the real root of `C` (its existence, by the
  intermediate value theorem, is the one archimedean step, in
  `QOU/Transcendental/BringsSurface/SWBranchPosition.lean`).
* `residue_lderiv_eq_zero`: the residue (the `t⁻¹` coefficient) of the termwise derivative of a
  Laurent series is `0`, so every residue of an exact form vanishes.
-/

namespace QOU.Core.SWBranchLocus

open Polynomial

variable {R : Type*} [CommRing R]

/-- `Δ(z) = 16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16`. -/
def branch (z : R) : R := 16*z^6 + 24*z^5 + 35*z^4 + 50*z^3 + 35*z^2 + 24*z + 16

/-- `C(w) = 16w³ + 24w² - 13w + 2`. -/
def cubic (w : R) : R := 16*w^3 + 24*w^2 - 13*w + 2

/-- **Bar-symmetry.** `Δ` is palindromic: `z⁶ Δ(z⁻¹) = Δ(z)`. -/
theorem branch_palindromic (z zi : R) (h : z * zi = 1) : z^6 * branch zi = branch z := by
  unfold branch
  linear_combination (16*z^5*zi^5 + 24*z^5*zi^4 + 35*z^5*zi^3 + 50*z^5*zi^2 + 35*z^5*zi + 24*z^5
    + 16*z^4*zi^4 + 24*z^4*zi^3 + 35*z^4*zi^2 + 50*z^4*zi + 35*z^4 + 16*z^3*zi^3 + 24*z^3*zi^2
    + 35*z^3*zi + 50*z^3 + 16*z^2*zi^2 + 24*z^2*zi + 35*z^2 + 16*z*zi + 24*z + 16) * h

/-- **Reduction to half degree.** `z⁻³ Δ(z) = C(z + z⁻¹)`. -/
theorem branch_reduction (z zi : R) (h : z * zi = 1) : zi^3 * branch z = cubic (z + zi) := by
  unfold branch cubic
  linear_combination (16*z^5*zi^2 + 24*z^4*zi^2 + 16*z^4*zi + 35*z^3*zi^2 + 24*z^3*zi + 16*z^3
    + 50*z^2*zi^2 + 35*z^2*zi + 24*z^2 + 35*z*zi^2 + 50*z*zi - 13*z + 24*zi^2 - 13*zi + 2) * h

/-- **Values of `C`**, and its discriminant `b²c² - 4ac³ - 4b³d - 27a²d² + 18abcd = -80000`. -/
theorem cubic_values :
    cubic (-2 : R) = -4 ∧ cubic (-1 : R) = 23 ∧ cubic (2 : R) = 200 ∧
      (24 : R)^2 * (-13)^2 - 4 * 16 * (-13)^3 - 4 * 24^3 * 2 - 27 * 16^2 * 2^2
        + 18 * 16 * 24 * (-13) * 2 = -80000 := by
  unfold cubic
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- `Δ` as a polynomial. -/
noncomputable def branchPoly : R[X] :=
  16*X^6 + 24*X^5 + 35*X^4 + 50*X^3 + 35*X^2 + 24*X + 16

/-- `C` as a polynomial. -/
noncomputable def cubicPoly : R[X] := 16*X^3 + 24*X^2 - 13*X + 2

theorem derivative_branchPoly :
    derivative (branchPoly : R[X]) = 96*X^5 + 120*X^4 + 140*X^3 + 150*X^2 + 70*X + 24 := by
  simp only [branchPoly, derivative_add, derivative_mul, derivative_X_pow, derivative_X,
    derivative_ofNat, zero_mul, zero_add, mul_one]
  simp only [map_natCast]
  push_cast
  ring

theorem derivative_cubicPoly :
    derivative (cubicPoly : R[X]) = 48*X^2 + 48*X - 13 := by
  simp only [cubicPoly, derivative_add, derivative_sub, derivative_mul, derivative_X_pow,
    derivative_X, derivative_ofNat, zero_mul, zero_add, mul_one]
  simp only [map_natCast]
  push_cast
  ring

/-- **Six distinct branch points.** `S Δ + T Δ' = 8000`, so `Δ` is separable wherever `8000` is
a unit. -/
theorem branchPoly_separable (hu : IsUnit (8000 : R)) : (branchPoly : R[X]).Separable := by
  obtain ⟨u, hu⟩ := hu
  refine ⟨C (u⁻¹ : Rˣ).1 * (-9888*X^4 - 9288*X^3 + 2092*X^2 + 2182*X + 2342),
    C (u⁻¹ : Rˣ).1 * (1648*X^5 + 1960*X^4 + 725*X^3 + 1310*X^2 - 215*X - 1228), ?_⟩
  rw [derivative_branchPoly]
  have key : (-9888*X^4 - 9288*X^3 + 2092*X^2 + 2182*X + 2342) * (branchPoly : R[X]) +
      (1648*X^5 + 1960*X^4 + 725*X^3 + 1310*X^2 - 215*X - 1228) *
        (96*X^5 + 120*X^4 + 140*X^3 + 150*X^2 + 70*X + 24) = C (8000 : R) := by
    simp only [branchPoly, map_ofNat]
    ring
  have hC : C (u⁻¹ : Rˣ).1 * C (8000 : R) = 1 := by
    rw [← C_mul, ← hu, Units.inv_mul, C_1]
  calc _ = C (u⁻¹ : Rˣ).1 * ((-9888*X^4 - 9288*X^3 + 2092*X^2 + 2182*X + 2342) * branchPoly +
      (1648*X^5 + 1960*X^4 + 725*X^3 + 1310*X^2 - 215*X - 1228) *
        (96*X^5 + 120*X^4 + 140*X^3 + 150*X^2 + 70*X + 24)) := by ring
    _ = 1 := by rw [key, hC]

/-- `C` is separable wherever `25` is a unit: `(36w + 45) C + (-12w² - 21w + 5) C' = 25`. -/
theorem cubicPoly_separable (hu : IsUnit (25 : R)) : (cubicPoly : R[X]).Separable := by
  obtain ⟨u, hu⟩ := hu
  refine ⟨C (u⁻¹ : Rˣ).1 * (36*X + 45), C (u⁻¹ : Rˣ).1 * (-12*X^2 - 21*X + 5), ?_⟩
  rw [derivative_cubicPoly]
  have key : (36*X + 45) * (cubicPoly : R[X]) + (-12*X^2 - 21*X + 5) * (48*X^2 + 48*X - 13)
      = C (25 : R) := by
    simp only [cubicPoly, map_ofNat]
    ring
  have hC : C (u⁻¹ : Rˣ).1 * C (25 : R) = 1 := by
    rw [← C_mul, ← hu, Units.inv_mul, C_1]
  calc _ = C (u⁻¹ : Rˣ).1 * ((36*X + 45) * cubicPoly + (-12*X^2 - 21*X + 5) *
      (48*X^2 + 48*X - 13)) := by ring
    _ = 1 := by rw [key, hC]

/-- `C(w) - C(w₀) = (w - w₀) (16w² + (16w₀ + 24)w + 16w₀² + 24w₀ - 13)`. -/
theorem cubic_sub_cubic (w w₀ : R) :
    cubic w - cubic w₀ = (w - w₀) * (16*w^2 + (16*w₀ + 24)*w + (16*w₀^2 + 24*w₀ - 13)) := by
  unfold cubic; ring

/-- **At most one root below `-243/125`.** In an ordered commutative ring, if `C(w₀) = 0` with
`125 w₀ < -243`, then `w₀` is the only root of `C`: writing `64` times the cofactor as
`(32w + 16w₀ + 24)² + 768 w₀(w₀ + 1) - 1408`, the bound gives `w₀(w₀ + 1) > 11/6`, so the
cofactor is positive. -/
theorem cubic_root_unique {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (w w₀ : S) (h₀ : 125 * w₀ < -243) (hw₀ : cubic w₀ = 0) (hw : cubic w = 0) : w = w₀ := by
  have hfac := cubic_sub_cubic w w₀
  rw [hw, hw₀, sub_zero] at hfac
  have ha : 0 < -125 * w₀ - 243 := by linarith
  have hb : 0 < -125 * w₀ - 118 := by linarith
  have hQ : 0 < 16*w^2 + (16*w₀ + 24)*w + (16*w₀^2 + 24*w₀ - 13) := by
    nlinarith [sq_nonneg (32*w + 16*w₀ + 24), mul_pos ha hb]
  rcases mul_eq_zero.mp hfac.symm with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h hQ.ne'

/-- The termwise derivative of a Laurent series `Σ f(e) tᵉ`: the coefficient of `tᵉ` in the
derivative is `(e + 1) f(e + 1)`. -/
def lderiv (f : ℤ → R) : ℤ → R := fun e => ((e + 1 : ℤ) : R) * f (e + 1)

/-- **Classical-jet vanishing.** The residue (the `t⁻¹` coefficient) of a derivative is `0`. -/
theorem residue_lderiv_eq_zero (f : ℤ → R) : lderiv f (-1) = 0 := by
  simp [lderiv]

end QOU.Core.SWBranchLocus
