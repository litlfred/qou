/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Prefactors.NodeWeightNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `split_dual`

The prefactors of the solutions at `t = 0`.

Archimedean step: T3 `split_dual`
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

/-- the products left after the residue prefactor is split -/
theorem split_dual {ι : Type*} [Fintype ι] [DecidableEq ι] {a b : ι → ℂ} {q : ℂ} (h : GenericParam a b q) (j : ι) :
    (∏ i ∈ Finset.univ.erase j, qPochInf (b i / b j) q)⁻¹ = nodeWeight b j * qPochInf q q * (∏ i, qPochInf (q * b i / b j) q)⁻¹ ∧
      (∏ i, qPochInf (q * b i / b j) q) ≠ 0 := by
  have nz : ∀ i, qPochInf (q * b i / b j) q ≠ 0 := fun i h0 => by
    obtain ⟨k, hk⟩ := QOU.QCalculus.GaroufalidisWheelerConnection.pochInf_eq_zero h.q1 h0
    have := h.b0 j
    have := (h.d i j (k + 1) 0 (by field_simp at hk; rw [pow_succ, pow_zero, mul_one, ← hk]; ring)).2
    omega
  refine ⟨?_, Finset.prod_ne_zero_iff.2 fun i _ => nz i⟩
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ j), mul_div_cancel_right₀ _ (h.b0 j), mul_inv, mul_assoc, ← mul_assoc (qPochInf q q),
    mul_inv_cancel₀ (by have := nz j; rwa [mul_div_cancel_right₀ _ (h.b0 j)] at this), one_mul, nodeWeight_erase, ← Finset.prod_inv_distrib, ← Finset.prod_inv_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [qPochInf_eq_mul_shift _ h.q1, mul_inv]; congr 3; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
