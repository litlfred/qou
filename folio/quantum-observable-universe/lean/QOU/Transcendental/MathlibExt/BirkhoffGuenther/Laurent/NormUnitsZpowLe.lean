import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Laurent.ConvergentMul

/-!
# The ring of convergent Laurent series and its `q`-shift: `norm_units_zpow_le`

A step of `Laurent`.

Archimedean step: T2 norm_units_zpow_le
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {R : Type*} [NormedCommRing R]

/-- The ring of convergent Laurent series. -/
def convLaurent (R : Type*) [NormedCommRing R] : Subring (HahnSeries ℤ R) where
  carrier := {f | Convergent f.coeff}
  mul_mem' := convergent_mul
  one_mem' := by
    refine convergent_coeff (C := ‖(1 : R)‖) one_pos fun n => ?_
    rw [one_zpow, mul_one, coeff_one]; split_ifs <;> simp
  add_mem' h h' := h.add h'
  zero_mem' := convergent_coeff (C := 0) one_pos fun n => by simp
  neg_mem' := by
    rintro f ⟨-, C, r, hr, h⟩
    exact convergent_coeff hr fun n => by rw [coeff_neg, norm_neg]; exact h n

theorem norm_units_zpow_le (q : Rˣ) (n : ℤ) (x : R) : ‖((q ^ n : Rˣ) : R) * x‖ ≤
    (1 + ‖(q : R)‖ + ‖(↑q⁻¹ : R)‖) ^ n.natAbs * ‖x‖ := by
  have key : ∀ (u : Rˣ) (k : ℕ), ‖((u ^ k : Rˣ) : R) * x‖ ≤ ‖(u : R)‖ ^ k * ‖x‖ := fun u k => by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ', Units.val_mul, mul_assoc, pow_succ', mul_assoc]
      exact (norm_mul_le _ _).trans (by gcongr)
  rcases Int.natAbs_eq n with h | h
  · rw [h, zpow_natCast, Int.natAbs_natCast]
    refine (key q _).trans ?_
    gcongr; linarith [norm_nonneg (↑q⁻¹ : R)]
  · rw [h, zpow_neg, zpow_natCast, ← inv_pow, Int.natAbs_neg, Int.natAbs_natCast]
    refine (key q⁻¹ _).trans ?_
    gcongr; linarith [norm_nonneg (q : R)]

end MathlibExt.BirkhoffGuenther
