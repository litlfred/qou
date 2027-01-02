/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# An ordering of the Reeb spectrum, and what it does to the infinite explicit formula

If a Frobenius eigenvalue is `α = q ^ ρ` with real `q > 1`, then `ρ` is fixed only up to
`2πi k / log q`, `k ∈ ℤ`. The natural spectrum is therefore the lattice of all these logarithms,
and the natural order sums it symmetrically in `k` (`symmSum`).

* `cpow_shift`: `q ^ (ρ + 2πi k / log q) = q ^ ρ`.
* `qInt_shift`: so the q-integer `[ρ]_q = (q^ρ - q^{-ρ}) / (q - q⁻¹)` takes the same value on every
  logarithm: the q-weight does not decay along the lattice.
* `xpow_shift`: `X ^ (ρ + 2πi k / log q) = X ^ ρ · exp(2πi k t)` with `t = log X / log q`.
* `not_tendsto_symmSum`: for `A ≠ 0` the symmetric partial sums of `A · exp(2πi k t)` do not
  converge, for every real `t`.

So with this order the q-weighted spectral sum diverges at every `X > 1` where the finite sum
`A(X) = Σ X^{ρ_i} / [ρ_i]_q` over one logarithm of each eigenvalue is not zero. More: every point of
the lattice of `ρ` gives a term of the same size (`norm_term_shift`), so in *no* enumeration do the
terms tend to zero, and no ordering of the lattice converges (`not_tendsto_any_order`).
-/

set_option autoImplicit false

open Complex

namespace QOU.Audit.ReebSpectrumOrdering

/-- The `k`-th logarithm of `q ^ ρ`: `ρ + 2πi k / log q`. -/
noncomputable def shift (q : ℝ) (ρ : ℂ) (k : ℤ) : ℂ :=
  ρ + 2 * Real.pi * I * k / (Real.log q : ℂ)

theorem log_ofReal_ne {q : ℝ} (hq : 1 < q) : (Real.log q : ℂ) ≠ 0 := by
  exact_mod_cast (Real.log_pos hq).ne'

/-- `q ^ z = exp (log q · z)` for real `q > 0`. -/
theorem cpow_eq_exp {q : ℝ} (hq : 0 < q) (z : ℂ) : (q : ℂ) ^ z = exp ((Real.log q : ℂ) * z) := by
  rw [cpow_def_of_ne_zero (by exact_mod_cast hq.ne'), ← ofReal_log hq.le, mul_comm]

/-- **The power does not see the shift.** -/
theorem cpow_shift {q : ℝ} (hq : 1 < q) (ρ : ℂ) (k : ℤ) :
    (q : ℂ) ^ shift q ρ k = (q : ℂ) ^ ρ := by
  have h0 : (0 : ℝ) < q := by linarith
  have hl := log_ofReal_ne hq
  rw [cpow_eq_exp h0, cpow_eq_exp h0, shift, mul_add, exp_add]
  have : (Real.log q : ℂ) * (2 * Real.pi * I * k / (Real.log q : ℂ)) = k * (2 * Real.pi * I) := by
    rw [mul_div_cancel₀ _ hl]
    ring
  rw [this, exp_int_mul_two_pi_mul_I, mul_one]

theorem neg_shift (q : ℝ) (ρ : ℂ) (k : ℤ) : -shift q ρ k = shift q (-ρ) (-k) := by
  simp only [shift, Int.cast_neg]
  ring

/-- The q-integer with a complex index. -/
noncomputable def qInt (q : ℝ) (ρ : ℂ) : ℂ :=
  ((q : ℂ) ^ ρ - (q : ℂ) ^ (-ρ)) / ((q : ℂ) - (q : ℂ)⁻¹)

/-- **The q-weight is the same on every logarithm.** -/
theorem qInt_shift {q : ℝ} (hq : 1 < q) (ρ : ℂ) (k : ℤ) : qInt q (shift q ρ k) = qInt q ρ := by
  unfold qInt
  rw [cpow_shift hq, neg_shift, cpow_shift hq]

/-- The shifted power of `X`. -/
theorem xpow_shift {q X : ℝ} (hq : 1 < q) (hX : 0 < X) (ρ : ℂ) (k : ℤ) :
    (X : ℂ) ^ shift q ρ k =
      (X : ℂ) ^ ρ * exp (2 * Real.pi * I * k * ((Real.log X / Real.log q : ℝ) : ℂ)) := by
  have hl := log_ofReal_ne hq
  rw [cpow_eq_exp hX, cpow_eq_exp hX, shift, mul_add, exp_add]
  congr 2
  push_cast
  rw [mul_div_assoc', mul_div_assoc', mul_comm (Real.log X : ℂ), mul_assoc]

/-- Symmetric partial sums `f 0 + Σ_{1 ≤ k ≤ K} (f k + f (-k))`. -/
noncomputable def symmSum (f : ℤ → ℂ) (K : ℕ) : ℂ :=
  ∑ k ∈ Finset.range (K + 1), if k = 0 then f 0 else f k + f (-(k : ℤ))

theorem symmSum_succ (f : ℤ → ℂ) (K : ℕ) :
    symmSum f (K + 1) = symmSum f K + (f ((K + 1 : ℕ) : ℤ) + f (-((K + 1 : ℕ) : ℤ))) := by
  rw [symmSum, Finset.sum_range_succ, if_neg (Nat.succ_ne_zero K)]
  rfl

/-- A sequence `cos (n θ)` does not tend to zero. -/
theorem not_tendsto_cos_zero (θ : ℝ) :
    ¬ Filter.Tendsto (fun n : ℕ => Real.cos (n * θ)) Filter.atTop (nhds 0) := by
  intro h
  have h2 : Filter.Tendsto (fun n : ℕ => Real.cos ((2 * n : ℕ) * θ)) Filter.atTop (nhds 0) :=
    h.comp (Filter.tendsto_id.const_mul_atTop' (by norm_num : 0 < 2))
  have h3 : Filter.Tendsto (fun n : ℕ => 2 * Real.cos (n * θ) ^ 2 - 1) Filter.atTop
      (nhds (2 * 0 ^ 2 - 1)) := ((h.pow 2).const_mul 2).sub_const 1
  have e : (fun n : ℕ => Real.cos ((2 * n : ℕ) * θ)) = fun n : ℕ => 2 * Real.cos (n * θ) ^ 2 - 1 := by
    funext n
    rw [show ((2 * n : ℕ) : ℝ) * θ = 2 * (n * θ) by push_cast; ring, Real.cos_two_mul]
  rw [e] at h2
  have := tendsto_nhds_unique h2 h3
  norm_num at this

/-- **Divergence of the symmetric sum.** For `A ≠ 0` and real `t`, the symmetric partial sums of
`k ↦ A · exp (2πi k t)` do not converge. -/
theorem not_tendsto_symmSum (A : ℂ) (hA : A ≠ 0) (t : ℝ) (L : ℂ) :
    ¬ Filter.Tendsto (symmSum fun k => A * exp (2 * Real.pi * I * k * (t : ℂ))) Filter.atTop
      (nhds L) := by
  intro h
  set f : ℤ → ℂ := fun k => A * exp (2 * Real.pi * I * k * (t : ℂ))
  have hinc : Filter.Tendsto (fun K : ℕ => symmSum f (K + 1) - symmSum f K) Filter.atTop
      (nhds (L - L)) := (h.comp (Filter.tendsto_add_atTop_nat 1)).sub h
  rw [sub_self] at hinc
  have hform : ∀ K : ℕ, symmSum f (K + 1) - symmSum f K =
      2 * A * (Real.cos (((K + 1 : ℕ) : ℝ) * (2 * Real.pi * t)) : ℂ) := by
    intro K
    rw [symmSum_succ, add_sub_cancel_left]
    simp only [f]
    rw [ofReal_cos, Complex.cos]
    push_cast
    ring_nf
  simp only [hform] at hinc
  have hc : Filter.Tendsto (fun K : ℕ => (Real.cos (((K + 1 : ℕ) : ℝ) * (2 * Real.pi * t)) : ℂ))
      Filter.atTop (nhds 0) := by
    have := hinc.const_mul (2 * A)⁻¹
    simp only [mul_zero] at this
    refine this.congr fun K => ?_
    have h2A : (2 : ℂ) * A ≠ 0 := mul_ne_zero (by norm_num) hA
    rw [← mul_assoc, inv_mul_cancel₀ h2A, one_mul]
  have hr : Filter.Tendsto (fun K : ℕ => Real.cos (((K + 1 : ℕ) : ℝ) * (2 * Real.pi * t)))
      Filter.atTop (nhds 0) := by
    have := (Complex.continuous_re.tendsto 0).comp hc
    simpa only [Function.comp_def, Complex.ofReal_re, Complex.zero_re] using this
  apply not_tendsto_cos_zero (2 * Real.pi * t)
  exact (Filter.tendsto_add_atTop_iff_nat 1).1 hr

/-- The spectral sum at one logarithm `k` of each eigenvalue in a finite list. -/
noncomputable def layer (q X : ℝ) (spec : List ℂ) (k : ℤ) : ℂ :=
  (spec.map fun ρ => (X : ℂ) ^ shift q ρ k / qInt q (shift q ρ k)).sum

/-- The finite amplitude `A(X) = Σ X^{ρ_i} / [ρ_i]_q` over one logarithm of each eigenvalue. -/
noncomputable def amplitude (q X : ℝ) (spec : List ℂ) : ℂ :=
  (spec.map fun ρ => (X : ℂ) ^ ρ / qInt q ρ).sum

theorem layer_eq {q X : ℝ} (hq : 1 < q) (hX : 0 < X) (spec : List ℂ) (k : ℤ) :
    layer q X spec k =
      amplitude q X spec * exp (2 * Real.pi * I * k * ((Real.log X / Real.log q : ℝ) : ℂ)) := by
  unfold layer amplitude
  induction spec with
  | nil => simp
  | cons a t ih =>
    rw [List.map_cons, List.sum_cons, ih, List.map_cons, List.sum_cons, xpow_shift hq hX,
      qInt_shift hq]
    ring

/-- **With the lattice order the q-weighted spectral sum diverges.** Order the logarithms of the
eigenvalues `q ^ ρ_i` symmetrically in `k`. At every `X > 1` with `A(X) ≠ 0` the partial sums do
not converge. -/
theorem not_tendsto_layers {q X : ℝ} (hq : 1 < q) (hX : 0 < X) (spec : List ℂ)
    (hA : amplitude q X spec ≠ 0) (L : ℂ) :
    ¬ Filter.Tendsto (symmSum (layer q X spec)) Filter.atTop (nhds L) := by
  have e : layer q X spec = fun k : ℤ => amplitude q X spec *
      exp (2 * Real.pi * I * k * ((Real.log X / Real.log q : ℝ) : ℂ)) :=
    funext (layer_eq hq hX spec)
  rw [e]
  exact not_tendsto_symmSum _ hA _ L

/-! ### No ordering of the lattice converges -/

/-- Every point of the lattice of `ρ` gives a term of the same size. -/
theorem norm_term_shift {q X : ℝ} (hq : 1 < q) (hX : 0 < X) (ρ : ℂ) (k : ℤ) :
    ‖(X : ℂ) ^ shift q ρ k / qInt q (shift q ρ k)‖ = ‖(X : ℂ) ^ ρ / qInt q ρ‖ := by
  rw [xpow_shift hq hX, qInt_shift hq, mul_div_right_comm, norm_mul]
  have : ‖exp (2 * Real.pi * I * k * ((Real.log X / Real.log q : ℝ) : ℂ))‖ = 1 := by
    rw [norm_exp]
    simp
  rw [this, mul_one]

/-- The terms of a convergent series tend to zero. -/
theorem tendsto_term_of_tendsto_partial (a : ℕ → ℂ) (C L : ℂ)
    (h : Filter.Tendsto (fun N => C - ∑ n ∈ Finset.range N, a n) Filter.atTop (nhds L)) :
    Filter.Tendsto a Filter.atTop (nhds 0) := by
  have h1 := (h.comp (Filter.tendsto_add_atTop_nat 1)).sub h
  rw [sub_self] at h1
  have h2 := h1.neg
  rw [neg_zero] at h2
  refine h2.congr fun N => ?_
  simp [Function.comp_def, Finset.sum_range_succ]

/-- **No ordering converges.** Let `spec : ℕ → ℂ` enumerate a spectrum that meets the lattice of
one `ρ` with `X ^ ρ / [ρ]_q ≠ 0` infinitely often. Then for every constant `C` (the terms `X` and
`ln_q(2πΩ_q)` of the explicit formula) the partial sums `C - Σ_{n<N} X^{spec n} / [spec n]_q` do
not converge. -/
theorem not_tendsto_any_order {q X : ℝ} (hq : 1 < q) (hX : 0 < X) (spec : ℕ → ℂ) (ρ : ℂ)
    (hρ : (X : ℂ) ^ ρ / qInt q ρ ≠ 0)
    (hinf : ∀ N, ∃ n ≥ N, ∃ k : ℤ, spec n = shift q ρ k) (C L : ℂ) :
    ¬ Filter.Tendsto (fun N => C - ∑ n ∈ Finset.range N, (X : ℂ) ^ spec n / qInt q (spec n))
      Filter.atTop (nhds L) := by
  intro h
  have ht := tendsto_term_of_tendsto_partial _ C L h
  have hpos : 0 < ‖(X : ℂ) ^ ρ / qInt q ρ‖ := norm_pos_iff.2 hρ
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1
    ((tendsto_zero_iff_norm_tendsto_zero.1 ht).eventually (gt_mem_nhds hpos))
  obtain ⟨n, hn, k, hk⟩ := hinf N
  have := hN n hn
  rw [hk, norm_term_shift hq hX] at this
  exact lt_irrefl _ this

end QOU.Audit.ReebSpectrumOrdering
