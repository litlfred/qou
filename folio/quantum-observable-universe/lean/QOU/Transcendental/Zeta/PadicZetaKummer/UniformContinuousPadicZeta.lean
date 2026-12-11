import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import QOU.Transcendental.Zeta.PadicZetaKummer.OnNatEq
import QOU.Transcendental.Zeta.PadicZetaKummer.UniformContinuousOnNat

/-!
# `uniformContinuous_padicZeta`

One link of `QOU.Transcendental.Zeta.PadicZetaKummer`:
The `p`-adic zeta function from Kummer's congruences alone: the completion step.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 uniformContinuous_padicZeta
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)
variable {p i}
variable (p i)

/-- **The `p`-adic zeta function on the class `i`**, `ζ_{p,i} : ℤ_p → ℚ_p`: the extension by
density of `n ↦ ζ*(1 − (i + (p − 1) n))` from `ℕ` to `ℤ_p`. -/
noncomputable def padicZeta : ℤ_[p] → ℚ_[p] :=
  (uniformInducing_val.isDenseInducing denseRange_val).extend (onNat p i)

end QOU.Transcendental.Zeta.PadicZetaKummer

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
