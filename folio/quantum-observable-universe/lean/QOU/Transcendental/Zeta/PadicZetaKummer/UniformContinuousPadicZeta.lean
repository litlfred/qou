import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousOnNat
import QOU.Transcendental.Zeta.PadicZetaKummer
import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `PadicZetaKummer`, step 3 of 7: `uniformContinuous_padicZeta`

Split from `QOU.Transcendental.Zeta.PadicZetaKummer` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PadicZetaKummer.lean`, which holds step 1.

Archimedean step: T3 uniformContinuous_padicZeta
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)
variable {p i}
variable (p i)
variable {p i}

/-- `ζ_{p,i}` is uniformly continuous on `ℤ_p`. -/
theorem uniformContinuous_padicZeta (hi : Admissible p i) : UniformContinuous (padicZeta p i) :=
  uniformContinuous_uniformly_extend uniformInducing_val denseRange_val (uniformContinuous_onNat hi)

end QOU.Transcendental.Zeta.PadicZetaKummer
