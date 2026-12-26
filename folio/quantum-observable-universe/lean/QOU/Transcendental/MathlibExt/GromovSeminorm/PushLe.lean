/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import QOU.Transcendental.MathlibExt.GromovSeminorm

/-!
# Functoriality of the Gromov seminorm

Archimedean step: T3 gromovNorm_push_le

A continuous map does not increase the Gromov seminorm of any real singular chain. The
bound on representatives is `GromovNorm.exists_rep_push_le`.
-/

namespace GromovNorm

/-- **Functoriality.** A continuous map does not increase the Gromov seminorm. -/
theorem gromovNorm_push_le {X Y : TopCat.{0}} (f : X ⟶ Y) (n : ℕ) (z : Chain ℝ X n) :
    gromovNorm Y n (push ℝ f n z) ≤ gromovNorm X n z := by
  have := (abs_mul_gromovNorm_le (push ℝ f n z) z one_ne_zero zero_le_one
    (fun b hb => by simpa using exists_rep_push_le f n z b hb)).2
  simpa using this

end GromovNorm
