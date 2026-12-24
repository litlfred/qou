import Mathlib.Algebra.Polynomial.Div
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# A quadratic slot level with bounded occupation is exterior

One slot level has one generator `ψ`. A homogeneous quadratic relation on one generator is `c ψ² = 0`
with `c` in an ideal `I` of the base ring, so the quadratic algebras on one generator are
`Level I = R[ψ] / (I ψ²)`; `I = 0` is the symmetric level and `I = R` the exterior one.

* `Level.nilpotent_iff`: `ψ` is nilpotent in `Level I` exactly when `I = R`, that is `ψ² = 0`.
  So a quadratic level that holds a bounded number of quanta holds at most one.
* `gentile_not_quadratic`: the level `R[ψ] / (ψⁿ)`, `n ≥ 3`, is not a quadratic algebra on `ψ`.
* `Level.dichotomy`: if no non-zero scalar kills `ψ²` unless `ψ² = 0`, then `I = 0` or `I = R`.
* `symmetric_not_total`: the symmetric character has no value at the fugacity `w⁻¹`.

Any commutative ring.
-/

namespace QOU.PreTranscription.T2SlotQuadraticLevel

open Polynomial

variable {R : Type*} [CommRing R]

/-- The relations `c ψ²`, `c ∈ I`. -/
noncomputable def rel (I : Ideal R) : Ideal R[X] := I.map C * Ideal.span {X ^ 2}

/-- The quadratic algebra on one generator with relations `c ψ² = 0`, `c ∈ I`. -/
abbrev Level (I : Ideal R) : Type _ := R[X] ⧸ rel I

/-- The generator. -/
noncomputable def psi (I : Ideal R) : Level I := Ideal.Quotient.mk (rel I) X

theorem coeff_mem {I : Ideal R} {f : R[X]} (hf : f ∈ rel I) (n : ℕ) : f.coeff n ∈ I :=
  Ideal.mem_map_C_iff.1 (Ideal.mul_le_right hf) n

theorem Level.smul_psi_sq {I : Ideal R} {c : R} (hc : c ∈ I) :
    algebraMap R (Level I) c * psi I ^ 2 = 0 := by
  change Ideal.Quotient.mk (rel I) (C c * X ^ 2) = 0
  exact Ideal.Quotient.eq_zero_iff_mem.2
    (Ideal.mul_mem_mul (Ideal.mem_map_of_mem _ hc) (Ideal.mem_span_singleton_self _))

theorem Level.psi_pow_eq_zero {I : Ideal R} {n : ℕ} (h : psi I ^ n = 0) : I = ⊤ := by
  have h1 : (X : R[X]) ^ n ∈ rel I := by
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_pow]; exact h
  have h2 := coeff_mem h1 n
  rw [coeff_X_pow_self] at h2
  exact I.eq_top_iff_one.2 h2

/-- `ψ² = 0` exactly on the exterior level. -/
theorem Level.psi_sq_iff (I : Ideal R) : psi I ^ 2 = 0 ↔ I = ⊤ := by
  refine ⟨Level.psi_pow_eq_zero, fun h => ?_⟩
  have := Level.smul_psi_sq (I := I) (c := 1) (h ▸ trivial)
  simpa using this

/-- **Bounded occupation forces exclusion on a quadratic level.** -/
theorem Level.nilpotent_iff (I : Ideal R) : IsNilpotent (psi I) ↔ psi I ^ 2 = 0 :=
  ⟨fun ⟨_, h⟩ => (Level.psi_sq_iff I).2 (Level.psi_pow_eq_zero h), fun h => ⟨2, h⟩⟩

/-- **No intermediate statistics.** For `n ≥ 3` the level `R[ψ] / (ψⁿ)` is not quadratic: no ideal
`I` gives the same relations. -/
theorem gentile_not_quadratic [Nontrivial R] {n : ℕ} (hn : 3 ≤ n) (I : Ideal R) :
    Ideal.span {(X : R[X]) ^ n} ≠ rel I := by
  intro h
  have h1 : (X : R[X]) ^ n ∈ rel I := h ▸ Ideal.mem_span_singleton_self _
  have h2 : psi I ^ n = 0 := by
    rw [psi, ← map_pow]; exact Ideal.Quotient.eq_zero_iff_mem.2 h1
  have h3 := (Level.psi_sq_iff I).2 (Level.psi_pow_eq_zero h2)
  rw [psi, ← map_pow, Ideal.Quotient.eq_zero_iff_mem, ← h, Ideal.mem_span_singleton,
    Polynomial.X_pow_dvd_iff] at h3
  simpa using h3 2 (by omega)

/-- **Symmetric or exterior.** If a non-zero scalar kills `ψ²` only when `ψ² = 0` (for instance if
every graded piece is free), the level is symmetric or exterior. -/
theorem Level.dichotomy {I : Ideal R}
    (h : ∀ c : R, algebraMap R (Level I) c * psi I ^ 2 = 0 → c = 0 ∨ psi I ^ 2 = 0) :
    I = ⊥ ∨ I = ⊤ := by
  by_cases h2 : psi I ^ 2 = 0
  · exact Or.inr ((Level.psi_sq_iff I).1 h2)
  · exact Or.inl (eq_bot_iff.2 fun c hc =>
      Ideal.mem_bot.2 ((h c (Level.smul_psi_sq hc)).resolve_right h2))

/-- **The symmetric character is not total.** A value `s` of `1 + xw + (xw)² + ⋯` satisfies
`s = 1 + xw s`; at the fugacity `x = w⁻¹` there is none. -/
theorem symmetric_not_total [Nontrivial R] (w : Rˣ) :
    ¬ ∃ s : R, s = 1 + ((w⁻¹ : Rˣ) : R) * w * s := by
  rintro ⟨s, hs⟩
  rw [w.inv_mul, one_mul] at hs
  exact one_ne_zero (α := R) (by linear_combination -hs)

end QOU.PreTranscription.T2SlotQuadraticLevel
