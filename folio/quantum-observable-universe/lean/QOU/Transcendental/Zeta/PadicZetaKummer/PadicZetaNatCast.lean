import QOU.Transcendental.Zeta.PadicZetaKummer.ContinuousPadicZeta
import QOU.Transcendental.Zeta.PadicZetaKummer
import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `PadicZetaKummer`, step 5 of 7: `padicZeta_natCast`

Split from `QOU.Transcendental.Zeta.PadicZetaKummer` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PadicZetaKummer.lean`, which holds step 1.

Archimedean step: T3 padicZeta_natCast
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)
variable {p i}
variable (p i)
variable {p i}

/-- **Interpolation.** At `s = n ∈ ℕ`, `ζ_{p,i}(n) = ζ*(1 − k)` with `k = i + (p − 1) n`. -/
theorem padicZeta_natCast (hi : Admissible p i) (n : ℕ) :
    padicZeta p i (n : ℤ_[p]) = (zetaReg p (i + (p - 1) * n) : ℚ_[p]) := by
  have := uniformly_extend_of_ind uniformInducing_val denseRange_val (uniformContinuous_onNat hi)
    (show NatP p from n)
  exact this

end QOU.Transcendental.Zeta.PadicZetaKummer
