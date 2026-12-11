import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import QOU.Transcendental.Zeta.PadicZetaKummer.OnNatEq
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousOnNat
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousPadicZeta
import QOU.Transcendental.Zeta.PadicZetaKummer.ContinuousPadicZeta
import QOU.Transcendental.Zeta.PadicZetaKummer.PadicZetaNatCast

/-!
# `padicZeta_unique`

One link of `QOU.Transcendental.Zeta.PadicZetaKummer`:
The `p`-adic zeta function from Kummer's congruences alone: the completion step.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 padicZeta_unique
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
