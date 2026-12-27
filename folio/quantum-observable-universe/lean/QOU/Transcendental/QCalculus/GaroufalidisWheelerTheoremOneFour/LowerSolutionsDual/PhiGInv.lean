/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ContinuedConnection.RowCont
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `phiG_inv`

The solutions for `|q| > 1` in terms of those at `q⁻¹` with the opposite parameters.

Archimedean step: T3 `phiG_inv`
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

/-- the series in (16) at `q` and at `q⁻¹` -/
theorem phiG_inv (p : Param n) (z σ : ℂ) (j : Fin (n + 1)) :
    phi (fun i => e (-σ) * a p j / b (-σ) p i) (fun i => e (-σ) * a p j / a p (j.succAbove i)) (e (-σ)) (e (-σ) * (∏ i : Fin n, e (p.2 i)) / ((∏ i, a p i) * e z)) =
      phi (fun i => e σ * a (-p) j / b σ (-p) i) (fun i => e σ * a (-p) j / a (-p) (j.succAbove i)) (e σ)
        (e σ * (∏ i : Fin n, e ((-p).2 i)) / ((∏ i, a (-p) i) * e (z + formShift p + σ))) := by
  have hq := e_ne_zero (-σ); have hb := b_ne (-σ) p; have ha := a_ne p
  rw [phi_inv hq (fun i => div_ne_zero (mul_ne_zero hq (ha j)) (hb i)) (fun i => div_ne_zero (mul_ne_zero hq (ha j)) (ha _))]
  have hs : (e (-σ))⁻¹ = e σ := by rw [e_neg, inv_inv]
  have k1 : ∏ i, e (-σ) * a p j / a p (j.succAbove i) = (∏ i, e (-σ) * a p j / a p i) / e (-σ) := by
    rw [Fin.prod_univ_succAbove _ j, mul_div_cancel_right₀ _ (ha j), mul_div_cancel_left₀ _ hq]
  have k2 : (∏ i, e (-σ) * a p j / b (-σ) p i) / (∏ i, e (-σ) * a p j / a p i) = e (formShift p + σ) := by
    rw [← Finset.prod_div_distrib, Finset.prod_congr rfl fun i _ => show e (-σ) * a p j / b (-σ) p i / (e (-σ) * a p j / a p i) = a p i / b (-σ) p i by
      have := hb i; have := ha j; have := ha i; field_simp, Finset.prod_div_distrib, prod_a, prod_b, ← e_sub]
    congr 1; unfold formShift; ring
  rw [k1, mul_div_cancel₀ _ hq, k2, hs]
  congr 1
  · funext i; simp only [a_neg, b_neg, ← hs, div_eq_mul_inv, mul_inv, inv_inv]
  · funext i; simp only [a_neg, ← hs, div_eq_mul_inv, mul_inv, inv_inv]
  · rw [e_prod, e_prod, prod_a, prod_a, ← e_add, ← e_add, ← e_add, ← e_add, ← e_sub, ← e_sub, ← e_add]
    congr 1
    simp only [Prod.fst_neg, Prod.snd_neg, Pi.neg_apply, Finset.sum_neg_distrib, formShift]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
