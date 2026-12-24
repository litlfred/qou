/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.AconstLow
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `Bconst_low`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `Bconst_low`
-/

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ}

set_option linter.unusedSectionVars false

variable {σ : ℂ} (h : 0 < σ.im)

include h

variable {p : Param n}

theorem Bconst_low (hr : -σ ∉ Resonant p) (j : Fin n) : BconstLow j.succ p (-σ) =
    -(e σ * e (p.2 j)) * (th (p.2 j) σ / qPochInf (e σ) (e σ) ^ 3) ^ 2 * (∏ k, th (p.2 j - p.1 k) σ / th (p.1 k) σ) *
      (∏ k, if k = j then 1 else th (p.2 k) σ / th (p.2 j - p.2 k) σ) * Bconst j.succ (-p) σ := by
  have lt : ∀ x, InLattice x σ → InLattice x (-σ) := fun x ⟨m, k, hk⟩ => ⟨m, -k, by rw [hk]; push_cast; ring⟩
  simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr
  obtain ⟨r1, r2, r3, r4, r5⟩ := hr
  have a1 : ∀ k, ¬ InLattice (p.1 k) σ := fun k hk => r1 k (lt _ hk)
  have a2 : ∀ k, ¬ InLattice (p.2 k) σ := fun k hk => r2 k (lt _ hk)
  have a3 : ∀ k, ¬ InLattice (p.2 j - p.1 k) σ := fun k ⟨m, i, hk⟩ => r3 k j (lt _ ⟨-m, -i, by push_cast; linear_combination -hk⟩)
  have a4 : ∀ k, k ≠ j → ¬ InLattice (p.2 j - p.2 k) σ := fun k hk h1 => r5 j k hk.symm (lt _ h1)
  have a5 : ¬ InLattice (p.2 j + σ) σ := fun ⟨m, i, hk⟩ => a2 j ⟨m, i - 1, by push_cast; linear_combination hk⟩
  have Q0 := pQ_ne h
  have e1 : BconstLow j.succ p (-σ) = (∏ k, pochShift (p.1 k) σ)⁻¹ * (∏ k, pochInv (p.2 j - p.1 k) σ) * ((pochInv (p.2 j + σ) σ)⁻¹ * ((qPochInf (e σ) (e σ))⁻¹ *
      ∏ k, if k = j then 1 else (pochInv (p.2 j - p.2 k) σ)⁻¹)) * (qPochInf (e σ) (e σ) * ∏ k, pochShift (p.2 k) σ) * (qPochInf (e σ) (e σ))⁻¹ ^ 3 * th (p.2 j) σ := by
    unfold BconstLow
    simp only [if_neg (Fin.succ_ne_zero j)]
    have g1 : ∀ k, pochLow (e (-σ) * b (-σ) p (Fin.succ k) / b (-σ) p j.succ) (e (-σ)) = if k = j then (qPochInf (e σ) (e σ))⁻¹ else (pochInv (p.2 j - p.2 k) σ)⁻¹ := fun k => by
      simp only [b, Fin.cons_succ, ← e_sub, ← e_add]
      split_ifs with hk
      · subst hk; rw [add_sub_cancel_right, low_q h]
      · rw [low_poch h (ne_q h fun ⟨m, i, hi⟩ => a4 k hk ⟨-m, -i - 1, by push_cast; linear_combination -hi⟩)]
        congr 1; unfold pochShift pochInv; rw [← e_add, ← e_neg]; congr 2; ring
    rw [Finset.prod_div_distrib, Finset.prod_mul_distrib, Finset.prod_mul_distrib, Fin.prod_univ_succ (fun i => pochLow (e (-σ) * b (-σ) p i / b (-σ) p j.succ) (e (-σ))),
      Fin.prod_univ_succ (fun i => pochLow (b (-σ) p i) (e (-σ))), Finset.prod_congr rfl fun k _ => g1 k, prod_ite_one]
    simp only [b, Fin.cons_zero, Fin.cons_succ, a, ← e_sub, ← e_add, e_mul3]
    have g2 : ∀ k, pochLow (e (-σ + p.1 k - p.2 j)) (e (-σ)) = (pochInv (p.2 j - p.1 k) σ)⁻¹ := fun k => by
      rw [low_poch h (ne_q h fun ⟨m, i, hi⟩ => a3 k ⟨-m, -i - 1, by push_cast; linear_combination -hi⟩)]
      congr 1; unfold pochShift pochInv; rw [← e_add, ← e_neg]; congr 2; ring
    have g3 : pochLow (e (-σ + -σ - p.2 j)) (e (-σ)) = (pochInv (p.2 j + σ) σ)⁻¹ := by
      rw [low_poch h (ne_q h fun ⟨m, i, hi⟩ => a5 ⟨-m, -i - 1, by push_cast; linear_combination -hi⟩)]
      congr 1; unfold pochShift pochInv; rw [← e_add, ← e_neg]; congr 2; ring
    rw [low_q h, low_th h, neg_add', th_refl h, g3, Finset.prod_congr rfl fun k _ => g2 k, Finset.prod_congr rfl fun i _ => low_poch h (ne_q h (a1 i)),
      Finset.prod_congr rfl fun i _ => low_poch h (ne_q h (a2 i))]
    simp only [Finset.prod_inv_distrib, div_eq_mul_inv, mul_inv, inv_inv]
    ring
  have e2 : Bconst j.succ (-p) σ = (∏ k, pochInv (p.1 k) σ) * (∏ k, pochShift (p.2 j - p.1 k) σ)⁻¹ * (pochShift (p.2 j + σ) σ * (qPochInf (e σ) (e σ) *
      ∏ k, if k = j then 1 else pochShift (p.2 j - p.2 k) σ)) * ((qPochInf (e σ) (e σ))⁻¹ * (∏ k, pochInv (p.2 k) σ)⁻¹) * qPochInf (e σ) (e σ) ^ 3 * (th (p.2 j) σ)⁻¹ := by
    unfold Bconst
    simp only [if_neg (Fin.succ_ne_zero j)]
    have g1 : ∀ k, qPochInf (e σ * b σ (-p) (Fin.succ k) / b σ (-p) j.succ) (e σ) = if k = j then qPochInf (e σ) (e σ) else pochShift (p.2 j - p.2 k) σ := fun k => by
      simp only [b, Fin.cons_succ, ← e_sub, ← e_add, Prod.snd_neg, Pi.neg_apply]
      split_ifs with hk
      · subst hk; rw [add_sub_cancel_right]
      · unfold pochShift; rw [← e_add]; congr 2; ring
    rw [Finset.prod_div_distrib, Finset.prod_mul_distrib, Finset.prod_mul_distrib, Fin.prod_univ_succ (fun i => qPochInf (e σ * b σ (-p) i / b σ (-p) j.succ) (e σ)),
      Fin.prod_univ_succ (fun i => qPochInf (b σ (-p) i) (e σ)), Finset.prod_congr rfl fun k _ => g1 k, prod_ite_one]
    simp only [b, Fin.cons_zero, Fin.cons_succ, a, ← e_sub, ← e_add, Prod.fst_neg, Prod.snd_neg, Pi.neg_apply]
    have g2 : ∀ k, qPochInf (e (σ + -p.1 k - -p.2 j)) (e σ) = pochShift (p.2 j - p.1 k) σ := fun k => by unfold pochShift; rw [← e_add]; congr 2; ring
    have g3 : qPochInf (e (σ + σ - -p.2 j)) (e σ) = pochShift (p.2 j + σ) σ := by unfold pochShift; rw [← e_add]; congr 2; ring
    have f2 : ∀ x : ℂ, qPochInf (e (-x)) (e σ) = pochInv x σ := fun x => by unfold pochInv; rw [← e_neg]
    simp only [f2, g2, g3]
    rw [show jacobiTheta ((e σ)⁻¹ * e (-p.2 j)) (e σ) = th (p.2 j) σ by rw [← th_refl h, ← e_neg, ← e_add]; unfold th; congr 2; ring]
    simp only [div_eq_mul_inv, mul_inv]
    ring
  have e3 : ∏ k, pochShift (p.2 k) σ = pochShift (p.2 j) σ * ∏ k, if k = j then 1 else pochShift (p.2 k) σ := by
    rw [← prod_ite_one]; exact Finset.prod_congr rfl fun k _ => by split_ifs with hk; exacts [by rw [hk], rfl]
  have e4 : ∏ k, pochInv (p.2 k) σ = pochInv (p.2 j) σ * ∏ k, if k = j then 1 else pochInv (p.2 k) σ := by
    rw [← prod_ite_one]; exact Finset.prod_congr rfl fun k _ => by split_ifs with hk; exacts [by rw [hk], rfl]
  have t1 := th_add h (p.2 j)
  rw [th_AB h, th_AB h] at t1
  have e5 : ∏ k, (if k = j then 1 else th (p.2 k) σ / th (p.2 j - p.2 k) σ) = (∏ k, if k = j then 1 else pochShift (p.2 k) σ) * (∏ k, if k = j then 1 else pochInv (p.2 k) σ) *
      ((∏ k, if k = j then 1 else pochShift (p.2 j - p.2 k) σ)⁻¹ * (∏ k, if k = j then 1 else (pochInv (p.2 j - p.2 k) σ)⁻¹)) := by
    rw [← Finset.prod_inv_distrib, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun k _ => ?_
    split_ifs with hk
    · simp
    · rw [th_AB h, th_AB h, mul_div_mul_right _ _ Q0, div_eq_mul_inv, mul_inv]
  have ni : ∀ f : Fin n → ℂ, (∀ k, k ≠ j → f k ≠ 0) → (∏ k, if k = j then 1 else f k) ≠ 0 := fun f hf => Finset.prod_ne_zero_iff.2 fun k _ => by
    split_ifs with hk; exacts [one_ne_zero, hf k hk]
  have n1 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochShift_ne h (a1 i)
  have n2 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochInv_ne h (a1 i)
  have n3 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochShift_ne h (a3 i)
  have n4 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochInv_ne h (a3 i)
  have n5 := ni _ fun k _ => pochShift_ne h (a2 k)
  have n6 := ni _ fun k _ => pochInv_ne h (a2 k)
  have n7 := ni _ fun k hk => pochShift_ne h (a4 k hk)
  have n8 := pochShift_ne h (a2 j); have n9 := pochInv_ne h (a2 j); have n10 := pochShift_ne h a5; have n11 := pochInv_ne h a5
  have n12 := pow_ne_zero n Q0
  have y0 := mul_ne_zero (e_ne_zero σ) (e_ne_zero (p.2 j))
  rw [e1, e2, e3, e4, e5]
  simp only [th_AB h, Finset.prod_div_distrib, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  clear e1 e2 e3 e4 e5 r1 r2 r3 r4 r5 a1 a2 a3 a4 a5 lt ni
  generalize ∏ k, pochShift (p.1 k) σ = X1 at *
  generalize ∏ k, pochInv (p.1 k) σ = Y1 at *
  generalize ∏ k, pochShift (p.2 j - p.1 k) σ = X2 at *
  generalize ∏ k, pochInv (p.2 j - p.1 k) σ = Y2 at *
  generalize (∏ k, if k = j then 1 else pochShift (p.2 k) σ) = X3 at *
  generalize (∏ k, if k = j then 1 else pochInv (p.2 k) σ) = Y3 at *
  generalize (∏ k, if k = j then 1 else pochShift (p.2 j - p.2 k) σ) = X4 at *
  generalize (∏ k, if k = j then 1 else (pochInv (p.2 j - p.2 k) σ)⁻¹) = Y4 at *
  generalize pochShift (p.2 j + σ) σ = u at *
  generalize pochInv (p.2 j + σ) σ = v at *
  generalize pochShift (p.2 j) σ = x at *
  generalize pochInv (p.2 j) σ = y at *
  generalize e σ * e (p.2 j) = w at *
  generalize qPochInf (e σ) (e σ) = Q at *
  have t2 : -w * (u * v) = x * y := mul_right_cancel₀ Q0 (by rw [mul_assoc, t1]; field_simp)
  field_simp
  linear_combination (-Y4) * t2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
