/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FirstPrefactorIdentity.PoleResidueSplit
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `pre_one`

The first identity between the prefactors and the residues.

Archimedean step: T3 `pre_one`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

/-- **First prefactor identity.** -/
theorem pre_one {τ z : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) (hz : OffLattice z τ) (j : Fin (n + 1)) :
    diagWeight τ j * prefactor j z p τ * nodeWeight (b (-1 / τ) (τ⁻¹ • p)) j * poleResidue z (shiftA p) (shiftB τ p) τ 0 =
      poleResidue z (shiftA p) (shiftB τ p) τ j * nodeWeight (b (-1 / τ) (τ⁻¹ • p)) 0 * prefactor j (z / τ) (τ⁻¹ • p) (-1 / τ) := by
  have h' := dual_im h
  have h0 := im_swapPeriods h
  have hp' := hp.sw h0
  refine Fin.cases ?_ (fun j => ?_) j
  · rw [prefactor_zero h hz, prefactor_zero h' (hz.sw h0), diagWeight, if_pos rfl]; ring
  have e1 : ∀ (p : Param n) (τ : ℂ), (∏ i, qPochInf (e τ * a p i / b τ p 0) (e τ)) = ∏ i, qPochInf (a p i) (e τ) := fun p τ => by
    simp only [b, Fin.cons_zero]; exact Finset.prod_congr rfl fun i _ => by rw [mul_div_cancel_left₀ _ (e_ne_zero _)]
  have e2 : ∀ (p : Param n) (τ : ℂ), (∏ i, qPochInf (e τ * b τ p i / b τ p 0) (e τ)) = ∏ i, qPochInf (b τ p i) (e τ) := fun p τ => by
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [show b τ p 0 = e τ from rfl, mul_div_cancel_left₀ _ (e_ne_zero _)]
  have hθ := theta_quot h z (p.2 j)
  have q1 : qPochInf (e τ) (e τ) ≠ 0 := qPoch_ne_zero h fun k m hk => by
    have := congrArg im hk
    simp at this
    have h1 : 0 < τ.im + k * τ.im := by positivity
    linarith
  have hE : e ((τ - 1 - p.2 j) * z / τ) * e (polePoint (shiftB τ p) τ 0 * z / τ) = e (polePoint (shiftB τ p) τ j.succ * z / τ) := by
    rw [← e_add]; congr 1; simp only [polePoint, shiftB, Fin.cons_zero, Fin.cons_succ]; ring
  have t1 : (τ⁻¹ • p).2 j - -1 / τ = (p.2 j + 1) / τ := by simp only [Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; field_simp; ring
  have t2 : (τ⁻¹ • p).2 j + z / τ - -1 / τ = (p.2 j + z + 1) / τ := by simp only [Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; field_simp; ring
  have n1 : th (p.2 j - τ) τ ≠ 0 := th_ne_zero h fun m k hk => hp.bl j m (k + 1) (by push_cast; linear_combination hk)
  have n2 : th z τ ≠ 0 := th_ne_zero h hz
  have n3 : th ((p.2 j + 1) / τ) (-1 / τ) ≠ 0 := by
    rw [← t1]
    exact th_ne_zero h' fun m k hk => hp'.bl j m (k + 1) (by push_cast; linear_combination hk)
  have n4 : th (z / τ) (-1 / τ) ≠ 0 := th_ne_zero h' (hz.sw h0)
  rw [poleResidue_split h hp, poleResidue_split h hp, prefactor_succ, prefactor_succ, Bconst_succ, Bconst_succ, e1, e2, e1, e2, diagWeight, if_neg (Fin.succ_ne_zero j), t1, t2, ← hE]
  have m1 := prod_a_ne h hp
  have m2 := prod_a_ne h' hp'
  have m3 := prod_b_ne h hp
  have m4 := prod_b_ne h' hp'
  have m5 := prod_ab_ne h hp j.succ
  have m6 := prod_ab_ne h' hp' j.succ
  have m7 := (split_dual (GenericParam_of h' hp') j.succ).2
  generalize (∏ i, qPochInf (a p i) (e τ)) = x1 at *
  generalize (∏ i, qPochInf (a (τ⁻¹ • p) i) (e (-1 / τ))) = x2 at *
  generalize (∏ i, qPochInf (b τ p i) (e τ)) = x3 at *
  generalize (∏ i, qPochInf (b (-1 / τ) (τ⁻¹ • p) i) (e (-1 / τ))) = x4 at *
  generalize (∏ i, qPochInf (e τ * a p i / b τ p j.succ) (e τ)) = x5 at *
  generalize (∏ i, qPochInf (e (-1 / τ) * a (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j.succ) (e (-1 / τ))) = x6 at *
  generalize (∏ i, qPochInf (e (-1 / τ) * b (-1 / τ) (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) j.succ) (e (-1 / τ))) = x7 at *
  generalize (∏ i, qPochInf (e τ * b τ p i / b τ p j.succ) (e τ)) = x8
  generalize nodeWeight (b (-1 / τ) (τ⁻¹ • p)) j.succ = k1
  generalize nodeWeight (b (-1 / τ) (τ⁻¹ • p)) 0 = k0
  generalize qPochInf (e τ) (e τ) = P at *
  generalize qPochInf (e (-1 / τ)) (e (-1 / τ)) = Q at *
  generalize th (p.2 j - τ) τ = y1 at *
  generalize th z τ = y2 at *
  generalize th ((p.2 j + 1) / τ) (-1 / τ) = y3 at *
  generalize th (z / τ) (-1 / τ) = y4 at *
  generalize th (p.2 j + z - τ) τ = y5 at *
  generalize th ((p.2 j + z + 1) / τ) (-1 / τ) = y6 at *
  generalize e ((τ - 1 - p.2 j) * z / τ) = PointSpace at *
  generalize e (polePoint (shiftB τ p) τ 0 * z / τ) = E2 at *
  generalize resPh τ = R
  field_simp
  linear_combination (R * E2 * k0 * k1 * x8 * Q) * hθ

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
