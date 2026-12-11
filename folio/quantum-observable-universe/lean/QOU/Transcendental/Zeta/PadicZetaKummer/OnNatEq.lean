import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `onNat_eq`

One link of `QOU.Transcendental.Zeta.PadicZetaKummer`:
The `p`-adic zeta function from Kummer's congruences alone: the completion step.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 onNat_eq
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)

/-- The Kummer values as a function on `ℕ ⊆ ℤ_p`. -/
noncomputable def onNat (n : NatP p) : ℚ_[p] :=
  (zetaReg p (weight p i (show ℕ from n)) : ℚ_[p])

end QOU.Transcendental.Zeta.PadicZetaKummer

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)
variable {p i}

lemma onNat_eq (n : ℕ) : onNat p i (show NatP p from n) = (zetaReg p (weight p i n) : ℚ_[p]) :=
  rfl

end QOU.Transcendental.Zeta.PadicZetaKummer
