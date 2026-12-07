import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Core.ConvolutionFlowFibre

/-!
# ConvolutionFlowFibre: the archimedean step

The algebraic part of this module lives in `QOU.Core.ConvolutionFlowFibre` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `halfTwist_one` (kept with it, because their statements or proofs are analytic or use it: `halfTwist`, `halfTwist_add`, `fullTwist`, `halfTwist_unit`, `alt_eigen_arg`, `altEigen`, `altEigen_one`, `altEigen_eq_scale_halfTwist`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 halfTwist_one
-/
namespace QOU.MassTheory.ConvolutionFlowFibre

open Complex Real

/-- The half twist at time `t`: rotate the relative coordinate by `π t`. -/
noncomputable def halfTwist (t : ℝ) (r : ℂ) : ℂ := r * exp (↑(π * t) * I)

/-- **One half twist exchanges**: `r ↦ −r`. -/
theorem halfTwist_one (r : ℂ) : halfTwist 1 r = -r := by
  unfold halfTwist
  rw [mul_one, exp_pi_mul_I]; ring

/-- **The half twist is a flow.** -/
theorem halfTwist_add (s t : ℝ) (r : ℂ) : halfTwist (s + t) r = halfTwist t (halfTwist s r) := by
  unfold halfTwist
  rw [mul_assoc, ← Complex.exp_add]
  congr 2
  push_cast; ring

/-- **Two half twists are a full turn.** -/
theorem fullTwist (r : ℂ) : halfTwist 2 r = r := by
  rw [show (2 : ℝ) = 1 + 1 by norm_num, halfTwist_add, halfTwist_one, halfTwist_one, neg_neg]

/-- **On the direction, the half twist is the fibre flow `θ ↦ θ + πt`.** -/
theorem halfTwist_unit (θ t : ℝ) :
    halfTwist t (exp (↑θ * I)) = exp (↑(θ + π * t) * I) := by
  unfold halfTwist
  rw [← Complex.exp_add]
  congr 1
  push_cast; ring

/-- **The Alt eigenvalue has phase `π`** for `q > 0`. -/
theorem alt_eigen_arg (q : ℝ) (hq : 0 < q) : arg (-(q : ℂ)⁻¹) = π := by
  have : (-(q : ℂ)⁻¹) = ((-q⁻¹ : ℝ) : ℂ) := by push_cast; ring
  rw [this, arg_ofReal_of_neg (by simpa using inv_pos.2 hq)]

/-- The Alt-channel flow `q^{−t} e^{iπt}`. -/
noncomputable def altEigen (q t : ℝ) : ℂ := ((q ^ (-t) : ℝ) : ℂ) * exp (↑(π * t) * I)

/-- **At `t = 1` the flow is the Alt eigenvalue `−q⁻¹`.** -/
theorem altEigen_one (q : ℝ) (hq : 0 < q) : altEigen q 1 = -(q : ℂ)⁻¹ := by
  unfold altEigen
  rw [Real.rpow_neg hq.le, Real.rpow_one, mul_one, exp_pi_mul_I]
  push_cast; ring

/-- **The flow's phase factor is the half twist's**: `altEigen q t = q^{−t} · (halfTwist t 1)`. -/
theorem altEigen_eq_scale_halfTwist (q t : ℝ) :
    altEigen q t = ((q ^ (-t) : ℝ) : ℂ) * halfTwist t 1 := by
  unfold altEigen halfTwist; ring

end QOU.MassTheory.ConvolutionFlowFibre
