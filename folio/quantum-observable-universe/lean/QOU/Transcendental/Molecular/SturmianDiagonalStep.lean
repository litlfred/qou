import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The Sturmian diagonal step for l = 1 (k = 1, atomic units)

For the radial function `g r = (a r + b r^2) e^{-r}` (l = 1) the radial operator
`H0 - E0 = -1/2 (d^2/dr^2 + (2/r) d/dr - l(l+1)/r^2) - 1/r + 1/2` gives, for r > 0,
`(H0 - E0) g = (a - 2 b + 2 b r) e^{-r}`.
Taking (a, b) = (1, 0) (S_2) gives `1 * S_2 / r`, and (a, b) = (4, -2) (S_3) gives `2 * S_3 / r`,
which is the relation `(H0 - E0) S_n = (n - 1) S_n / r` used for n = 2, 3 in `HydrogenPolarizabilityDL`.
No measured value enters. Scope (a), bean qou-zf5a.
-/

namespace QOU.Transcendental.Molecular.SturmianDiagonalStep

open Real

/-- The l = 1 radial function (a r + b r^2) e^{-r}. -/
noncomputable def g (a b : ℝ) (r : ℝ) : ℝ := (a * r + b * r ^ 2) * Real.exp (-r)

/-- `(H0 - E0) g` for l = 1, written with explicit derivatives. -/
noncomputable def Hmin (a b : ℝ) (r : ℝ) : ℝ :=
  -(1 / 2) * (deriv (deriv (g a b)) r + (2 / r) * deriv (g a b) r - 2 * g a b r / r ^ 2)
    - g a b r / r + g a b r / 2

lemma hasDeriv_g (a b r : ℝ) :
    HasDerivAt (g a b) ((a + 2 * b * r - (a * r + b * r ^ 2)) * Real.exp (-r)) r := by
  have h1 : HasDerivAt (fun r : ℝ => a * r + b * r ^ 2) (a + 2 * b * r) r := by
    have := ((hasDerivAt_id r).const_mul a).add (((hasDerivAt_pow 2 r).const_mul b))
    exact this.congr_deriv (by simp; ring)
  have h2 : HasDerivAt (fun r : ℝ => Real.exp (-r)) (-Real.exp (-r)) r := by
    simpa using (hasDerivAt_neg r).exp
  have := h1.mul h2
  convert this using 1
  ring

lemma deriv_g (a b : ℝ) : deriv (g a b) = fun r => (a + 2 * b * r - (a * r + b * r ^ 2)) * Real.exp (-r) :=
  funext fun r => (hasDeriv_g a b r).deriv

lemma hasDeriv_dg (a b r : ℝ) :
    HasDerivAt (fun r => (a + 2 * b * r - (a * r + b * r ^ 2)) * Real.exp (-r))
      ((2 * b - a - 2 * b * r - (a + 2 * b * r - (a * r + b * r ^ 2))) * Real.exp (-r)) r := by
  have h1 : HasDerivAt (fun r : ℝ => a + 2 * b * r - (a * r + b * r ^ 2)) (2 * b - (a + 2 * b * r)) r := by
    have := (((hasDerivAt_id r).const_mul (2 * b)).const_add a).sub
      (((hasDerivAt_id r).const_mul a).add ((hasDerivAt_pow 2 r).const_mul b))
    exact this.congr_deriv (by simp; ring)
  have h2 : HasDerivAt (fun r : ℝ => Real.exp (-r)) (-Real.exp (-r)) r := by
    simpa using (hasDerivAt_neg r).exp
  have := h1.mul h2
  convert this using 1
  ring

/-- The Sturmian diagonal step, l = 1: for r > 0, `(H0 - E0) g = (a - 2b + 2b r) e^{-r}`. -/
theorem sturmian_step (a b r : ℝ) (hr : 0 < r) :
    Hmin a b r = (a - 2 * b + 2 * b * r) * Real.exp (-r) := by
  unfold Hmin
  rw [deriv_g, (hasDeriv_dg a b r).deriv]
  simp only [g]
  field_simp
  ring

/-- n = 2: (H0 - E0) S_2 = S_2 / r with S_2 = r e^{-r}. -/
theorem step_n2 (r : ℝ) (hr : 0 < r) : Hmin 1 0 r = g 1 0 r / r := by
  rw [sturmian_step 1 0 r hr]; simp only [g]; field_simp; ring

/-- n = 3: (H0 - E0) S_3 = 2 S_3 / r with S_3 = r e^{-r} (4 - 2 r). -/
theorem step_n3 (r : ℝ) (hr : 0 < r) : Hmin 4 (-2) r = 2 * g 4 (-2) r / r := by
  rw [sturmian_step 4 (-2) r hr]; simp only [g]; field_simp; ring

end QOU.Transcendental.Molecular.SturmianDiagonalStep
