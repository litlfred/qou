import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Darboux
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.OpenPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormCoeEqMin

/-!
# The Möbius energy of a closed curve: `hasDerivAt_prim`

Archimedean step: T3 `hasDerivAt_prim`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

theorem hasDerivAt_prim {ℓ a : ℝ} (h0 : 0 < a) (h1 : a < ℓ) :
    HasDerivAt (prim ℓ) (1 / ‖(a : AddCircle ℓ)‖ ^ 2) a := by
  have hl : 0 < ℓ := h0.trans h1
  have hA : HasDerivAt (fun x : ℝ => -1 / x + 2 / ℓ) (1 / a ^ 2) a := by
    refine (((hasDerivAt_inv h0.ne').const_mul (-1)).add_const (2 / ℓ)).congr_deriv ?_ |>.congr_of_eventuallyEq
      (.of_forall fun x => ?_)
    · field_simp
    · simp [div_eq_mul_inv]
  have hB : HasDerivAt (fun x : ℝ => 1 / (ℓ - x) - 2 / ℓ) (1 / (ℓ - a) ^ 2) a := by
    have h := (((hasDerivAt_id a).const_sub ℓ).inv (sub_pos.2 h1).ne').sub_const (2 / ℓ)
    refine (h.congr_deriv ?_).congr_of_eventuallyEq (.of_forall fun x => ?_)
    · simp
    · simp
  rw [norm_coe_eq_min h0.le h1.le]
  rcases lt_trichotomy a (ℓ / 2) with h | h | h
  · rw [min_eq_left (by linarith)]
    refine hA.congr_of_eventuallyEq ?_
    filter_upwards [Iio_mem_nhds h] with x hx
    exact if_pos (le_of_lt hx)
  · have e : ℓ - a = a := by linarith
    rw [e, min_self]
    rw [e] at hB
    have hl' : HasDerivWithinAt (prim ℓ) (1 / a ^ 2) (Iic a) a := by
      refine hA.hasDerivWithinAt.congr (fun x hx => if_pos (by rw [← h]; exact hx)) (if_pos h.le)
    have hr' : HasDerivWithinAt (prim ℓ) (1 / a ^ 2) (Ici a) a := by
      refine hB.hasDerivWithinAt.congr (fun x hx => ?_) ?_
      · rcases (show a ≤ x from hx).eq_or_lt with rfl | hx
        · rw [prim, if_pos h.le, e, h]; field_simp; norm_num
        · exact if_neg (by rw [← h]; exact not_le.2 hx)
      · rw [prim, if_pos h.le, e, h]; field_simp; norm_num
    simpa using hl'.union hr'
  · rw [min_eq_right (by linarith)]
    refine hB.congr_of_eventuallyEq ?_
    filter_upwards [Ioi_mem_nhds h] with x hx
    exact if_neg (not_le.2 hx)

end MobiusEnergy
