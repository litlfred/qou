import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import QOU.Transcendental.Zeta.PadicZetaKummer.OnNatEq
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousOnNat
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousPadicZeta

/-!
# `continuous_padicZeta`

One link of `QOU.Transcendental.Zeta.PadicZetaKummer`:
The `p`-adic zeta function from Kummer's congruences alone: the completion step.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 continuous_padicZeta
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
