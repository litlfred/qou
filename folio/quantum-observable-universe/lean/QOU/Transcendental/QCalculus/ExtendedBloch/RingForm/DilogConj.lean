import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtConj
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.ImCLiTwoExtOfReal

/-!
# The dilogarithm of a conjugate number, also on the real axis

Archimedean step: T3 cLiTwoExt_conj_of_notCut
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.MathlibExt ComplexConjugate

/-- `Li₂` commutes with conjugation away from `(1, ∞)`. -/
theorem cLiTwoExt_conj_of_notCut {z : ℂ} (hz : z ∈ notCut) :
    cLiTwoExt (conj z) = conj (cLiTwoExt z) := by
  by_cases h : z.im = 0
  · have h1 : z.re < 1 := (mem_notCut_iff.1 hz).resolve_left (not_not.2 h)
    have e : z = (z.re : ℂ) := Complex.ext rfl h
    have h2 : (cLiTwoExt z).im = 0 := by
      rw [e]; exact QOU.Archimedean.FiveTermProof.im_cLiTwoExt_ofReal h1.le
    rw [conj_eq_iff_im.2 h, conj_eq_iff_im.2 h2]
  · exact cLiTwoExt_conj h

end ExtendedBloch
