import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import QOU.Transcendental.Zeta.PadicZetaKummer.OnNatEq
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousOnNat
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousPadicZeta
import QOU.Transcendental.Zeta.PadicZetaKummer.ContinuousPadicZeta

/-!
# `padicZeta_natCast`

One link of `QOU.Transcendental.Zeta.PadicZetaKummer`:
The `p`-adic zeta function from Kummer's congruences alone: the completion step.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 padicZeta_natCast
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
