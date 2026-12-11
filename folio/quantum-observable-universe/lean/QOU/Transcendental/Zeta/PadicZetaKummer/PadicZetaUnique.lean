import QOU.Transcendental.Zeta.PadicZetaKummer.PadicZetaNatCast
import QOU.Transcendental.Zeta.PadicZetaKummer
import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `PadicZetaKummer`, step 6 of 7: `padicZeta_unique`

Split from `QOU.Transcendental.Zeta.PadicZetaKummer` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PadicZetaKummer.lean`, which holds step 1.

Archimedean step: T3 padicZeta_unique
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)
variable {p i}
variable (p i)
variable {p i}

/-- **Uniqueness.** `ζ_{p,i}` is the only continuous function on `ℤ_p` with these values on `ℕ`. -/
theorem padicZeta_unique (hi : Admissible p i) (f : ℤ_[p] → ℚ_[p]) (hf : Continuous f)
    (hval : ∀ n : ℕ, f n = (zetaReg p (i + (p - 1) * n) : ℚ_[p])) : f = padicZeta p i :=
  PadicInt.denseRange_natCast.equalizer hf (continuous_padicZeta hi)
    (funext fun n => by simp only [Function.comp_apply, hval, padicZeta_natCast hi])

end QOU.Transcendental.Zeta.PadicZetaKummer
