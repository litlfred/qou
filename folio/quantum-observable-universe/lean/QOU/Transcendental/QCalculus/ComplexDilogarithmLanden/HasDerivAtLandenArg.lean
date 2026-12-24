import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.DilogArgumentMaps

/-!
# `ComplexDilogarithmLanden`, step 2 of 6: `hasDerivAt_landenArg`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmLanden` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 hasDerivAt_landenArg
-/

namespace QOU.MathlibExt

open Complex

/-- The derivative of the Landen substitution. -/
theorem hasDerivAt_landenArg {z : ℂ} (hz1 : z - 1 ≠ 0) :
    HasDerivAt (fun w : ℂ => w / (w - 1)) (-1 / (z - 1) ^ 2) z := by
  have h := (hasDerivAt_id z).div ((hasDerivAt_id z).sub_const 1) hz1
  simp only [id_eq] at h
  refine h.congr_deriv ?_
  field_simp
  ring
end QOU.MathlibExt
