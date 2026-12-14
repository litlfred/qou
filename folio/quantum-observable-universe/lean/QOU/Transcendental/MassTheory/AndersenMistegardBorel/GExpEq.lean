import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PoleSetEq

/-!
# `AndersenMistegardBorel`, step 14 of 17: `G_exp_eq`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T3 G_exp_eq
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real

/-! ## The constant in eq. (4) -/

section Constant

/-- `G(e^x)` with `z^{P/p_j} = e^{(P/p_j)x}`: the factor form of `G` evaluated on the
exponential, for integer exponents `a_j = P/p_j` and `P`. -/
noncomputable def Gexp {n : ℕ} (a : Fin n → ℕ) (P : ℕ) (x : ℂ) : ℂ :=
  (∏ j, (exp (a j * x) - exp (-(a j * x)))) * (exp (P * x) - exp (-(P * x))) ^ (2 - (n : ℤ))

/-- `G(e^x) = 4 ∏ sinh(a_j x) / sinh(Px)^{n−2}` (for `n ≥ 2`). -/
theorem G_exp_eq {n : ℕ} (hn : 2 ≤ n) (a : Fin n → ℕ) (P : ℕ) (x : ℂ) :
    Gexp a P x = 4 * (∏ j, sinh (a j * x)) * (sinh (P * x) ^ (n - 2))⁻¹ := by
  have h2 : ∀ y : ℂ, exp y - exp (-y) = 2 * sinh y := fun y => by
    rw [sinh]; ring
  unfold Gexp
  simp_rw [h2]
  rw [prod_mul_distrib, prod_const, card_univ, Fintype.card_fin, mul_zpow,
    show (2 - (n : ℤ)) = -((n - 2 : ℕ) : ℤ) by omega, zpow_neg, zpow_neg, zpow_natCast,
    zpow_natCast]
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
  simp only [Nat.add_sub_cancel, pow_add]
  have h2k : (2 : ℂ) ^ k ≠ 0 := pow_ne_zero _ two_ne_zero
  field_simp
  have hc : ∀ y : ℂ, sinh (x * y) = sinh (y * x) := fun y => by rw [mul_comm]
  simp only [hc]
  ring

end Constant
end QOU.Mass.AndersenMistegard
