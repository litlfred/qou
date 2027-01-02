import Mathlib.Analysis.Convex.SpecificFunctions.Deriv
import QOU.Transcendental.MathlibExt.MurakamiYokota.OddBound

/-!
# The factors of the sum: `fac_eq_sin`

Bounds for the factors at `t = (i + 1/2)/(N + i + 1/2)`.

Archimedean step: T3 fac_eq_sin
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

/-- The factor at `t = a/(N + a)`, as a product of two sines. -/
theorem fac_eq_sin {N : ℕ} (hN : 0 < N) {a : ℝ} (ha : 0 < a) (j : ℕ) :
    fac (a / (N + a)) N j = 4 * Real.sin (Real.pi * ((j + 1 - a) / (N + a))) *
      Real.sin (Real.pi * ((j + 1 + a) / (N + a))) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : 2 * Real.pi * (1 - a / (N + a)) * (j + 1) / N = 2 * Real.pi * (j + 1) / (N + a) := by
    field_simp; ring
  rw [fac, h1, ← mul_sub, Real.cos_sub_cos]
  rw [show (2 * Real.pi * (a / (N + a)) + 2 * Real.pi * (j + 1) / (N + a)) / 2 =
      Real.pi * ((j + 1 + a) / (N + a)) by ring,
    show (2 * Real.pi * (a / (N + a)) - 2 * Real.pi * (j + 1) / (N + a)) / 2 =
      -(Real.pi * ((j + 1 - a) / (N + a))) by ring, Real.sin_neg]
  ring

end MathlibExt.MurakamiYokota
