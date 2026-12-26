/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.PoincareSphere.GaussSum
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The root of unity `e^{πi/(60N)}`

Archimedean step: T3 isRoot_root (the kernel of the complex exponential function).
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

open Complex

/-- `e^{πi/(60N)}` as a unit of `ℂ`. -/
noncomputable def root (N : ℕ) : ℂˣ := Units.mk0 (cexp (Real.pi * I / (60 * N))) (Complex.exp_ne_zero _)

/-- The powers of `e^{πi/(60N)}`, and the conditions of `IsRoot`. -/
theorem isRoot_root {N : ℕ} (hN : 0 < N) :
    IsRoot N (root N) ∧ ∀ x : ℤ, E (root N) x = cexp (Real.pi * I * x / (60 * N)) := by
  have hNc : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  have hE : ∀ x : ℤ, E (root N) x = cexp (Real.pi * I * x / (60 * N)) := fun x => by
    rw [E, root, Units.val_zpow_eq_zpow_val, Units.val_mk0, ← Complex.exp_int_mul]
    congr 1; ring
  refine ⟨⟨hN, ?_, fun k hk => ?_⟩, hE⟩
  · rw [hE, ← Complex.exp_pi_mul_I]
    congr 1
    push_cast
    field_simp
  · refine IsUnit.mk0 _ (sub_ne_zero.mpr fun h1 => hk ?_)
    rw [hE, Complex.exp_eq_one_iff] at h1
    obtain ⟨n, hn⟩ := h1
    have hpi : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
    have h2 : (k : ℂ) = N * n := by
      push_cast at hn
      field_simp at hn
      linear_combination hn / 120
    exact ⟨n, by exact_mod_cast h2⟩

end MathlibExt.PoincareSphere
