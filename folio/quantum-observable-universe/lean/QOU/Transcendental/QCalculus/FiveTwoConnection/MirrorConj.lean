import QOU.Transcendental.QCalculus.FiveTwoConnection.HalfConj

/-!
# The integral of the mirror image for real `b`

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 mirror_conj
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev MeasureTheory
open FigureEightResurgence (nrm)

/-- **For real `b` the integral with `(D, A)` is the complex conjugate of the integral with `(A, D)`**, up to a factor of
absolute value one. So `powLine 1 2` belongs to the mirror image of `5₂`. -/
theorem mirror_conj {A D : ℕ} (hAD : A + D = 3) {b : ℝ} (hb : 0 < b) {h : ℝ} (h0 : 0 < h) (h1 : h < b + b⁻¹) (ζ : ℂ) :
    (starRingEnd ℂ) (powLine A D h b ζ) = nrm b ^ 3 * powLine D A h b (-(starRingEnd ℂ) ζ) := by
  rw [powLine, powLine, ← integral_conj, ← integral_neg_eq_self, ← integral_const_mul]
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  obtain ⟨w, hw⟩ : ∃ w : ℂ, w = h + y * I := ⟨_, rfl⟩
  have wr : w.re = h := by rw [hw]; simp
  have wc : (h + ((-y : ℝ) : ℂ) * I : ℂ) = (starRingEnd ℂ) w := by
    rw [hw]; simp only [map_add, map_mul, conj_ofReal, conj_I]; push_cast; ring
  beta_reduce
  rw [wc, ← hw]
  have H := half_conj hb (w := w) (by rwa [wr]) (by rwa [wr])
  have split : ∀ (A D : ℕ), A + D = 3 → ∀ ζ v : ℂ, powKernel A D b ζ v = (extension b v *
      exp (-(Real.pi * I * (v ^ 2 - (b + (b : ℂ)⁻¹) * v + ((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6) / 2))) ^ 3 *
      exp (Real.pi * I * ((3 / 2 - A) * (v ^ 2 - (b + (b : ℂ)⁻¹) * v) + ((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 4 +
        2 * ζ * v)) := fun A D h ζ v => by
    rw [powKernel, h, mul_pow, ← exp_nat_mul, mul_assoc (_ ^ 3), mul_assoc (_ ^ 3), ← exp_add, ← exp_add]
    congr 2; push_cast; ring
  have A' : (A : ℂ) = 3 - D := by
    have : (A : ℂ) + D = 3 := by exact_mod_cast hAD
    linear_combination this
  rw [split A D hAD, split D A (by omega), map_mul, map_pow, H, ← exp_conj, nrm, ← exp_nat_mul]
  rw [show ∀ a x y : ℂ, a * (x * y) = x * (a * y) by intros; ring, ← exp_add]
  congr 2
  simp only [map_mul, map_add, map_sub, map_div₀, map_pow, map_inv₀, conj_ofReal, conj_I, conj_conj, map_ofNat, map_natCast, A']
  push_cast
  ring

end QOU.QCalculus.FiveTwoConnection
