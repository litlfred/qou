import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBoundOfOneLt
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBound
import QOU.Transcendental.Zeta.ZetaGrowth.NormCosLeExpAbsIm
import QOU.Transcendental.Zeta.ZetaGrowth.NormZetaOneAddLe

/-!
# `zetaCarlson_eq`

One link of `QOU.Transcendental.Zeta.ZetaGrowth`:
Growth of `ζ(−s)/Γ(1+s)`: the Carlson type bound, proved.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 zetaCarlson_eq
-/

open Complex Filter Topology MeasureTheory Set

namespace QOU.Transcendental.Zeta.ZetaGrowth

open QOU.Transcendental.Zeta.CarlsonReduction

/-- The functional equation in the form used here: for `Re s ≥ 0`, `s ≠ 0`,
`ζ(−s)/Γ(1+s) = 2 (2π)^{−(1+s)} cos(π(1+s)/2) ζ(1+s)`. -/
theorem zetaCarlson_eq {s : ℂ} (hs : 0 ≤ s.re) (hs0 : s ≠ 0) :
    zetaCarlson s = 2 * (2 * (Real.pi : ℂ)) ^ (-(1 + s)) * cos ((Real.pi : ℂ) * (1 + s) / 2) *
      riemannZeta (1 + s) := by
  have hn : ∀ n : ℕ, 1 + s ≠ -n := by
    intro n h
    have := congrArg re h
    simp at this
    have : (0 : ℝ) ≤ n := n.cast_nonneg
    linarith
  have hfe := riemannZeta_one_sub hn (by simpa using hs0)
  rw [show 1 - (1 + s) = -s by ring] at hfe
  have hG : Gamma (1 + s) ≠ 0 := Gamma_ne_zero hn
  rw [zetaCarlson, hfe]
  field_simp

end QOU.Transcendental.Zeta.ZetaGrowth
