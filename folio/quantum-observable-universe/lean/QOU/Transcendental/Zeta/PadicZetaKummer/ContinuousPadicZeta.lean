import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousPadicZeta
import QOU.Transcendental.Zeta.PadicZetaKummer
import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `PadicZetaKummer`, step 4 of 7: `continuous_padicZeta`

Split from `QOU.Transcendental.Zeta.PadicZetaKummer` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PadicZetaKummer.lean`, which holds step 1.

Archimedean step: T3 continuous_padicZeta
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)
variable {p i}
variable (p i)
variable {p i}

theorem continuous_padicZeta (hi : Admissible p i) : Continuous (padicZeta p i) :=
  (uniformContinuous_padicZeta hi).continuous

end QOU.Transcendental.Zeta.PadicZetaKummer
