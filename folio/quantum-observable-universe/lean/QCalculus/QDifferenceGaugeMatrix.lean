/-
Copyright (c) 2026 litlfred. All rights reserved.

# Closing a third prose-only step: the gauge law and the moving spectral curve

`QOU.Mass.QGaugeSpectralRigidity` (#7208) proves that the colour spectral cubic is not
stable under the scalar gauge action. This file supplies the operator-level gauge and
characteristic-determinant steps over any `[CommRing K]` using `Module.End K (n → K)` and
`LinearMap.det` (free of `Matrix` and `[Field K]`):

* `scalar_gauge_eq` — `(s • 1) * B = A * (t • 1) → B = (t * s⁻¹) • A` for `s : Kˣ`.
* `det_charMatrix_smul` — `det(X·1 − t·A) = t^|n| · det((X·t⁻¹)·1 − A)` for `t : Kˣ`.
* `det_charMatrix_conj` — `det(X·1 − F A F⁻¹) = det(X·1 − A)` for `F : (Module.End K (n → K))ˣ`.
* `scalar_gauge_self` — `(s • 1) * B = A * (s • 1) → B = A` for `s : Kˣ`.

-- Ref: [leitner2026] docs/audits/2026-09-12-w1-route3-spectral-curve-not-a-q-gauge-invariant.md
-/
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic

namespace QOU.Mass.QDifferenceGaugeMatrix

variable {K : Type*} [CommRing K]
variable {n : Type*} [Fintype n] [DecidableEq n]

omit [Fintype n] [DecidableEq n] in
/-- **The q-difference gauge law for a scalar gauge** — DVRSZ eq. (2.4.1),
`B = (σ_q F)⁻¹ A F`, with `F = c·1` and unit `s = σ_q(c)`. -/
theorem scalar_gauge_eq (s : Kˣ) (t : K) (A B : Module.End K (n → K))
    (h : ((s : K) • (1 : Module.End K (n → K))) * B = A * (t • (1 : Module.End K (n → K)))) :
    B = (t * (↑s⁻¹ : K)) • A := by
  rw [smul_mul_assoc, one_mul, mul_smul_comm, mul_one] at h
  have hb : B = (↑s⁻¹ : K) • (t • A) := by
    rw [← h, smul_smul, s.inv_mul, one_smul]
  rw [hb, smul_smul, mul_comm]

omit [DecidableEq n] in
/-- **Scaling the system operator moves the characteristic polynomial by a substitution.** -/
theorem det_charMatrix_smul [Nontrivial K] (t : Kˣ) (X : K) (A : Module.End K (n → K)) :
    LinearMap.det (X • (1 : Module.End K (n → K)) - (t : K) • A)
      = (t : K) ^ Fintype.card n *
          LinearMap.det ((X * (↑t⁻¹ : K)) • (1 : Module.End K (n → K)) - A) := by
  have hfac : X • (1 : Module.End K (n → K)) - (t : K) • A
      = (t : K) • ((X * (↑t⁻¹ : K)) • (1 : Module.End K (n → K)) - A) := by
    rw [smul_sub, smul_smul, mul_left_comm, t.mul_inv, mul_one]
  rw [hfac, LinearMap.det_smul, Module.finrank_fintype_fun_eq_card]

omit [Fintype n] [DecidableEq n] in
/-- **The contrast: conjugation leaves the characteristic determinant alone.** -/
theorem det_charMatrix_conj (X : K) (A : Module.End K (n → K))
    (F : (Module.End K (n → K))ˣ) :
    LinearMap.det (X • (1 : Module.End K (n → K)) -
        (F : Module.End K (n → K)) * A * (↑(F⁻¹) : Module.End K (n → K)))
      = LinearMap.det (X • (1 : Module.End K (n → K)) - A) := by
  have hconj : X • (1 : Module.End K (n → K)) -
        (F : Module.End K (n → K)) * A * (↑(F⁻¹) : Module.End K (n → K))
      = (F : Module.End K (n → K)) * (X • (1 : Module.End K (n → K)) - A) *
          (↑(F⁻¹) : Module.End K (n → K)) := by
    rw [mul_sub, sub_mul, mul_smul_comm, mul_one, smul_mul_assoc, F.mul_inv]
  have hdetF : LinearMap.det (F : Module.End K (n → K)) *
      LinearMap.det (↑(F⁻¹) : Module.End K (n → K)) = 1 := by
    rw [← map_mul, F.mul_inv, map_one]
  rw [hconj, map_mul, map_mul, mul_right_comm, hdetF, one_mul]

omit [Fintype n] [DecidableEq n] in
/-- **Equal-scalar specialization of `scalar_gauge_eq` (`qou-59i6`).** -/
theorem scalar_gauge_self (s : Kˣ) (A B : Module.End K (n → K))
    (h : ((s : K) • (1 : Module.End K (n → K))) * B = A * ((s : K) • (1 : Module.End K (n → K)))) :
    B = A := by
  rw [scalar_gauge_eq s (s : K) A B h, s.mul_inv, one_smul]

end QOU.Mass.QDifferenceGaugeMatrix
