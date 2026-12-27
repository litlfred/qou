/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.ExistsDualityMatrix
import MathlibExt.QDifferenceModule.HypergeometricRing
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.DualParameters.ESum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `exists_eval_regular`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `exists_eval_regular`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {n : ℕ}

/-- The rational functions can be evaluated at every regular point. -/
theorem exists_eval_regular {z τ : ℂ} {p : Param n} (hτ : 0 < τ.im) (hr : RegularStrip z p τ) :
    ∃ ψ : RatRing n →+* ℂ,
      ψ (algebraMap (ParamRing n) (RatRing n) ((paramQ : (ParamRing n)ˣ) : ParamRing n)) = e τ ∧
      (∀ i, ψ (algebraMap (ParamRing n) (RatRing n) (paramA i)) = a p i) ∧
      (∀ j, ψ (algebraMap (ParamRing n) (RatRing n) (paramB j)) = e (p.2 j)) ∧ ψ ratT = e z := by
  have hs := hr.nr.separated hτ
  have hq0 : e τ ≠ 0 := e_ne_zero _
  have hB : ∀ j : Fin n, b τ p j.succ = e (p.2 j) := fun j => rfl
  obtain ⟨ρ, hρq, hρa, hρb⟩ := exists_evalParam (S := ℂ) (q := e τ) (a := a p)
    (b := fun j => e (p.2 j)) (isUnit_iff_ne_zero.2 hq0)
    (fun i => isUnit_iff_ne_zero.2 fun h => hs.ab i 0 (-1) (by
      rw [hs.bq, zpow_neg_one, mul_inv_cancel₀ hq0]; linear_combination h))
    (fun j => isUnit_iff_ne_zero.2 fun h => hs.bb j.succ 0 (Fin.succ_ne_zero j) (-1) (by
      rw [hs.bq, zpow_neg_one, mul_inv_cancel₀ hq0, hB]; linear_combination h))
    (fun i j => isUnit_iff_ne_zero.2 fun h => hs.ab i j.succ 0 (by
      rw [hB, zpow_zero]; linear_combination h))
    (fun i j => isUnit_iff_ne_zero.2 fun h => hs.ab i j.succ 1 (by
      rw [hB, zpow_one]; linear_combination h))
  have hρk : ∀ k : ℤ, ρ (qPow k) = e τ ^ k := fun k => by
    have h3 : Units.map (ρ : ParamRing n →* ℂ) (paramQ : (ParamRing n)ˣ) = Units.mk0 _ hq0 :=
      Units.ext hρq
    change ((Units.map (ρ : ParamRing n →* ℂ) ((paramQ : (ParamRing n)ˣ) ^ k) : ℂˣ) : ℂ) = _
    rw [map_zpow, h3, Units.val_zpow_eq_zpow_val, Units.val_mk0]
  obtain ⟨ψ, hψ, hψt⟩ := exists_evalRat ρ (t := e z) (isUnit_iff_ne_zero.2 (e_ne_zero _))
    (fun k => isUnit_iff_ne_zero.2 fun h => by
      rw [hρk, ← e_int_mul, ← e_add] at h
      obtain ⟨l, hl⟩ := e_eq_one (x := k * τ + z) (by linear_combination -h)
      exact hr.zl l (-k) (by push_cast; linear_combination hl))
    (fun k => isUnit_iff_ne_zero.2 fun h => by
      simp only [hρb, hρa, hρk] at h
      rw [← e_sum, ← e_int_mul, show ∏ i, a p i = e (∑ i, p.1 i) from (e_sum _ _).symm, ← e_add,
        ← e_add] at h
      obtain ⟨l, hl⟩ := e_eq_one (x := k * τ + ∑ i, p.1 i + z - ∑ j, p.2 j) (by
        rw [e_sub, div_eq_one_iff_eq (e_ne_zero _)]; linear_combination -h)
      refine hr.s (l - n) (-k - 1) ?_
      have h4 : secondForm τ p = ∑ i, p.1 i - n - τ - ∑ j, p.2 j := by
        rw [secondForm, sum_sub_distrib, Fin.sum_univ_succ (shiftB τ p)]
        simp only [shiftA, shiftB, Fin.cons_zero, Fin.cons_succ, sum_sub_distrib, sum_const,
          card_univ, Fintype.card_fin, nsmul_eq_mul]
        push_cast; ring
      rw [h4]; push_cast; linear_combination hl)
  exact ⟨ψ, by rw [hψ, hρq], fun i => by rw [hψ, hρa], fun j => by rw [hψ, hρb], hψt⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
