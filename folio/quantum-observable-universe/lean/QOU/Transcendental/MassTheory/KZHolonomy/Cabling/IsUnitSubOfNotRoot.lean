import QOU.Transcendental.MassTheory.KohnoAssemblyGL

/-!
# `a − nκ` is a unit if `e^{2πiκ}` is not a root of unity

A rational `κ` gives a root of unity, so `κ` is irrational and `a = nκ` has no solution with `a > 0`.

Archimedean step: T3 `isUnit_sub_of_notRoot`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.Mass.KohnoAssembly

/-- If `e^{2πiκ}` is not a root of unity, `a - nκ` is invertible for `a > 0`: the collision residue is non-resonant. -/
theorem isUnit_sub_of_notRoot {κ : ℂ} (hκ : QOU.SchurWeyl.GenericParameter.NotRootOfUnity (qC κ)) (a : ℕ) (n : ℤ)
    (ha : 0 < a) : IsUnit ((a : ℂ) - n * κ) := by
  -- a rational coupling gives a root of unity
  have hirr : ∀ r : ℚ, (r : ℂ) ≠ κ := by
    rintro r rfl
    refine hκ r.den r.den_pos ?_
    have hd : (r.den : ℂ) ≠ 0 := Nat.cast_ne_zero.2 r.den_ne_zero
    have hr : (r : ℂ) * r.den = r.num := by
      rw [Rat.cast_def, div_mul_cancel₀ _ hd]
    rw [qC, ← Complex.exp_nat_mul, show (r.den : ℂ) * (2 * (r : ℂ) * (Real.pi * Complex.I)) =
      (r.num : ℂ) * (2 * Real.pi * Complex.I) by rw [← hr]; ring]
    exact Complex.exp_int_mul_two_pi_mul_I _
  refine isUnit_iff_ne_zero.2 fun h0 => ?_
  have ha' : (a : ℂ) ≠ 0 := Nat.cast_ne_zero.2 ha.ne'
  have hn : (n : ℂ) ≠ 0 := fun e => ha' (by simpa [e] using h0)
  refine hirr ((a : ℚ) / n) ?_
  push_cast
  rw [div_eq_iff hn]
  linear_combination h0

end KZHolonomy.Cabling
