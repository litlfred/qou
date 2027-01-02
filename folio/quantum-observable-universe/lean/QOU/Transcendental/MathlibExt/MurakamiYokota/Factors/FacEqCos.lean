import QOU.Transcendental.MathlibExt.MurakamiYokota.Factors.TwoCosGe

/-!
# The factors of the sum: `fac_eq_cos`

Bounds for the factors at `t = (i + 1/2)/(N + i + 1/2)`.

Archimedean step: T3 fac_eq_cos
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

theorem fac_eq_cos {N : ℕ} (hN : 0 < N) {a : ℝ} (ha : 0 < a) (j : ℕ) :
    fac (a / (N + a)) N j = 2 * Real.cos (2 * Real.pi * (a / (N + a))) -
      2 * Real.cos (2 * Real.pi * ((j + 1) / (N + a))) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  rw [fac]
  congr 3
  field_simp; ring

end MathlibExt.MurakamiYokota
