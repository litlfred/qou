/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSolutionsDual.LowerWronskRow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `dualNodeParam_neg`

The solutions for `|q| > 1` in terms of those at `q⁻¹` with the opposite parameters.

Archimedean step: T3 `dualNodeParam_neg`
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

/-- the series of the solutions at `t = 0` at `q` and at `q⁻¹` -/
theorem dualNodeParam_neg (p : Param n) (z σ : ℂ) (j : Fin (n + 1)) :
    dualNodeParam (a (inverseParam (-σ) p)) (b (- -σ) (inverseParam (-σ) p)) (e (- -σ)) j (e z) = nodeParam (a (-p)) (b σ (-p)) (e σ) j (e (z + formShift p + σ)) := by
  have hb := b_ne (-σ) p; have ha := a_ne p; have hq := e_ne_zero σ
  have hs : e (-σ) = (e σ)⁻¹ := e_neg σ
  have p1 : ∀ i, a (inverseParam (-σ) p) i = e σ * a p i := fun i => by show e (p.1 i - -σ) = _; rw [sub_neg_eq_add, e_add, mul_comm]; rfl
  have p2 : ∀ i, b (- -σ) (inverseParam (-σ) p) i = e σ ^ 2 * b (-σ) p i := fun i => by rw [b_inverseParam, hs, inv_pow, inv_inv]
  unfold dualNodeParam nodeParam
  simp only [p1, p2]
  rw [neg_neg]
  refine Prod.ext ?_ (Prod.ext (funext fun i => ?_) (Prod.ext (funext fun i => ?_) rfl))
  · show e z * _ = _
    rw [Finset.prod_congr rfl fun i _ => show e σ * (e σ * a p i) / (e σ ^ 2 * b (-σ) p i) = a p i / b (-σ) p i by have := hb i; field_simp, Finset.prod_div_distrib, prod_a, prod_b,
      ← e_sub, ← e_add]
    congr 1; unfold formShift; ring
  · show _ / _ = _ * _ / _
    rw [a_neg, b_neg]; have := hb j; have := ha i; field_simp
  · show _ * _ / _ = _ * _ / _
    rw [b_neg, b_neg]; have := hb j; have := hb i; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
