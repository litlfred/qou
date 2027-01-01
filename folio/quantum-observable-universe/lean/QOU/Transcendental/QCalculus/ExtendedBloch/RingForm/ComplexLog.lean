import QOU.Core.ExtendedBlochRing
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.AltSumLogs

/-!
# The complex logarithms as data for the extended Bloch group over a ring

`QOU.Core.ExtendedBlochRing` takes the logarithms of a commutative ring as data. Here the ring is `ℂ`, the
group of logarithms is `ℂ`, and the homomorphism is `exp`. A logarithm is read up to the units `s` with
`s² = 1`, as in Neumann's cover.

Archimedean step: T2 isLog_complexLog_iff

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing

/-- **The complex logarithms**: `exp : ℂ → ℂ^×`, read up to sign. -/
noncomputable def complexLog : LogData ℂ ℂ where
  ex :=
    { toFun := fun a => Additive.ofMul (Units.mk0 (exp a) (exp_ne_zero a))
      map_zero' := by
        rw [← ofMul_one]
        exact congrArg _ (Units.ext exp_zero)
      map_add' := fun a b => by
        rw [← ofMul_mul]
        exact congrArg _ (Units.ext (exp_add a b)) }
  sgn := (powMonoidHom 2 : ℂˣ →* ℂˣ).ker

/-- `a` is a logarithm of `z` up to sign when `exp (2a) = z²`. -/
theorem isLog_complexLog_iff {a z : ℂ} : complexLog.IsLog a z ↔ z ≠ 0 ∧ exp (2 * a) = z ^ 2 := by
  have h2 : exp (2 * a) = exp a ^ 2 := by rw [two_mul, exp_add, sq]
  constructor
  · rintro ⟨s, hs, rfl⟩
    refine ⟨Units.ne_zero _, ?_⟩
    have hs' : (s : ℂ) ^ 2 = 1 := by
      have h : s ^ 2 = 1 := MonoidHom.mem_ker.1 hs
      rw [← Units.val_pow_eq_pow_val, h, Units.val_one]
    rw [h2, Units.val_mul, mul_pow, hs', one_mul]
    rfl
  · rintro ⟨h0, h⟩
    have hz : z / exp a ≠ 0 := div_ne_zero h0 (exp_ne_zero a)
    refine ⟨Units.mk0 _ hz, MonoidHom.mem_ker.2 (Units.ext ?_), ?_⟩
    · change (z / exp a) ^ 2 = 1
      rw [div_pow, ← h2, h, div_self (pow_ne_zero 2 h0)]
    · change z / exp a * exp a = z
      exact div_mul_cancel₀ z (exp_ne_zero a)

end ExtendedBloch
