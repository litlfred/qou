import QOU.Transcendental.MassTheory.CrewPartialTheta.Source.FourGgen

/-!
# Resurgence of partial theta series: the functions of the source: `hasSum_pts`

A step of `Source`.

Archimedean step: T2 hasSum_pts
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- The partial theta series `θ^{(ν)}_{a,b,g}(z) = Σ n^ν g(n) q^{(n²-a)/b}`, `q = e^{2πiz}`; see
`hasSum_pts`. -/
noncomputable def pts (ν a b : ℕ) (g : ℤ → ℂ) (z : ℂ) : ℂ :=
  exp (-(2 * π * I * a * z / b)) * qser (sq g) (-(ν / 2)) (z / b)

theorem hasSum_pts {g : ℤ → ℂ} (hq : QCoeff (sq g)) (ν a : ℕ) {b : ℕ} (hb : 0 < b) {z : ℂ}
    (hz : 0 < z.im) : HasSum (fun n : ℕ => (n : ℂ) ^ ν * g n *
      exp (2 * π * I * z * ((n ^ 2 - a) / b))) (pts ν a b g z) := by
  have hzb : 0 < (z / b).im := by
    rw [← ofReal_natCast, div_ofReal_im]; positivity
  have h1 := (hq.summable_qser (-(ν / 2)) hzb).hasSum
  have h2 := (hasSum_sq (g := g) (F := fun n => (n : ℂ) ^ (-((-(ν / 2 : ℝ) : ℝ) : ℂ)) *
    exp (2 * π * I * n * (z / b)))).1 (h1.congr_fun fun n => by ring)
  refine (h2.mul_left (exp (-(2 * π * I * a * z / b)))).congr_fun fun n => ?_
  have h3 : ((n * n : ℕ) : ℂ) ^ (-((-(ν / 2 : ℝ) : ℝ) : ℂ)) = (n : ℂ) ^ ν := by
    rw [show -((-(ν / 2 : ℝ) : ℝ) : ℂ) = ((ν / 2 : ℝ) : ℂ) by push_cast; ring, ← ofReal_natCast,
      ← ofReal_cpow (by positivity), show ((n * n : ℕ) : ℝ) = (n : ℝ) ^ (2 : ℝ) by
        push_cast; rw [Real.rpow_two]; ring, ← Real.rpow_mul (by positivity),
      show (2 * (ν / 2) : ℝ) = ν by ring, Real.rpow_natCast]
    push_cast; rfl
  rw [h3, show (2 * π * I * z * ((n ^ 2 - a) / b) : ℂ) = -(2 * π * I * a * z / b) +
    2 * π * I * (n * n : ℕ) * (z / b) by push_cast; ring, exp_add]
  ring

end QOU.MassTheory.CrewPartialTheta
