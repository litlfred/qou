import Mathlib.Tactic

/-!
# QOU.MassTheory.CentreAveraging

The averaging operation of the mass tower, on one channel block (owner idea, 2026-12-04 ~18:06Z:
"the observable is potentially many states, and we see the average across the Hecke class").
At colour `k` a word acts on `V_k^{⊗n} = ⊕_J V_J ⊗ M_J`; averaging over conjugation projects each
block `M_J` onto its scalars, `E(A) = (tr A / d) · 1`. This file proves, for one block over a field
of characteristic zero:

* `avg_conj`: `E(P A P⁻¹) = E(A)` for every invertible `P` (no presentation dependence);
* `avg_idem`, `trace_avg`: `E` is idempotent and trace-preserving;
* `avg_mul_scalar`: `E(c • A) = c • E(A)` and `avg_central`: `E(z • 1 * A) = z • E(A)`, so divided-power
  series in a central element (the twist) pass through the average;
* `channel_cauchy_schwarz`: `(Σ w t)² ≤ (Σ w d)(Σ w t²/d)` for positive weights and dimensions,
  which gives the centre-projected fidelity `x^Z ≤ 1`.

Probe: `computations/probes/meson_electron/n23_centre_projection_probe.py`.
Ledger: `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md` (N23 route 3). Ground ring: a field `K`.

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25.
-- Ref: [ghj1989] F. Goodman, P. de la Harpe, V. F. R. Jones, Coxeter graphs and towers of
--   algebras, MSRI Publ. 14, Springer (1989), Ch. 2.
-/

namespace QOU.MassTheory.CentreAveraging

open Matrix

variable {K : Type*} [Field K] {n : Type*} [Fintype n] [DecidableEq n]

/-- The block average: `E(A) = (tr A / d) · 1`, `d = dim M_J`. -/
noncomputable def avg (A : Matrix n n K) : Matrix n n K :=
  (A.trace / (Fintype.card n : K)) • (1 : Matrix n n K)

/-- **No presentation dependence**: conjugate words have the same average. -/
theorem avg_conj (A P : Matrix n n K) (hP : IsUnit P.det) :
    avg (P * A * P⁻¹) = avg A := by
  unfold avg
  congr 2
  rw [Matrix.trace_mul_cycle, Matrix.nonsing_inv_mul _ hP, Matrix.one_mul]

/-- `E` preserves the trace (needs a nonempty block). -/
theorem trace_avg [CharZero K] [Nonempty n] (A : Matrix n n K) : (avg A).trace = A.trace := by
  have h : (Fintype.card n : K) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  simp [avg, Matrix.trace_smul, Matrix.trace_one, h]

/-- `E` is idempotent. -/
theorem avg_idem [CharZero K] [Nonempty n] (A : Matrix n n K) : avg (avg A) = avg A := by
  unfold avg
  rw [show ((A.trace / (Fintype.card n : K)) • (1 : Matrix n n K)).trace = A.trace from
    trace_avg A]

/-- `E` is linear over scalars. -/
theorem avg_mul_scalar (c : K) (A : Matrix n n K) : avg (c • A) = c • avg A := by
  simp [avg, Matrix.trace_smul, smul_smul, mul_div_assoc]

/-- A central element `z • 1` (the twist on a block) passes through the average, so any
(divided-power) series in it does too. -/
theorem avg_central (z : K) (A : Matrix n n K) : avg ((z • (1 : Matrix n n K)) * A) = z • avg A := by
  rw [Matrix.smul_mul, Matrix.one_mul, avg_mul_scalar]

/-- **Channel Cauchy–Schwarz**: with positive channel weights `w` and dimensions `d`,
`(Σ w t)² ≤ (Σ w d)(Σ w t²/d)`. With `Σ w d = [k+1]ⁿ` this is `x^Z ≤ 1`. -/
theorem channel_cauchy_schwarz {ι : Type*} (s : Finset ι) (w d t : ι → ℝ)
    (hw : ∀ i ∈ s, 0 < w i) (hd : ∀ i ∈ s, 0 < d i) :
    (∑ i ∈ s, w i * t i) ^ 2 ≤ (∑ i ∈ s, w i * d i) * (∑ i ∈ s, w i * t i ^ 2 / d i) := by
  have key : ∀ i ∈ s, w i * t i = Real.sqrt (w i * d i) * (Real.sqrt (w i / d i) * t i) := by
    intro i hi
    have h1 := hw i hi; have h2 := hd i hi
    rw [← mul_assoc, ← Real.sqrt_mul (by positivity), show w i * d i * (w i / d i) = w i ^ 2 by
      field_simp, Real.sqrt_sq h1.le]
  rw [Finset.sum_congr rfl key]
  refine (Finset.sum_mul_sq_le_sq_mul_sq s _ _).trans (le_of_eq ?_)
  congr 1
  · exact Finset.sum_congr rfl fun i hi => by
      rw [Real.sq_sqrt (by have := hw i hi; have := hd i hi; positivity)]
  · exact Finset.sum_congr rfl fun i hi => by
      rw [mul_pow, Real.sq_sqrt (by have := hw i hi; have := hd i hi; positivity)]; ring

end QOU.MassTheory.CentreAveraging
