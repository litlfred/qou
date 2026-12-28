/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnectionGeneric.MonodromyDiagNe
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `row_low_generic`

The connection formula for `|q| > 1`, off the poles of both sides.

Archimedean step: T3 `row_low_generic`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq Mexp_shift)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ} {σ : ℂ}

variable (h : 0 < σ.im) {p : Param n}

include h

/-- **The connection formula for `|q| > 1`**, away from the poles of the single factors. -/
theorem row_low_generic (hr : -σ ∉ Resonant p) (j : Fin (n + 1)) {z : ℂ} (hz : ¬ InLattice z σ) (hw : ¬ InLattice (z + formShift p) σ)
    (hza : ∀ l, ¬ InLattice (z + p.1 l) σ) (hwa : ∀ l, ¬ InLattice (z + formShift p - p.1 l) σ) (hwb : ∀ k, ¬ InLattice (z + formShift p - p.2 k) σ)
    (h2 : ‖e (-z)‖ < 1) :
    contSolutionLow j z p (-σ) = ∑ l, gSolLow l z p (-σ) * lowerMonodromy l j z p σ := by
  have hq := norm_e_lt h
  have hr' := hr
  simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr'
  obtain ⟨r1, r2, r3, -, -⟩ := hr'
  have row := row_cont h j (z := z + formShift p + σ) (p := -p) (by simpa using res_neg hr) (lat_translate hw 0 1 (by push_cast; ring))
    (fun l => lat_translate (hwa l) 0 1 (by simp only [Prod.fst_neg, Pi.neg_apply]; push_cast; ring)) (by
      rw [prod_a, e_prod, ← e_add, ← e_add, ← e_sub]
      convert h2 using 3
      simp only [Prod.fst_neg, Prod.snd_neg, Pi.neg_apply, Finset.sum_neg_distrib, formShift]; ring)
  rw [Mexp_shift hq] at row
  have t1 := th_ne h hz; have t2 := th_ne h hw
  revert row
  refine Fin.cases (fun row => ?_) (fun j row => ?_) j
  · rw [contSolutionLow_zero h hz hw, row]
    refine Finset.sum_congr rfl fun l _ => ?_
    have t3 := th_ne h (hza l); have t4 := th_ne h (hwa l)
    have d := monodromyDiag_ne h hr l
    rw [gLow_eq h hr l hw (hwa l), ← monodromyDiag_eq h, show Mexp (z + formShift p) (-p) σ l 0 = 1 by simp [Mexp]]
    unfold lowerMonodromy
    simp only [Fin.cases_zero]
    have k1 : thetaRatio (z + p.1 l) z σ * thetaRatio (z + formShift p - p.1 l) (z + formShift p) σ = th (z + p.1 l) σ / th z σ * (th (z + formShift p - p.1 l) σ / th (z + formShift p) σ) := by
      have : e ((z + p.1 l - z) / 2) * e ((z + formShift p - p.1 l - (z + formShift p)) / 2) = 1 := by rw [← e_add, ← e_zero']; congr 1; ring
      rw [thetaRatio_eq, thetaRatio_eq, mul_mul_mul_comm, this, one_mul]
    rw [mul_assoc (monodromyDiag l p σ)⁻¹, k1]
    generalize monodromyDiag l p σ = D at *
    field_simp
  · rw [contSolutionLow_succ h hr j hw (hwb j), row, Finset.mul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    have t3 := th_ne h (hza l); have t4 := th_ne h (hwa l); have t5 := th_ne h (hwb j)
    have t6 := th_ne h fun hk => r2 j (lat_neg hk)
    have t7 : th (p.2 j - p.1 l) σ ≠ 0 := th_ne h fun ⟨m, k, hk⟩ => r3 l j (lat_neg ⟨-m, -k, by push_cast; linear_combination -hk⟩)
    have d := monodromyDiag_ne h hr l
    have hM : Mexp (z + formShift p) (-p) σ l j.succ = qPochInf (e σ) (e σ) ^ 3 * th (z + formShift p - p.2 j) σ * th (z + formShift p + p.2 j - p.1 l) σ * (e (p.2 j) / e (p.1 l))⁻¹ * th (p.1 l) σ /
        (th (z + formShift p) σ * th (z + formShift p - p.1 l) σ * th (p.2 j) σ * th (p.2 j - p.1 l) σ) := by
      have hd : a (-p) l / b σ (-p) j.succ = e (p.2 j - p.1 l) := by
        change e (-p.1 l) / e (-p.2 j) = _; rw [← e_sub]; congr 1; ring
      have h3 : Mexp (z + formShift p) (-p) σ l j.succ = if j.succ = 0 then 1 else
        qPochInf (e σ) (e σ) ^ 3 * jacobiTheta (b σ (-p) j.succ * e (z + formShift p)) (e σ) * jacobiTheta (a (-p) l / b σ (-p) j.succ * e (z + formShift p)) (e σ) * jacobiTheta (a (-p) l) (e σ) /
          (jacobiTheta (e (z + formShift p)) (e σ) * jacobiTheta (a (-p) l * e (z + formShift p)) (e σ) * jacobiTheta (b σ (-p) j.succ) (e σ) * jacobiTheta (a (-p) l / b σ (-p) j.succ) (e σ)) := rfl
      rw [h3, if_neg (Fin.succ_ne_zero j), hd, show jacobiTheta (b σ (-p) j.succ * e (z + formShift p)) (e σ) = th (z + formShift p - p.2 j) σ by
          change jacobiTheta (e (-p.2 j) * _) _ = _; rw [← e_add]; unfold th; congr 2; ring,
        show jacobiTheta (a (-p) l * e (z + formShift p)) (e σ) = th (z + formShift p - p.1 l) σ by
          change jacobiTheta (e (-p.1 l) * _) _ = _; rw [← e_add]; unfold th; congr 2; ring,
        show jacobiTheta (e (p.2 j - p.1 l) * e (z + formShift p)) (e σ) = th (z + formShift p + p.2 j - p.1 l) σ by rw [← e_add]; unfold th; congr 2; ring]
      change _ * th (-p.1 l) σ / (th (z + formShift p) σ * _ * th (-p.2 j) σ * th (p.2 j - p.1 l) σ) = _
      rw [th_neg h, th_neg h]
      have y1 := e_ne_zero (p.1 l); have y2 := e_ne_zero (p.2 j)
      field_simp
    rw [gLow_eq h hr l hw (hwa l), ← monodromyDiag_eq h, hM]
    unfold lowerMonodromy
    simp only [Fin.cases_succ]
    rw [monodromyCoef_eq h, thetaRatio_eq, thetaRatio_eq, thetaRatio_eq, thetaRatio_eq, show halfTheta (p.2 j) σ = e (p.2 j / 2) * th (p.2 j) σ from rfl]
    have k1 : e ((z + p.1 l - z) / 2) * e (p.2 j / 2) * e ((p.1 l - (p.2 j - p.1 l)) / 2) * e (-formShift p) * e ((z - (z + p.2 j)) / 2) *
        e ((z + formShift p + p.2 j - p.1 l - (z + formShift p)) / 2) = e (p.2 j - formShift p) * (e (p.2 j) / e (p.1 l))⁻¹ := by
      rw [← e_sub, ← e_neg]; simp only [← e_add]; congr 1; ring
    generalize gSol l (z + formShift p + σ) (-p) σ = G
    generalize monodromyDiag l p σ = D at *
    generalize e ((z + p.1 l - z) / 2) = PointSpace at *
    generalize e (p.2 j / 2) = E2 at *
    generalize e ((p.1 l - (p.2 j - p.1 l)) / 2) = E3 at *
    generalize e (-formShift p) = E4 at *
    generalize e ((z - (z + p.2 j)) / 2) = E5 at *
    generalize e ((z + formShift p + p.2 j - p.1 l - (z + formShift p)) / 2) = E6 at *
    generalize (e (p.2 j) / e (p.1 l))⁻¹ = E7 at *
    generalize e (p.2 j - formShift p) = E8 at *
    generalize (∏ k, th (p.2 j - p.1 k) σ / th (p.1 k) σ) = X
    generalize (∏ k, if k = j then 1 else th (p.2 k) σ / th (p.2 j - p.2 k) σ) = Y
    have Q0 := pQ_ne h
    generalize qPochInf (e σ) (e σ) = Q at *
    generalize th (z + formShift p) σ = A1 at *
    generalize th (z + formShift p - p.2 j) σ = A2 at *
    generalize th (z + formShift p - p.1 l) σ = A3 at *
    generalize th (z + p.1 l) σ = A4 at *
    generalize th z σ = A5 at *
    generalize th (z + p.2 j) σ = A6 at *
    generalize th (p.2 j) σ = A7 at *
    generalize th (p.1 l) σ = A8 at *
    generalize th (p.2 j - p.1 l) σ = A9 at *
    generalize th (z + formShift p + p.2 j - p.1 l) σ = A10 at *
    by_cases integrand : A6 = 0
    · subst integrand; simp
    field_simp
    linear_combination (X * Y * G * A10 * A8) * k1

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
