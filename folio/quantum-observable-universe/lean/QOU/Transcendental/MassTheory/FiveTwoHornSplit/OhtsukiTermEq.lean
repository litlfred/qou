import QOU.Transcendental.MassTheory.FiveTwoHornSplit.NormOhtsukiPhase

/-!
# `FiveTwoHornSplit`, step 11 of 20: `ohtsukiTerm_eq`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 ohtsukiTerm_eq
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem ohtsukiTerm_eq {N i j : ℕ} (hi : i < N) (hj : j < N) :
    ohtsukiTerm N i j = ohtsukiPhase N i j * (ohtsukiAmp N i j : ℂ) := by
  have hSi : (sinProd N i : ℂ) ≠ 0 := by exact_mod_cast (sinProd_pos hi).ne'
  have hSj : (sinProd N j : ℂ) ≠ 0 := by exact_mod_cast (sinProd_pos hj).ne'
  have hS : (sinProd N i : ℂ) * (sinProd N j : ℂ) ^ 2 ≠ 0 := mul_ne_zero hSi (pow_ne_zero 2 hSj)
  have sp_eq : ∀ n, (sinProd N n : ℂ) = QOU.Core.FiveTwoHornGeneric.sp
      (fun j => ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ)) n := fun n => by
    unfold sinProd QOU.Core.FiveTwoHornGeneric.sp; push_cast; rfl
  have hq : ∀ n, qPochZ N n = QOU.Core.FiveTwoHornGeneric.qPochG (hornUnit N) n := fun n => by
    unfold qPochZ QOU.Core.FiveTwoHornGeneric.qPochG; rw [zetaN_eq]
  let w : ℂˣ := Units.mk0 (hornUnit N) (hornUnit_ne_zero N)
  have hw : (w : ℂ) = hornUnit N := rfl
  have h := QOU.Core.FiveTwoHornGeneric.ohtsukiTermG_eq (N : ℂ) Complex.I w
    (fun j => ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ)) Complex.I_mul_I
    (by rw [hw]; exact hornFactor N) i j
  have hQ : ∀ {n}, n < N → qPochZ N n ≠ 0 := fun {n} hn h0 => by
    have := norm_qPochZ hn
    rw [h0, norm_zero] at this
    exact (sinProd_pos hn).ne' this.symm
  have hq2 : qPochZ N i * qPochZ N j ^ 2 ≠ 0 := mul_ne_zero (hQ hi) (pow_ne_zero 2 (hQ hj))
  rw [← sp_eq, ← sp_eq, hw, ← hq, ← hq] at h
  have hnum : QOU.Core.FiveTwoHornGeneric.ohtsukiNumG (N : ℂ) w i j
      = (N : ℂ) ^ 2 * zetaN N * (zetaN N)⁻¹ ^ (i * j) := by
    unfold QOU.Core.FiveTwoHornGeneric.ohtsukiNumG
    rw [zetaN_eq, hw, Units.val_inv_eq_inv_val, Units.val_pow_eq_pow_val, hw]
  have hph : QOU.Core.FiveTwoHornGeneric.ohtsukiPhaseG Complex.I w i j = ohtsukiPhase N i j := by
    unfold QOU.Core.FiveTwoHornGeneric.ohtsukiPhaseG ohtsukiPhase ohtsukiExponent
      QOU.Core.FiveTwoHornGeneric.ohtsukiExponentG
    rw [Units.val_zpow_eq_zpow_val, hw]
  rw [hnum, hph] at h
  unfold ohtsukiTerm ohtsukiAmp
  push_cast
  rw [← mul_div_assoc, div_eq_div_iff hq2 hS]
  linear_combination h

end QOU.Knot.FiveTwoHorn
