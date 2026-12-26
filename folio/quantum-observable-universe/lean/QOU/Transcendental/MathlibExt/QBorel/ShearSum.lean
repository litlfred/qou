/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.Complex.Basic

/-!
# A sheared double sum

Archimedean step: T2 hasSum_shear
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

/-- `∑_{n ∈ ℤ} ∑_{m ≥ 0} a (n - m) b m = (∑ a) (∑ b)` for absolutely convergent series. -/
theorem hasSum_shear {a : ℤ → ℂ} {b : ℕ → ℂ} (ha : Summable fun j => ‖a j‖)
    (hb : Summable fun m => ‖b m‖) :
    (∀ n : ℤ, Summable fun m : ℕ => a (n - m) * b m) ∧
      HasSum (fun n : ℤ => ∑' m : ℕ, a (n - m) * b m) ((∑' j, a j) * ∑' m, b m) := by
  let e : ℤ × ℕ ≃ ℤ × ℕ :=
    ⟨fun p => (p.1 - p.2, p.2), fun p => (p.1 + p.2, p.2), fun p => by simp, fun p => by simp⟩
  have h1 : Summable fun p : ℤ × ℕ => a p.1 * b p.2 := summable_mul_of_summable_norm ha hb
  have h2 : HasSum (fun p : ℤ × ℕ => a (p.1 - p.2) * b p.2) ((∑' j, a j) * ∑' m, b m) := by
    rw [tsum_mul_tsum_of_summable_norm ha hb]
    exact (Equiv.hasSum_iff e).mpr h1.hasSum
  have h3 : ∀ n : ℤ, Summable fun m : ℕ => a (n - m) * b m := fun n => h2.summable.prod_factor n
  exact ⟨h3, h2.prod_fiberwise fun n => (h3 n).hasSum⟩

end MathlibExt.QBorel
