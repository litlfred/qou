import MathlibContrib.Data.Int.HyperchargeZ16Count

/-!
# `QOU.StandardModel.HyperchargeZ16Count` (import shim)

This module moved to `MathlibContrib.Data.Int.HyperchargeZ16Count` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.StandardModel.HyperchargeZ16Count` lines keep working.
-/

namespace QOU.StandardModel.HyperchargeZ16
open Mult
/-- **Every item of the page.** `X = 5 (B - L) - 4 Y` is integral and `≡ 1 (mod 4)` on every state,
so `i^X` has `(i^X)² = -1` (fermion parity) and `ℤ/4` charge `1`; `ν = 0` in `ℤ/16` with the neutral
singlet (`16` states) and `15` without it; `N` generations without it cancel iff `16 ∣ N`, never for
`N = 3`; and `Y ↦ -Y` with `X' = 5 (B - L) + 4 Y` gives the same `X`, so the same charges and `ν`. -/
theorem weyl_count_every_item :
    (∀ m, X m = Xint m ∧ Xint m % 4 = 1 ∧ (2 * Xint m) % 4 = 2) ∧
    (∀ {R : Type*} [CommRing R] (i : Rˣ), ((i : R) ^ 2 = -1) →
      ∀ m, ((i ^ Xint m : Rˣ) : R) = i ∧ ((i ^ Xint m : Rˣ) : R) ^ 2 = -1) ∧
    (∑ m, mult m = 16 ∧ nu Finset.univ = 0) ∧
    (∑ m ∈ Finset.univ.erase nuc, mult m = 15 ∧ nu (Finset.univ.erase nuc) = 15) ∧
    (∀ N : ℕ, (N : ZMod 16) * nu (Finset.univ.erase nuc) = 0 ↔ 16 ∣ N) ∧
    (3 : ZMod 16) * nu (Finset.univ.erase nuc) ≠ 0 ∧
    ∀ m, 5 * bl m + 4 * (-hyp m) = X m := by
  refine ⟨fun m => ⟨x_eq_xint m, xint_mod_four m, by cases m <;> decide⟩, fun {R} _ i hi m => ?_,
    ⟨by decide, nu_with_singlet⟩, ⟨by decide, nu_without_singlet⟩, generations_without_singlet,
    three_generations_without_singlet, fun m => by unfold X; ring⟩
  have h4 : i ^ (4 : ℤ) = 1 := by
    ext
    rw [show (4 : ℤ) = ((4 : ℕ) : ℤ) from rfl, zpow_natCast, Units.val_pow_eq_pow_val, Units.val_one]
    linear_combination ((i : R) ^ 2 - 1) * hi
  have h : i ^ Xint m = i := by
    have e : Xint m = 4 * (Xint m / 4) + 1 := by have := xint_mod_four m; omega
    rw [e, zpow_add, zpow_mul, h4, one_zpow, one_mul, zpow_one]
  rw [h]; exact ⟨rfl, hi⟩

end QOU.StandardModel.HyperchargeZ16

