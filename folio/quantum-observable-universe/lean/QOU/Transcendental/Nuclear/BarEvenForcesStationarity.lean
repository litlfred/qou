import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic
import QOU.Core.BarEvenForcesStationarity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# BarEvenForcesStationarity: the archimedean step

The algebraic part of this module lives in `QOU.Core.BarEvenForcesStationarity` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `deriv_at_one_eq_zero_of_barEven` (kept with it, because their statements or proofs are analytic or use it: `zC_barEven`, `deriv_zD_at_one`, `zD_deriv_ne_zero`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 deriv_at_one_eq_zero_of_barEven

Archimedean step: T3 `deriv_at_one_eq_zero_of_barEven`. The remaining 3 statement(s) of this file are one per module in the `BarEvenForcesStationarity/` chain; import `QOU.Transcendental.Nuclear.BarEvenForcesStationarity.ZDDerivNeZero` for all of them.

-/
namespace QOU.QBeta.BarEven

open Filter Topology

/-- **Bar-evenness forces stationarity at the bar fixed point.**

If `f` agrees with `x ↦ f x⁻¹` near `1` and is differentiable at `1`, then
`deriv f 1 = 0`.

The proof is the one-line differentiation of `f (q⁻¹) = f q` at `q = 1`: the
chain rule contributes the factor `d/dq (q⁻¹) = −1` there, giving
`−f'(1) = f'(1)`.  Nothing about `f` beyond differentiability is used — the
statement is about the involution, not the function. -/
theorem deriv_at_one_eq_zero_of_barEven {f : ℝ → ℝ}
    (hf : DifferentiableAt ℝ f 1)
    (hsym : (fun x : ℝ => f x⁻¹) =ᶠ[𝓝 (1 : ℝ)] f) :
    deriv f 1 = 0 := by
  -- the inverse map has derivative `-1` at `1`
  have hinv : HasDerivAt (fun x : ℝ => x⁻¹) (-1 : ℝ) 1 := by
    simpa using hasDerivAt_inv (one_ne_zero (α := ℝ))
  -- so `x ↦ f x⁻¹` has derivative `-(deriv f 1)` at `1`
  have hcomp : HasDerivAt (fun x : ℝ => f x⁻¹) (deriv f 1 * (-1)) 1 := by
    have hf1 : HasDerivAt f (deriv f 1) ((1 : ℝ)⁻¹) := by
      rw [inv_one]; exact hf.hasDerivAt
    exact hf1.comp (1 : ℝ) hinv
  -- but that function equals `f` near `1`, so it also has derivative `deriv f 1`
  have hf' : HasDerivAt f (deriv f 1) 1 := hf.hasDerivAt
  have hcomp' : HasDerivAt (fun x : ℝ => f x⁻¹) (deriv f 1) 1 :=
    hf'.congr_of_eventuallyEq hsym
  -- uniqueness of the derivative
  have : deriv f 1 * (-1) = deriv f 1 := hcomp.unique hcomp'
  linarith [this]


end QOU.QBeta.BarEven
