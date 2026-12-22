/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.Backing.KoideFibreGenerationWeight

/-!
# Koide's balance is equal weight on the two Schur–Weyl sectors

For the root-mass vector `u`, with `S = u₀ + u₁ + u₂`, the singlet sector carries
`3‖P₁u‖² = S²` and the doublet sector carries `3‖P_std u‖² = 3‖u‖² − S²`. The cleared Koide
relation `3‖u‖² = 2S²` (`Q = 2/3`) says exactly that the two sectors carry equal weight. Base ring:
`[CommRing R]`, no division.

-- Ref: [leitner2026] docs/preregistrations/2026-12-13-koide-equipartition-central-entropy.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.KoideCentralBalance

open QOU.MassTheory.Backing.KoideFibreGenerationWeight

variable {R : Type*} [CommRing R]

/-- `3‖P₁u‖² = S²`. -/
def singletW (u : Fin 3 → R) : R := tot u ^ 2

/-- `3‖P_std u‖² = 3‖u‖² − S²`. -/
def doubletW (u : Fin 3 → R) : R := 3 * nsq u - tot u ^ 2

/-- The two sector weights add up to `3‖u‖²`. -/
theorem singletW_add_doubletW (u : Fin 3 → R) : singletW u + doubletW u = 3 * nsq u := by
  unfold singletW doubletW; ring

/-- `3‖P₁u‖²` is `‖3P₁u‖²/3`, matching `KoideFibreGenerationWeight.singletSq`. -/
theorem singletSq_eq (u : Fin 3 → R) : singletSq u = 3 * singletW u := by
  unfold singletSq singletW; ring

/-- `3‖P_std u‖²` is `‖3P_std u‖²/3`, matching `KoideFibreGenerationWeight.doubletSq`. -/
theorem doubletSq_eq (u : Fin 3 → R) : doubletSq u = 3 * doubletW u := by
  unfold doubletSq doubletW nsq tot; ring

/-- **Koide is sector equipartition.** `3‖u‖² = 2S²` iff the singlet and doublet sectors carry
equal weight. -/
theorem koide_iff_equal_sector_weight (u : Fin 3 → R) :
    3 * nsq u = 2 * tot u ^ 2 ↔ singletW u = doubletW u := by
  unfold singletW doubletW
  constructor <;> intro h <;> linear_combination -h

end QOU.MassTheory.Backing.KoideCentralBalance
