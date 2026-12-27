/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.EMul3
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `Aconst_low`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `Aconst_low`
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

theorem Aconst_low (hr : -σ ∉ Resonant p) (l : Fin (n + 1)) : AconstLow l p (-σ) =
    (∏ k, if k = l then 1 else th (p.1 k - p.1 l) σ / th (p.1 k) σ) * (∏ k, th (p.2 k) σ / th (p.2 k - p.1 l) σ) * Aconst l (-p) σ := by
  have lt : ∀ x, InLattice x σ → InLattice x (-σ) := fun x ⟨m, k, hk⟩ => ⟨m, -k, by rw [hk]; push_cast; ring⟩
  simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr
  obtain ⟨r1, r2, r3, r4, r5⟩ := hr
  have a1 : ∀ k, ¬ InLattice (p.1 k) σ := fun k hk => r1 k (lt _ hk)
  have a2 : ∀ k, ¬ InLattice (p.2 k) σ := fun k hk => r2 k (lt _ hk)
  have a3 : ∀ k, ¬ InLattice (p.2 k - p.1 l) σ := fun k ⟨m, i, hk⟩ => r3 l k (lt _ ⟨-m, -i, by push_cast; linear_combination -hk⟩)
  have a4 : ∀ k, k ≠ l → ¬ InLattice (p.1 k - p.1 l) σ := fun k hk h1 => r4 k l hk (lt _ h1)
  have Q0 := pQ_ne h
  have e1 : AconstLow l p (-σ) = th (p.1 l) σ * (qPochInf (e σ) (e σ))⁻¹ * (∏ i, pochShift (p.1 (l.succAbove i) - p.1 l) σ) *
      ((pochShift (p.1 l) σ)⁻¹ * ∏ i, (pochShift (p.1 (l.succAbove i)) σ)⁻¹) * ((pochInv (p.1 l) σ)⁻¹ * ∏ k, (pochShift (p.2 k - p.1 l) σ)⁻¹) * ∏ k, pochShift (p.2 k) σ := by
    unfold AconstLow
    simp only
    rw [Finset.prod_div_distrib, Finset.prod_mul_distrib, Fin.prod_univ_succAbove (fun i => pochLow (a p i) (e (-σ))) l,
      Fin.prod_univ_succ (fun i => pochLow (b (-σ) p i / a p l) (e (-σ))), Fin.prod_univ_succ (fun i => pochLow (b (-σ) p i) (e (-σ)))]
    simp only [b, Fin.cons_zero, Fin.cons_succ, a, ← e_sub, e_mul3]
    rw [low_q h, low_th h, neg_add', th_refl h, low_poch h (ne_q h (a1 l)), low_poch h (y := -σ - p.1 l) (ne_q h fun ⟨m, k, hk⟩ => a1 l ⟨-m, -k - 1, by push_cast; linear_combination -hk⟩),
      Finset.prod_congr rfl fun i _ => low_poch h (ne_q h (a4 _ (Fin.succAbove_ne l i))), Finset.prod_congr rfl fun i _ => low_poch h (ne_q h (a1 (l.succAbove i))),
      Finset.prod_congr rfl fun i _ => low_poch h (ne_q h (a3 i)), Finset.prod_congr rfl fun i _ => low_poch h (ne_q h (a2 i)),
      show pochShift (-σ - p.1 l) σ = pochInv (p.1 l) σ by unfold pochShift pochInv; rw [← e_add, ← e_neg]; congr 2; ring]
    simp only [Finset.prod_inv_distrib]
    have hQ : (qPochInf (e σ) (e σ))⁻¹ ^ 2 * qPochInf (e σ) (e σ) = (qPochInf (e σ) (e σ))⁻¹ := by rw [sq, mul_assoc, inv_mul_cancel₀ Q0, mul_one]
    simp only [div_eq_mul_inv, mul_inv, inv_inv]
    linear_combination (th (p.1 l) σ * (∏ x, pochShift (p.1 (l.succAbove x) - p.1 l) σ) * ((pochShift (p.1 l) σ)⁻¹ * (∏ x, pochShift (p.1 (l.succAbove x)) σ)⁻¹) *
        ((pochInv (p.1 l) σ)⁻¹ * (∏ x, pochShift (p.2 x - p.1 l) σ)⁻¹) * ∏ x, pochShift (p.2 x) σ) * hQ
  have e2 : Aconst l (-p) σ = qPochInf (e σ) (e σ) * (th (p.1 l) σ)⁻¹ * (∏ i, pochInv (p.1 (l.succAbove i) - p.1 l) σ)⁻¹ *
      (pochInv (p.1 l) σ * ∏ i, pochInv (p.1 (l.succAbove i)) σ) * (pochShift (p.1 l) σ * ∏ k, pochInv (p.2 k - p.1 l) σ) * (∏ k, pochInv (p.2 k) σ)⁻¹ := by
    unfold Aconst
    simp only
    rw [Finset.prod_div_distrib, Finset.prod_mul_distrib, Fin.prod_univ_succAbove (fun i => qPochInf (a (-p) i) (e σ)) l,
      Fin.prod_univ_succ (fun i => qPochInf (b σ (-p) i / a (-p) l) (e σ)), Fin.prod_univ_succ (fun i => qPochInf (b σ (-p) i) (e σ))]
    simp only [b, Fin.cons_zero, Fin.cons_succ, a, ← e_sub, Prod.fst_neg, Prod.snd_neg, Pi.neg_apply]
    rw [show jacobiTheta ((e σ)⁻¹ * e (-p.1 l)) (e σ) = th (p.1 l) σ by rw [← th_refl h, ← e_neg, ← e_add]; unfold th; congr 2; ring,
      show qPochInf (e (σ - -p.1 l)) (e σ) = pochShift (p.1 l) σ by unfold pochShift; rw [← e_add]; congr 2; ring]
    have f1 : ∀ x y : ℂ, qPochInf (e (-x - -y)) (e σ) = pochInv (x - y) σ := fun x y => by unfold pochInv; rw [← e_neg]; congr 2; ring
    have f2 : ∀ x : ℂ, qPochInf (e (-x)) (e σ) = pochInv x σ := fun x => by unfold pochInv; rw [← e_neg]
    simp only [f1, f2]
    have hQ : qPochInf (e σ) (e σ) ^ 2 * (qPochInf (e σ) (e σ))⁻¹ = qPochInf (e σ) (e σ) := by rw [sq, mul_assoc, mul_inv_cancel₀ Q0, mul_one]
    simp only [div_eq_mul_inv, mul_inv]
    linear_combination ((th (p.1 l) σ)⁻¹ * (∏ i, pochInv (p.1 (l.succAbove i) - p.1 l) σ)⁻¹ *
      (pochInv (p.1 l) σ * ∏ i, pochInv (p.1 (l.succAbove i)) σ) * (pochShift (p.1 l) σ * ∏ k, pochInv (p.2 k - p.1 l) σ) * (∏ k, pochInv (p.2 k) σ)⁻¹) * hQ
  rw [e1, e2, Fin.prod_univ_succAbove _ l, if_pos rfl, one_mul]
  simp only [Fin.succAbove_ne, if_false, th_AB h, Finset.prod_div_distrib, Finset.prod_mul_distrib, Finset.prod_inv_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  have n1 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochShift_ne h (a4 _ (Fin.succAbove_ne l i))
  have n2 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochInv_ne h (a4 _ (Fin.succAbove_ne l i))
  have n3 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochShift_ne h (a1 (l.succAbove i))
  have n4 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochInv_ne h (a1 (l.succAbove i))
  have n5 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochShift_ne h (a3 i)
  have n6 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochInv_ne h (a3 i)
  have n7 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochShift_ne h (a2 i)
  have n8 := Finset.prod_ne_zero_iff.2 fun i (_ : i ∈ Finset.univ) => pochInv_ne h (a2 i)
  have n9 := pochShift_ne h (a1 l); have n10 := pochInv_ne h (a1 l)
  have n11 := pow_ne_zero n Q0
  clear e1 e2 r1 r2 r3 r4 r5 a1 a2 a3 a4 lt
  generalize ∏ i, pochShift (p.1 (l.succAbove i) - p.1 l) σ = X1 at *
  generalize ∏ i, pochInv (p.1 (l.succAbove i) - p.1 l) σ = Y1 at *
  generalize ∏ i, pochShift (p.1 (l.succAbove i)) σ = X2 at *
  generalize ∏ i, pochInv (p.1 (l.succAbove i)) σ = Y2 at *
  generalize ∏ i, pochShift (p.2 i - p.1 l) σ = X3 at *
  generalize ∏ i, pochInv (p.2 i - p.1 l) σ = Y3 at *
  generalize ∏ i, pochShift (p.2 i) σ = X4 at *
  generalize ∏ i, pochInv (p.2 i) σ = Y4 at *
  generalize pochShift (p.1 l) σ = x at *
  generalize pochInv (p.1 l) σ = y at *
  generalize qPochInf (e σ) (e σ) = Q at *
  generalize Q ^ n = R at *
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
