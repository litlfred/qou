import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.SummableG
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GARec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GBRec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.ContinuousAtSeries

/-!
# `GaroufalidisWheelerFigureEightDet`, step 8 of 15: `gA_gB_casoratian`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 gA_gB_casoratian
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- The Casoratian of `A` and `B` is `1`. -/
theorem gA_gB_casoratian (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (y : ℂ) :
    gA q (q * y) * gA q y + gB q (q * y) * gA q y - gA q (q * y) * gB q y = 1 := by
  set D : ℂ → ℂ := fun y => gA q (q * y) * gA q y + gB q (q * y) * gA q y - gA q (q * y) * gB q y
  have hstep : ∀ y, D (q * y) = D y := by
    intro y
    simp only [D]
    linear_combination gA q (q * y) * gB_rec hq0 hq y - gB q (q * y) * gA_rec hq0 hq y
  have hpow : ∀ n : ℕ, D (q ^ n * y) = D y := by
    intro n
    induction n with
    | zero => rw [pow_zero, one_mul]
    | succ n ih => rw [pow_succ', mul_assoc, hstep, ih]
  have cA : ContinuousAt (gA q) 0 := continuousAt_series (summable_g hq0 hq 1).1
  have cB : ContinuousAt (gB q) 0 := continuousAt_series (summable_g hq0 hq 1).2
  have cq : ContinuousAt (fun y : ℂ => q * y) 0 := by fun_prop
  have cA' : ContinuousAt (fun y => gA q (q * y)) 0 :=
    ContinuousAt.comp (g := gA q) (by simpa using cA) cq
  have cB' : ContinuousAt (fun y => gB q (q * y)) 0 :=
    ContinuousAt.comp (g := gB q) (by simpa using cB) cq
  have cD : ContinuousAt D 0 := ((cA'.mul cA).add (cB'.mul cA)).sub (cA'.mul cB)
  have hlim : Tendsto (fun n : ℕ => q ^ n * y) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).mul_const y
  have h1 : Tendsto (fun n : ℕ => D (q ^ n * y)) atTop (𝓝 (D 0)) := cD.tendsto.comp hlim
  simp only [hpow] at h1
  have hA0 : gA q 0 = 1 := by
    unfold gA
    rw [tsum_eq_single 0 fun k hk => by rw [zero_pow hk, mul_zero]]
    simp [gCoef, qPochFin]
  have hB0 : gB q 0 = 0 := by
    unfold gB
    rw [tsum_eq_single 0 fun k hk => by rw [zero_pow hk, mul_zero]]
    simp [harm]
  have h2 : D 0 = 1 := by simp [D, hA0, hB0]
  exact (tendsto_nhds_unique h1 tendsto_const_nhds).symm.trans h2

end QOU.QCalculus.GaroufalidisWheelerFigureEight
