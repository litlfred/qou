/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.TendstoEdgeAt

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `symbolAt_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

theorem symbolAt_eq {n : Fin 4 → Fin 4 → ℕ} (h : ∀ a b, n a b = n b a) (z : ∀ a, n a a = 0) (r : ℝ) (k : ℕ) (hR : 0 < level r k) :
    symbolAt r n k * level r k ^ (3 / 2 : ℝ) = 2 * Real.pi * Lab.labValue (Real.pi / level r k) (labelsAt n k) := by
  have e : (fun a b => k * n a b) = six (k * n 0 1) (k * n 2 3) (k * n 0 2) (k * n 1 2) (k * n 0 3) (k * n 1 3) := by
    funext a b
    fin_cases a <;> fin_cases b <;> simp [six, z] <;> rw [h] <;> simp
  have p := Real.pi_pos
  have q : level r k ^ (3 / 2 : ℝ) = 2 * Real.pi * scale (Real.pi / level r k) := by
    have rR := Real.sqrt_pos.2 hR
    have rp := Real.sqrt_pos.2 p
    rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hR, Real.rpow_one, ← Real.sqrt_eq_rpow, scale, Real.sqrt_div p.le]
    field_simp
  rw [Lab.labValue, S6, symbolAt, e, q]
  simp only [labelsAt]; ring

end

end QOU.TaylorWoodward
