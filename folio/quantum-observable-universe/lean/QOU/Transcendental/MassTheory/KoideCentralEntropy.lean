/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.Backing.KoideCentralBalance
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

/-!
# Koide's balance is maximum entropy on the sector centre

The pure generation state `u` puts weight `p = ‖P₁u‖²/‖u‖² = S²/(3‖u‖²)` on the singlet sector and
`1 − p` on the doublet sector. The two-point distribution `(p, 1 − p)` on the Schur–Weyl centre has
maximal Shannon entropy `log 2` iff `p = 1/2`, iff `3‖u‖² = 2S²`, iff the Koide quotient is `2/3`.

This is a restatement, not a derivation: it turns the premise into an extremum principle, which
is still a choice.

-- Ref: [leitner2026] docs/preregistrations/2026-12-13-koide-equipartition-central-entropy.md
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.KoideCentralEntropy

open Real QOU.MassTheory.Backing.KoideFibreGenerationWeight

/-- The singlet weight of the generation state, `p = S²/(3‖u‖²)`. -/
noncomputable def singletWeight (u : Fin 3 → ℝ) : ℝ := tot u ^ 2 / (3 * nsq u)

/-- **Maximum central entropy iff Koide.** For `‖u‖² ≠ 0`, the singlet/doublet distribution has
entropy `log 2` iff `3‖u‖² = 2S²`. -/
theorem binEntropy_eq_log_two_iff_koide (u : Fin 3 → ℝ) (hu : nsq u ≠ 0) :
    binEntropy (singletWeight u) = log 2 ↔ 3 * nsq u = 2 * tot u ^ 2 := by
  rw [binEntropy_eq_log_two, singletWeight]
  have h3 : (3 : ℝ) * nsq u ≠ 0 := mul_ne_zero (by norm_num) hu
  rw [div_eq_iff h3]
  constructor <;> intro h <;> linarith

end QOU.Transcendental.MassTheory.KoideCentralEntropy
