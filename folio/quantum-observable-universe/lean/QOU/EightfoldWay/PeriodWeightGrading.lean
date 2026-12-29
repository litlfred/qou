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

* `amplitude_weight`, `realise_rescale_C`: the trace has weight `0`; the `π^(−L)` comes from the
  per-loop measure alone (`bettiLoop`, the Betti route), so it is decided by that definition,
  not forced by the trace. See the last section.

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

/-! ## What decides the weight: the trace is weight 0, the measure carries it

The open question: is the `π^(−L)` per loop forced by the trace, or a normalisation choice?
Answer: **the trace forces nothing**. Every trace value is a coefficient `C t` (it lies in the
base ring, e.g. `ℤ[q^±]`), so it has weight `0` (`isPWeight_C`) and its realisation does not
move when the period is rescaled `π ↦ λπ` (`realise_rescale_C`). An `L`-loop amplitude
`C t · m^L` has weight `L · w` where `w` is the weight of the per-loop measure `m`
(`amplitude_weight`). So `π^(−L)` holds **iff** `w = −1`, and `w` is decided by one
definition: the per-loop measure `bettiMeasure p = 1/(p·b₁)` of `PerLoopMeasureBettiRoute`
(Carl's adopted Betti route), i.e. "each loop is normalised by one period". That definition is
the input; the grading makes it the only one. Equivalently, `w` is the exponent by which the
realised measure scales under `π ↦ λπ` (`realise_rescale`). -/

/-- Rescaling the period: a weight-`n` element realises with an extra `λⁿ`. -/
theorem realise_rescale (f : R →+* S) (lam π : Sˣ) (c : R) (n : ℤ) :
    realise f (lam * π) (C c * T n) = ((lam ^ n : Sˣ) : S) * realise f π (C c * T n) := by
  rw [realise_pweight, realise_pweight, mul_zpow, Units.val_mul]; ring

/-- Trace values (coefficients) do not see the period. -/
theorem realise_rescale_C (f : R →+* S) (lam π : Sˣ) (c : R) :
    realise f (lam * π) (C c) = realise f π (C c) := by
  unfold realise; rw [eval₂_C, eval₂_C]

/-- A loop norm scales by `λ⁻¹`. -/
theorem realise_rescale_loopNorm (f : R →+* S) (lam π : Sˣ) (c : R) :
    realise f (lam * π) (loopNorm c) = ((lam⁻¹ : Sˣ) : S) * realise f π (loopNorm c) := by
  unfold loopNorm; rw [realise_rescale, zpow_neg_one]

/-- **The weight of an `L`-loop amplitude is `L` times the weight of its measure.** The trace
factor `C t` contributes nothing. -/
theorem amplitude_weight (t : R) {m : R[T;T⁻¹]} {w : ℤ} (hm : IsPWeight m w) (L : ℕ) :
    IsPWeight (C t * m ^ L) ((L : ℤ) * w) := by
  induction L with
  | zero => simpa using isPWeight_C t
  | succ L ih =>
    rw [pow_succ, ← mul_assoc]
    have h := ih.mul hm
    rwa [show (L : ℤ) * w + w = ((L + 1 : ℕ) : ℤ) * w by push_cast; ring] at h

/-- The Betti-route measure `1/(p·b₁)` as a Laurent element is a loop norm, weight `−1`. -/
noncomputable def bettiLoop (b : R) : R[T;T⁻¹] := loopNorm (Ring.inverse b)

theorem bettiLoop_weight (b : R) : IsPWeight (bettiLoop b) (-1) := loopNorm_weight _

/-- With the Betti-route measure, an `L`-loop amplitude has weight `−L`. -/
theorem betti_amplitude_weight (t b : R) (L : ℕ) :
    IsPWeight (C t * bettiLoop b ^ L) (-(L : ℤ)) := by
  simpa using amplitude_weight t (bettiLoop_weight b) L

/-! ## One named choice for both loops

The α_EM one-loop measure `μ₁ = 1/(p·b₁)` is `PerLoopMeasureBettiRoute.bettiMeasure`
(Carl's adopted Betti route). The α_EM two-loop audit (2026-12-25) reduces its premise D to the
per-loop share Φ, whose value that Betti-route choice fixes. The `w = −1` above is that same definition: `bettiLoop b₁` realises to
`bettiMeasure` (`realise_bettiLoop_eq_bettiMeasure`). So one named choice, "each loop is
normalised by one period, averaged over the `b₁` cycles", fixes the `π`-power of the α_EM loop
and of the meson torus loop alike. -/

/-- The Laurent Betti loop at `b₁ = 8` realises to the corpus Betti-route measure. -/
theorem realise_bettiLoop_eq_bettiMeasure (π : Rˣ) (h8 : IsUnit (8 : R)) :
    realise (RingHom.id R) π
        (bettiLoop (QOU.MassTheory.PerLoopMeasureBettiRoute.bringB1 : R)) =
      QOU.MassTheory.PerLoopMeasureBettiRoute.bettiMeasure (π : R) := by
  rw [QOU.MassTheory.PerLoopMeasureBettiRoute.bettiMeasure_eq,
    QOU.MassTheory.PerLoopMeasureBettiRoute.bringB1_eq]
  unfold bettiLoop
  rw [realise_loopNorm, RingHom.id_apply]
  obtain ⟨u, hu⟩ := h8
  rw [← hu, ← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev, Units.val_mul,
    mul_comm]

/-- **The period weight grading**, every item of `prop:period-weight-grading`: weights add under
products; a loop norm `c T⁻¹` has weight `-1`; amplitudes; the realisation `T ↦ π` and its rescaling;
and the two named loop norms realised at `π`. -/
theorem period_weight_grading :
    ((∀ (f g : R[T;T⁻¹]) (m n : ℤ), IsPWeight f m → IsPWeight g n → IsPWeight (f * g) (m + n)) ∧
      ∀ c : R, IsPWeight (C c) 0) ∧
    ((∀ c : R, IsPWeight (C c * T (-1)) (-1)) ∧
      ∀ (q : Rˣ) (c₈ c₂ : R), IsPWeight (C (((q : R) + ((q⁻¹ : Rˣ) : R)) * c₈) * T (-1)) (-1) ∧
        IsPWeight (C (((q : R) + ((q⁻¹ : Rˣ) : R)) * c₂) * T (-1)) (-1)) ∧
    ((∀ (L : ℕ) (c : Fin L → R), IsPWeight (∏ i, (C (c i) * T (-1))) (-(L : ℤ))) ∧
      ∀ (t : R) (m : R[T;T⁻¹]) (w : ℤ) (L : ℕ), IsPWeight m w →
        IsPWeight (C t * m ^ L) ((L : ℤ) * w)) ∧
    (∀ (f : R →+* S) (π lam : Sˣ),
      (∀ (c : R) (n : ℤ), realise f π (C c * T n) = f c * ((π ^ n : Sˣ) : S) ∧
        realise f (lam * π) (C c * T n) = ((lam ^ n : Sˣ) : S) * realise f π (C c * T n)) ∧
      ∀ c : R, realise f (lam * π) (C c) = realise f π (C c)) ∧
    ∀ π q : Rˣ,
      (IsUnit (2 : R) →
        realise (RingHom.id R) π
            (C (((q : R) + ((q⁻¹ : Rˣ) : R)) * Ring.inverse 2) * T (-1)) =
          quotientHabiroNorm (π : R) q 1) ∧
      (IsUnit (8 : R) → realise (RingHom.id R) π (C (Ring.inverse 8) * T (-1)) =
        Ring.inverse (8 * (π : R))) := by
  refine ⟨⟨fun f g m n => IsPWeight.mul, isPWeight_C⟩, ⟨loopNorm_weight, fun q c₈ c₂ =>
    ⟨bringHabiro_weight q c₈, torusHabiro_weight q c₂⟩⟩, ⟨fun L c => ?_, fun t m w L hm =>
    amplitude_weight t hm L⟩, fun f π lam => ⟨fun c n => ⟨realise_pweight f π c n,
    realise_rescale f lam π c n⟩, realise_rescale_C f lam π⟩, fun π q =>
    ⟨realise_torus_eq_quotientHabiroNorm π q, fun h8 => ?_⟩⟩
  · induction L with
    | zero => simpa using isPWeight_C (1 : R)
    | succ L ih =>
      rw [Fin.prod_univ_castSucc]
      have h := (ih fun i => c i.castSucc).mul (loopNorm_weight (c (Fin.last L)))
      rwa [show -((L : ℕ) : ℤ) + -1 = -((L + 1 : ℕ) : ℤ) by push_cast; ring] at h
  · have h := realise_bettiLoop_eq_bettiMeasure π h8
    rw [QOU.MassTheory.PerLoopMeasureBettiRoute.bettiMeasure_eq, bettiLoop,
      QOU.MassTheory.PerLoopMeasureBettiRoute.bringB1_eq] at h
    exact h

end QOU.EightfoldWay.PeriodWeightGrading
