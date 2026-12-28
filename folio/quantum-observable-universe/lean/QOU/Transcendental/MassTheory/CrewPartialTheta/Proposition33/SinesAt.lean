import QOU.Transcendental.MassTheory.CrewPartialTheta.Proposition33.FtildeChi

/-!
# Partial theta series of torus knots: Proposition 3.3: `sines_at`

A step of `Proposition33`.

Archimedean step: T2 sines_at
-/

set_option autoImplicit false

open Complex MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t n m : ℕ}

/-- One term of the expansion of `χ̃`. -/
theorem sines_at (hs : 0 < s) (ht : 0 < t) {n' m' : ℕ} {u v : ℤˣ} {k : ℤ}
    (hk : k ≡ signedSum s t ((n', m'), u, v) [ZMOD (2 * s * t : ℕ)]) :
    sin (m * k / t * π) * sin (n * k / s * π) = (-1) ^ (n * m' + m * n') * (v : ℤ) *
      (sin (n * n' * t / s * π) * sin (m * m' * s / t * π)) := by
  have hsc : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have htc : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  obtain ⟨j, hj⟩ := Int.modEq_iff_dvd.1 hk
  have hk' : (k : ℂ) = (u : ℤ) * (n' * t + (v : ℤ) * (m' * s)) - 2 * s * t * j := by
    have := congrArg (fun x : ℤ => (x : ℂ)) hj
    simp only [signedSum] at this; push_cast at this; linear_combination -this
  have hsg : ∀ (w : ℤˣ) (x : ℂ), sin ((w : ℤ) * x) = (w : ℤ) * sin x := fun w x => by
    rcases Int.units_eq_one_or w with rfl | rfl <;> simp
  have hpow : ∀ (w : ℤˣ) (a : ℕ) (i : ℤ), ((-1 : ℂ)) ^ ((w : ℤ) * a - 2 * i) = (-1) ^ a :=
    fun w a i => by
      rw [zpow_sub₀ (by norm_num), zpow_mul (-1 : ℂ) 2 i, show (-1 : ℂ) ^ (2 : ℤ) = 1 by norm_num,
        one_zpow, div_one]
      rcases Int.units_eq_one_or w with rfl | rfl
      · simp
      · rw [Units.val_neg, Units.val_one, neg_one_mul, zpow_neg, zpow_natCast, ← inv_pow, inv_neg,
          inv_one]
  have e1 : (m * k / t * π : ℂ) = ((u * v : ℤˣ) : ℤ) * (m * m' * s / t * π) +
      (((u : ℤ) * (m * n' : ℕ) - 2 * (m * s * j) : ℤ) : ℂ) * π := by
    rw [hk']; push_cast; field_simp; ring
  have e2 : (n * k / s * π : ℂ) = (u : ℤ) * (n * n' * t / s * π) +
      ((((u * v : ℤˣ) : ℤ) * (n * m' : ℕ) - 2 * (n * t * j) : ℤ) : ℂ) * π := by
    rw [hk']; push_cast; field_simp; ring
  have huu : ((u : ℤ) : ℂ) * (u : ℤ) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one, Int.cast_one]
  rw [e1, e2, sin_add_int_mul, sin_add_int_mul, hpow, hpow, hsg, hsg, pow_add, Units.val_mul,
    Int.cast_mul]
  linear_combination ((-1) ^ (m * n') * (-1) ^ (n * m') * (v : ℤ) *
    (sin (n * n' * t / s * π) * sin (m * m' * s / t * π)) : ℂ) * huu

end QOU.MassTheory.CrewPartialTheta
