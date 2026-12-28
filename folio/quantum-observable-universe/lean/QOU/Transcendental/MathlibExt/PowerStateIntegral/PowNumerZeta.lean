import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2CubeMul
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2AddMul

/-!
# The pole contributions satisfy the homogeneous equation

One step of `PowerStateIntegral.lean`.

The combination of four neighbouring parameters has a triple zero at `s = 0`, so its coefficient of `s²` is `0`.

Archimedean step: T3 coef2_powNumer_step
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The homogeneous difference equation of the residues at `w = 0`. -/
theorem coef2_powNumer_step (A D : ℕ) {b : ℂ} (hb : 0 < b.re) (β ζ : ℂ) :
    coef2 (powNumer A D b (ζ - A * β)) - 3 * coef2 (powNumer A D b (ζ + (1 - A) * β)) +
      3 * coef2 (powNumer A D b (ζ + (2 - A) * β)) - coef2 (powNumer A D b (ζ + (3 - A) * β)) = 0 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have h1 : AnalyticAt ℂ (regExtension b) 0 :=
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun w => (b, w))
      (regExtension_analyticAt hb (by simpa using hb) (by simpa using hbi))
      (analyticAt_const.prod analyticAt_id)
  have an : ∀ ξ, AnalyticAt ℂ (powNumer A D b ξ) 0 := fun ξ =>
    ((h1.pow _).mul (Differentiable.analyticAt (by fun_prop) 0)).mul (Differentiable.analyticAt (by fun_prop) 0)
  have e : ∀ (k : ℕ) (s : ℂ), exp (2 * Real.pi * I * (ζ + (k - A) * β) * s) = exp (2 * Real.pi * I * β * s) ^ k *
      exp (2 * Real.pi * I * (ζ - A * β) * s) := fun k s => by
    rw [← exp_nat_mul, ← exp_add]; congr 1; ring
  have z := coef2_cube_mul (f := fun s => 1 - exp (2 * Real.pi * I * β * s)) (g := powNumer A D b (ζ - A * β))
    (Differentiable.analyticAt (by fun_prop) 0) (an _) (by simp)
  have f2 := (an (ζ - A * β)).fun_add (analyticAt_const (v := (-3 : ℂ)) |>.fun_mul (an (ζ + (1 - A) * β)))
  have f3 := f2.fun_add (analyticAt_const (v := (3 : ℂ)) |>.fun_mul (an (ζ + (2 - A) * β)))
  have t := coef2_add_mul (-1) f3 (an (ζ + (3 - A) * β))
  rw [coef2_add_mul 3 f2 (an _), coef2_add_mul (-3) (an _) (an _)] at t
  have q : (fun s => (1 - exp (2 * Real.pi * I * β * s)) ^ 3 * powNumer A D b (ζ - A * β) s) =
      fun s => powNumer A D b (ζ - A * β) s + -3 * powNumer A D b (ζ + (1 - A) * β) s +
        3 * powNumer A D b (ζ + (2 - A) * β) s + -1 * powNumer A D b (ζ + (3 - A) * β) s := by
    ext s
    have e1 := e 1 s
    have e2 := e 2 s
    have e3 := e 3 s
    push_cast at e1 e2 e3
    simp only [powNumer]
    rw [e1, e2, e3]
    ring
  rw [q, t] at z
  linear_combination z

end Complex.Faddeev
