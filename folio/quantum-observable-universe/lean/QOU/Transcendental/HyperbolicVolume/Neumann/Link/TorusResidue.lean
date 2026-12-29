import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation

/-!
# The integral of a primitive of the volume form over a torus in the group of rotations

Let `(a, b)` be a path in the unit sphere of `ℂ²`, closed up to sign, with `b ≠ 0`. The points `(a e^{iθ/2}, b e^{-iθ/2})` form a torus. The
integral over the torus of the radial 2-form `ψ(x₀) (x₁ dx₂∧dx₃ + …)`, a primitive of the volume form, is the integral of
`Im(ā a' - b̄ b')`, up to a constant and an integer multiple of `π²`.

**Why.** Let `M = ψ(u₀)(1 - u₀²) u₁`, where `u₀ + i u₁ = a e^{iθ/2}`, and let `β'` be the derivative of the argument of `b`. The equation
of `ψ` gives: the coefficient of the 2-form is `½ ∂ₓM + β' ∂_θM + ½ u₁ ∂ₓu₀ - ½ β' u₁²`. The function `M` has the periods of the torus.
The last two terms have a constant and two trigonometric terms.

The integral is in the file `TorusIntegral`.

Archimedean step: T3 torusForm_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Function
open QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The coefficient of `dx ∧ dθ` of the radial form, at the point `(a u, b ū)` of the torus, for the derivative `(a', b')` of the path. -/
noncomputable def torusForm (ψ : ℝ → ℝ) (a b a' b' u : ℂ) : ℝ := ψ (a * u).re * tri (tail (pairVec (a * u) (b * star u)))
  (tail (pairVec (a' * u) (b' * star u))) (tail (pairVec (Complex.I / 2 * (a * u)) (-(Complex.I / 2) * (b * star u))))

/-- The identity for the coefficient. -/
theorem torusForm_eq {ψ : ℝ → ℝ} {a b a' b' u : ℂ} {η d : ℝ} (hu : u.re ^ 2 + u.im ^ 2 = 1) (hn : a.re ^ 2 + a.im ^ 2 + (b.re ^ 2 + b.im ^ 2) = 1)
    (hd : a.re * a'.re + a.im * a'.im + (b.re * b'.re + b.im * b'.im) = 0) (hη : η * (b.re ^ 2 + b.im ^ 2) = b.re * b'.im - b.im * b'.re)
    (hψ : (1 - (a * u).re ^ 2) * d = 3 * (a * u).re * ψ (a * u).re - 1) :
    torusForm ψ a b a' b' u = 1 / 2 * ((d * (1 - (a * u).re ^ 2) - 2 * (a * u).re * ψ (a * u).re) * (a' * u).re * (a * u).im +
        ψ (a * u).re * (1 - (a * u).re ^ 2) * (a' * u).im) +
      η * ((d * (1 - (a * u).re ^ 2) - 2 * (a * u).re * ψ (a * u).re) * (-(a * u).im / 2) * (a * u).im +
        ψ (a * u).re * (1 - (a * u).re ^ 2) * ((a * u).re / 2)) + 1 / 2 * ((a' * u).re * (a * u).im) - 1 / 2 * η * (a * u).im ^ 2 := by
  have hb2 : (b * star u).re ^ 2 + (b * star u).im ^ 2 = b.re ^ 2 + b.im ^ 2 := by
    simp; linear_combination (b.re ^ 2 + b.im ^ 2) * hu
  have ha2 : (a * u).re ^ 2 + (a * u).im ^ 2 = a.re ^ 2 + a.im ^ 2 := by
    simp; linear_combination (a.re ^ 2 + a.im ^ 2) * hu
  have hbd : (b * star u).re * (b' * star u).re + (b * star u).im * (b' * star u).im = b.re * b'.re + b.im * b'.im := by
    simp; linear_combination (b.re * b'.re + b.im * b'.im) * hu
  have hbe : (b * star u).re * (b' * star u).im - (b * star u).im * (b' * star u).re = b.re * b'.im - b.im * b'.re := by
    simp; linear_combination (b.re * b'.im - b.im * b'.re) * hu
  have had : (a * u).re * (a' * u).re + (a * u).im * (a' * u).im = a.re * a'.re + a.im * a'.im := by
    simp; linear_combination (a.re * a'.re + a.im * a'.im) * hu
  have hq1 : (Complex.I / 2 * (a * u)).im = (a * u).re / 2 := by
    rw [show Complex.I / 2 * (a * u) = (1 / 2 : ℝ) * (Complex.I * (a * u)) by push_cast; ring, Complex.im_ofReal_mul, Complex.I_mul_im]; ring
  have hq2 : (-(Complex.I / 2) * (b * star u)).re = (b * star u).im / 2 := by
    rw [show -(Complex.I / 2) * (b * star u) = (-1 / 2 : ℝ) * (Complex.I * (b * star u)) by push_cast; ring, Complex.re_ofReal_mul, Complex.I_mul_re]; ring
  have hq3 : (-(Complex.I / 2) * (b * star u)).im = -(b * star u).re / 2 := by
    rw [show -(Complex.I / 2) * (b * star u) = (-1 / 2 : ℝ) * (Complex.I * (b * star u)) by push_cast; ring, Complex.im_ofReal_mul, Complex.I_mul_im]; ring
  have e : ∀ z w : ℂ, tail (pairVec z w) 0 = z.im ∧ tail (pairVec z w) 1 = w.re ∧ tail (pairVec z w) 2 = w.im := fun z w => ⟨rfl, rfl, rfl⟩
  simp only [torusForm, tri, (e _ _).1, (e _ _).2.1, (e _ _).2.2, hq1, hq2, hq3]
  generalize (a * u).re = u0 at *
  generalize (a * u).im = u1 at *
  generalize (b * star u).re = u2 at *
  generalize (b * star u).im = u3 at *
  generalize (a' * u).re = p0 at *
  generalize (a' * u).im = p1 at *
  generalize (b' * star u).re = p2 at *
  generalize (b' * star u).im = p3 at *
  generalize ψ u0 = s at *
  have hN : u0 ^ 2 + u1 ^ 2 + (u2 ^ 2 + u3 ^ 2) = 1 := by rw [ha2, hb2, hn]
  have hE : u0 * p0 + u1 * p1 + (u2 * p2 + u3 * p3) = 0 := by rw [had, hbd, hd]
  have hH : η * (u2 ^ 2 + u3 ^ 2) = u2 * p3 - u3 * p2 := by rw [hb2, hbe, hη]
  linear_combination (-(1 / 2) * p0 * u1 + η / 2 * u1 ^ 2) * hψ - s / 2 * u1 * hE + (s / 2 * p1 + η * s * u0 / 2) * hN - s * u0 / 2 * hH

end QOU.HyperbolicVolume.Neumann
