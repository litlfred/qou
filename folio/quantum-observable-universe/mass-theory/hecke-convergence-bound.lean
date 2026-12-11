/-
  Hecke convergence bound: MAE(H_k) ≤ C · r^{-(k-3)}, stated symbolically.

  The error model is geometric in the Hecke level: the error at level
  `k ≥ 3` is `C · s^(k-3)`, where `C` is the error at `H₃` and `s = r⁻¹`
  is the per-level contraction factor.  Both are free symbols here; no
  fitted value of `C` or `r` enters any statement or proof (owner ruling
  2026-12-11, "Symbolic + remark (Recommended)").  The fitted values and
  their comparison with the numerical errors at H₃–H₅ are in
  `rem:hecke-convergence-bound-measured-comparison`.

  The previous file proved `predictedMAE 11 < 2e-8` from the fitted
  literals `C = 0.001`, `r = 4.0`; it is kept byte-identical in the
  Recycle Bin at
  `fsh-guts/retired-lean/measured-to-symbolic-2026-12-11/mass-theory/hecke-convergence-bound.lean`
  (fsh-guts commit 7726067ad).

  Scope (updated 2026-12-11): the file now also formalises the trace-
  truncation bound `|tr_M(W) − Σ_{λ∈A} W_λ tr_{ρ_λ}(W)| ≤ C · q^{−Δ}` of the
  remark's prose, in the section `TraceTruncation` below, in the
  fraction-free form `q^Δ · |error| ≤ C(ℓ)`.  Two inputs are hypotheses,
  not derived: the decay of the Markov weights outside the active set
  (`|W_λ| · q^Δ ≤ a_λ`), and the generator norm bound `‖ρ_λ(T_i)‖ ≤ β`
  in each Hoefsmit representation, from which the character bound
  `|χ_λ(T_w)| ≤ dim λ · β^ℓ` is proved.

  Ref: [leitner2026] §5.10, rem:hecke-convergence-bound
-/

import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Ring.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

namespace QOU.BraidKnot

section Ring

variable {R : Type*} [CommRing R]

/-- The geometric error model at Hecke level `k`: `C · s^(k-3)`, with `C`
    the error at `H₃` and `s` the per-level contraction factor (`s = r⁻¹`
    when the rate `r` is a unit). -/
def predictedMAE (C s : R) (k : ℕ) : R :=
  C * s ^ (k - 3)

/-- The model starts at `C` on `H₃`. -/
theorem predictedMAE_three (C s : R) : predictedMAE C s 3 = C := by
  simp [predictedMAE]

/-- One Hecke level multiplies the model error by the contraction `s`. -/
theorem predictedMAE_succ (C s : R) {k : ℕ} (hk : 3 ≤ k) :
    predictedMAE C s (k + 1) = s * predictedMAE C s k := by
  unfold predictedMAE
  rw [show k + 1 - 3 = (k - 3) + 1 by omega, pow_succ]
  ring

/-- Ring form of `MAE(H_k) = C · r^{-(k-3)}`, with no fraction: if `r · s = 1`
    then `r^(k-3) · MAE(H_k) = C`. -/
theorem predictedMAE_mul_rate_pow (C r s : R) (hrs : r * s = 1) (k : ℕ) :
    r ^ (k - 3) * predictedMAE C s k = C := by
  unfold predictedMAE
  rw [mul_left_comm, ← mul_pow, hrs, one_pow, mul_one]

end Ring

/-- **Hecke convergence bound (symbolic).**  For any base error `C ≥ 0` and
    any rate `r > 1`, the model error `C · r^{-(k-3)}` falls below every
    positive floor `ε` from some Hecke level on.  Archimedean: it uses the
    order and the archimedean property of `ℝ`.

    Which level reaches a given measurement floor depends on the fitted
    `C` and `r`; that comparison is in
    `rem:hecke-convergence-bound-measured-comparison`, not here. -/
theorem hecke_convergence_bound (C r : ℝ) (hC : 0 ≤ C) (hr : 1 < r)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ K : ℕ, ∀ k, K ≤ k → predictedMAE C r⁻¹ k < ε := by
  have hs0 : 0 ≤ r⁻¹ := inv_nonneg.mpr (by linarith)
  have hs1 : r⁻¹ < 1 := inv_lt_one_of_one_lt₀ hr
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < ε / (C + 1) by positivity) hs1
  refine ⟨n + 3, fun k hk => ?_⟩
  unfold predictedMAE
  have hpow : r⁻¹ ^ (k - 3) ≤ r⁻¹ ^ n :=
    pow_le_pow_of_le_one hs0 hs1.le (by omega)
  have hC1 : 0 < C + 1 := by linarith
  calc C * r⁻¹ ^ (k - 3) ≤ (C + 1) * r⁻¹ ^ n := by
        apply mul_le_mul (by linarith) hpow (pow_nonneg hs0 _) hC1.le
    _ < (C + 1) * (ε / (C + 1)) := mul_lt_mul_of_pos_left hn hC1
    _ = ε := by field_simp


/-! ## The trace-truncation bound (added 2026-12-11)

The Markov trace of a Hecke element decomposes over the Wedderburn blocks,
`tr_M(W) = Σ_λ W_λ χ_λ(W)` (Ocneanu–Wenzl), with Markov weights `W_λ` and
irreducible characters `χ_λ(W) = tr_{ρ_λ}(W)`.  Truncating to an active set
`A` leaves exactly the tail `Σ_{λ ∉ A} W_λ χ_λ(W)`.  The tail is bounded by
two inputs:

* **weight decay** outside the active set, `|W_λ| ≤ a_λ · q^{−Δ}`, written
  without a fraction as `|W_λ| · q^Δ ≤ a_λ` (a hypothesis: the decay of the
  quantum dimensions outside the active set is not derived here);
* **a character bound by length**: if every generator acts in `ρ_λ` with
  norm at most `β`, a word of Coxeter length `ℓ` acts with norm at most
  `β^ℓ`, and a trace bounded by `dim λ` times the norm gives
  `|χ_λ(T_w)| ≤ dim λ · β^ℓ` (proved: `norm_list_prod_le_pow`,
  `character_le_of_generator_norm`).

Together, `q^Δ · |tr_M(W) − Σ_{λ∈A} W_λ χ_λ(W)| ≤ C(ℓ)` with
`C(ℓ) = β^ℓ · Σ_{λ ∉ A} a_λ · dim λ`, which depends on the word only through
its Coxeter length `ℓ`. -/

section TraceTruncation

variable {ι R : Type*} [CommRing R]

/-- The Wedderburn (Ocneanu–Wenzl) form of the Markov trace over a finite set
    of partitions: `Σ_{λ ∈ s} W_λ χ_λ`. -/
def blockTrace (s : Finset ι) (W χ : ι → R) : R :=
  ∑ l ∈ s, W l * χ l

/-- **Truncation error is the tail.**  Over any commutative ring, for an
    active set `A ⊆ s`, `tr_M − Σ_{λ ∈ A} W_λ χ_λ = Σ_{λ ∈ s \ A} W_λ χ_λ`. -/
theorem blockTrace_sub_active [DecidableEq ι] (s A : Finset ι) (hA : A ⊆ s) (W χ : ι → R) :
    blockTrace s W χ - blockTrace A W χ = blockTrace (s \ A) W χ := by
  unfold blockTrace
  rw [← Finset.sum_sdiff hA]; ring

/-- **Trace-truncation bound (fraction-free form).**  Over a linearly ordered
    commutative ring, let `q ≥ 0`, let the weights outside the active set
    decay as `|W_λ| · q^Δ ≤ a_λ`, and let the characters satisfy the length
    bound `|χ_λ| ≤ dim_λ · β^ℓ`.  Then
    `q^Δ · |tr_M − Σ_{λ ∈ A} W_λ χ_λ| ≤ β^ℓ · Σ_{λ ∈ s \ A} a_λ · dim_λ`. -/
theorem hecke_trace_truncation_bound [LinearOrder R] [IsStrictOrderedRing R]
    [DecidableEq ι] (s A : Finset ι) (hA : A ⊆ s) (W χ a dim : ι → R)
    (q β : R) (Δ ℓ : ℕ) (hq : 0 ≤ q)
    (hW : ∀ l ∈ s \ A, |W l| * q ^ Δ ≤ a l)
    (hχ : ∀ l ∈ s \ A, |χ l| ≤ dim l * β ^ ℓ) :
    q ^ Δ * |blockTrace s W χ - blockTrace A W χ| ≤
      β ^ ℓ * ∑ l ∈ s \ A, a l * dim l := by
  rw [blockTrace_sub_active s A hA, Finset.mul_sum]
  have hqΔ : 0 ≤ q ^ Δ := pow_nonneg hq Δ
  calc q ^ Δ * |blockTrace (s \ A) W χ|
      ≤ q ^ Δ * ∑ l ∈ s \ A, |W l * χ l| :=
        mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) hqΔ
    _ = ∑ l ∈ s \ A, (|W l| * q ^ Δ) * |χ l| := by
        rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun l _ => ?_
        rw [abs_mul]; ring
    _ ≤ ∑ l ∈ s \ A, a l * (dim l * β ^ ℓ) := by
        refine Finset.sum_le_sum fun l hl => ?_
        exact mul_le_mul (hW l hl) (hχ l hl) (abs_nonneg _)
          (le_trans (mul_nonneg (abs_nonneg _) hqΔ) (hW l hl))
    _ = ∑ l ∈ s \ A, β ^ ℓ * (a l * dim l) := by
        refine Finset.sum_congr rfl fun l _ => ?_; ring

/-- Over a field with `q > 0`: the bound in the form of the remark,
    `|tr_M − Σ_{λ ∈ A} W_λ χ_λ| ≤ C · q^{−Δ}` with
    `C = β^ℓ · Σ_{λ ∉ A} a_λ dim_λ`. -/
theorem hecke_trace_truncation_bound_inv {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [DecidableEq ι] (s A : Finset ι) (hA : A ⊆ s)
    (W χ a dim : ι → K) (q β : K) (Δ ℓ : ℕ) (hq : 0 < q)
    (hW : ∀ l ∈ s \ A, |W l| * q ^ Δ ≤ a l)
    (hχ : ∀ l ∈ s \ A, |χ l| ≤ dim l * β ^ ℓ) :
    |blockTrace s W χ - blockTrace A W χ| ≤
      (β ^ ℓ * ∑ l ∈ s \ A, a l * dim l) * (q ^ Δ)⁻¹ := by
  have h := hecke_trace_truncation_bound s A hA W χ a dim q β Δ ℓ hq.le hW hχ
  have hqΔ : 0 < q ^ Δ := pow_pos hq Δ
  rw [le_mul_inv_iff₀ hqΔ, mul_comm]; exact h

end TraceTruncation

/-- **Word norm from generator norms.**  In a normed ring, a product of `ℓ`
    factors each of norm at most `β` has norm at most `β^ℓ`. -/
theorem norm_list_prod_le_pow {A : Type*} [SeminormedRing A] [NormOneClass A]
    (β : ℝ) (hβ : 0 ≤ β) (l : List A) (hl : ∀ x ∈ l, ‖x‖ ≤ β) :
    ‖l.prod‖ ≤ β ^ l.length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    rw [List.prod_cons, List.length_cons, pow_succ']
    have hx := hl x (List.mem_cons_self ..)
    have ht := ih (fun y hy => hl y (List.mem_cons_of_mem _ hy))
    calc ‖x * l.prod‖ ≤ ‖x‖ * ‖l.prod‖ := norm_mul_le _ _
      _ ≤ β * β ^ l.length := mul_le_mul hx ht (norm_nonneg _) hβ

/-- **Character bound by Coxeter length.**  If `τ` is a trace on the
    representation algebra with `|τ x| ≤ d · ‖x‖` (as for the matrix trace of
    a `d`-dimensional representation), and each generator `ρ(T_i)` has norm at
    most `β`, then the character of a reduced word of length `ℓ` satisfies
    `|τ(ρ(T_{i₁}) ⋯ ρ(T_{i_ℓ}))| ≤ d · β^ℓ`.  This discharges the hypothesis
    `hχ` of `hecke_trace_truncation_bound`. -/
theorem character_le_of_generator_norm {A : Type*} [SeminormedRing A] [NormOneClass A]
    (τ : A → ℝ) (d β : ℝ) (hd : 0 ≤ d) (hβ : 0 ≤ β)
    (hτ : ∀ x, |τ x| ≤ d * ‖x‖) (l : List A) (hl : ∀ x ∈ l, ‖x‖ ≤ β) :
    |τ l.prod| ≤ d * β ^ l.length :=
  le_trans (hτ _) (mul_le_mul_of_nonneg_left (norm_list_prod_le_pow β hβ l hl) hd)

end QOU.BraidKnot
