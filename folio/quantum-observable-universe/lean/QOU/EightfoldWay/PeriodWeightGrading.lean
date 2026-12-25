/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Laurent
import QOU.EightfoldWay.MesonSwapAndScaleUniformity

/-!
# `π` before the archimedean step: the period symbol as a Laurent variable with a weight

Carl (2026-12-18): "how to do π pre-archimedean?". On main the period symbol is an opaque unit
`p` in a commutative ring (`habiroNormP`, `PerLoopMeasureBettiRoute`, `MesonQuotientGenusReading`).
This file makes `p` a **free** variable: the coefficient ring is `R[T;T⁻¹]` (Mathlib
`LaurentPolynomial`) with `T` standing for `p`, so `p` satisfies no relation beyond being a unit.
The `T`-degree is the **period weight**, and the archimedean step is the single evaluation
`T ↦ π` (`LaurentPolynomial.eval₂`), applied last.

* `IsPWeight f n`: `f = C c · Tⁿ` for some `c : R` (homogeneous of period weight `n`).
* `IsPWeight.mul`: weights add under products.
* `loopNorm c = C c · T⁻¹` has weight `−1` (`loopNorm_weight`). The α_EM Habiro norm on Bring
  (`c = [2]_q/8`) and the meson torus norm (`c = [2]_q/2`) are both loop norms
  (`bringHabiro_weight`, `torusHabiro_weight`).
* `loop_power_weight`: an `L`-fold product of loop norms has weight `−L`. So "how many `π`s" is
  the loop count, a theorem rather than a convention.
* `realise`: evaluation at a unit `π` of the target ring `S` with `f : R →+* S`.
  `realise_pweight`: `realise (C c · Tⁿ) = f c · πⁿ`. `realise_loopNorm`: a loop norm realises
  to `f c · π⁻¹`, which is `MesonQuotientGenusReading.quotientHabiroNorm` with `p = π`
  (`realise_torus_eq_quotientHabiroNorm`).

No `ℝ` and no `π` appear: `S` and the unit are arbitrary, and the `ℝ` realisation
(`π = Real.pi`) belongs in `QOU/Transcendental/`.

-- Ref: [kontsevich-zagier2001] M. Kontsevich and D. Zagier, *Periods* (formal periods).
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.PeriodWeightGrading

open LaurentPolynomial
open QOU.EightfoldWay.MesonQuotientGenusReading

variable {R : Type*} [CommRing R]

/-- `f` is homogeneous of period weight `n`: `f = C c · Tⁿ`. -/
def IsPWeight (f : R[T;T⁻¹]) (n : ℤ) : Prop := ∃ c : R, f = C c * T n

/-- Weights add under products. -/
theorem IsPWeight.mul {f g : R[T;T⁻¹]} {m n : ℤ} (hf : IsPWeight f m) (hg : IsPWeight g n) :
    IsPWeight (f * g) (m + n) := by
  obtain ⟨a, rfl⟩ := hf
  obtain ⟨b, rfl⟩ := hg
  refine ⟨a * b, ?_⟩
  rw [map_mul, T_add]; ring

/-- Constants have weight `0`. -/
theorem isPWeight_C (c : R) : IsPWeight (C c) 0 := ⟨c, by rw [T_zero, mul_one]⟩

/-- A loop norm `c / p`. -/
noncomputable def loopNorm (c : R) : R[T;T⁻¹] := C c * T (-1)

theorem loopNorm_weight (c : R) : IsPWeight (loopNorm c) (-1) := ⟨c, rfl⟩

/-- The α_EM Habiro norm on Bring, `[2]_q/(8p)`, has weight `−1`. -/
theorem bringHabiro_weight (q : Rˣ) (i8 : R) : IsPWeight (loopNorm (twoQ q * i8)) (-1) :=
  loopNorm_weight _

/-- The meson torus norm, `[2]_q/(2p)`, has weight `−1`. -/
theorem torusHabiro_weight (q : Rˣ) (i2 : R) : IsPWeight (loopNorm (twoQ q * i2)) (-1) :=
  loopNorm_weight _

/-- **Loop count = minus the period weight.** A product of `L` loop norms has weight `−L`. -/
theorem loop_power_weight (c : R) (L : ℕ) : IsPWeight (loopNorm c ^ L) (-(L : ℤ)) := by
  induction L with
  | zero => simpa using isPWeight_C (1 : R)
  | succ L ih =>
    rw [pow_succ]
    have h := ih.mul (loopNorm_weight c)
    rwa [show (-(L : ℤ) + -1) = -((L + 1 : ℕ) : ℤ) by push_cast; ring] at h

/-! ## The archimedean step, last -/

variable {S : Type*} [CommRing S]

/-- The realisation `T ↦ π` for a unit `π` of `S` and coefficients through `f`. -/
noncomputable def realise (f : R →+* S) (π : Sˣ) : R[T;T⁻¹] →+* S := eval₂ f π

theorem realise_pweight (f : R →+* S) (π : Sˣ) (c : R) (n : ℤ) :
    realise f π (C c * T n) = f c * ((π ^ n : Sˣ) : S) := by
  unfold realise; rw [map_mul, eval₂_C, eval₂_T]

theorem realise_loopNorm (f : R →+* S) (π : Sˣ) (c : R) :
    realise f π (loopNorm c) = f c * ((π⁻¹ : Sˣ) : S) := by
  unfold loopNorm; rw [realise_pweight, zpow_neg_one]

/-- With `R = S` and `f = id`, the realised torus loop norm `[2]_q · 2⁻¹ / π` is the
`quotientHabiroNorm` of `MesonQuotientGenusReading` at `p = π`, `g = 1`. -/
theorem realise_torus_eq_quotientHabiroNorm (π : Rˣ) (q : Rˣ) (h2 : IsUnit (2 : R)) :
    realise (RingHom.id R) π (loopNorm (twoQ q * Ring.inverse 2)) =
      quotientHabiroNorm (π : R) q 1 := by
  rw [realise_loopNorm, quotientHabiroNorm_one_factor _ q π.isUnit h2, RingHom.id_apply,
    ← Ring.inverse_unit]

end QOU.EightfoldWay.PeriodWeightGrading
