import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.LiftOfFlat
import QOU.Core.ExtendedBlochTurn

/-!
# Complex conjugation on the logarithms, and on `ℂ/π²ℤ`

Definitions only: conjugation as an endomorphism of `(ℂ, ℂ, exp)`, conjugation modulo `π²`, and the real
part modulo `π²`.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing QOU.MathlibExt ComplexConjugate

/-- **Conjugation** on the complex numbers with their logarithms. -/
noncomputable def conjHom : Hom complexLog complexLog where
  ring := starRingEnd ℂ
  log := (starRingEnd ℂ).toAddMonoidHom
  ex_log e := by
    refine isLog_complexLog_iff.2 ⟨?_, ?_⟩
    · exact (map_ne_zero _).2 (exp_ne_zero e)
    · change exp (2 * conj e) = conj (exp e) ^ 2
      rw [← exp_conj, two_mul, exp_add, sq]
  sgn_le _ hs := map_mem_signs _ hs

/-- Conjugation modulo `π²`. -/
noncomputable def conjCls : CModPiSq →+ CModPiSq :=
  QuotientAddGroup.map _ _ (starRingEnd ℂ).toAddMonoidHom <| by
    rw [AddSubgroup.zmultiples_le]
    refine AddSubgroup.mem_comap.2 (AddSubgroup.mem_zmultiples_iff.2 ⟨1, ?_⟩)
    change (1 : ℤ) • (Real.pi : ℂ) ^ 2 = conj ((Real.pi : ℂ) ^ 2)
    rw [one_zsmul, map_pow, conj_ofReal]

/-- The real part of a number modulo `π²`. -/
noncomputable def rePart : CModPiSq →+ ℝ ⧸ AddSubgroup.zmultiples (Real.pi ^ 2) :=
  QuotientAddGroup.map _ _ reAddGroupHom <| by
    rw [AddSubgroup.zmultiples_le]
    refine AddSubgroup.mem_comap.2 (AddSubgroup.mem_zmultiples_iff.2 ⟨1, ?_⟩)
    change (1 : ℤ) • Real.pi ^ 2 = ((Real.pi : ℂ) ^ 2).re
    rw [one_zsmul, ← ofReal_pow, ofReal_re]

end ExtendedBloch
