import QOU.Transcendental.Observations.QCollatzConvergence.Degree
import MathlibContrib.Algebra.Polynomial.CollatzBoundedWindow
import Mathlib.Analysis.Calculus.Deriv.Polynomial

/-!
# The `q`-Collatz theorem on `ℤ[q^{±1}]`

Every domain-stable orbit of the partial map `P ↦ P / [2]_q`, `P ↦ ([3]_q P + 1) / [2]_q` reaches
`0`, the fixed point `-q⁻²` or the two-cycle `{q⁻¹, 1 + q⁻¹}`.

After clearing denominators the orbit is a sequence of integer polynomials. They are bounded on an
explicit curve (`curve_bound`), and an integer polynomial that is bounded on that curve has bounded
degree (`degree_bound`). So the support stays in a fixed window, and the bounded-window theorem
`reaches_cycle_of_bounded_window` applies.

The theorem says nothing about integers without a domain-stable lift, so it does not decide the
classical Collatz conjecture.

Archimedean step: T3 `q_collatz_theorem`. Axioms: the standard three.
-/

open Polynomial LaurentPolynomial
open QOU.AppendixSurreals.CollatzSyracuseLift QOU.AppendixSurreals.CollatzBoundedWindow

namespace QOU.Transcendental.Observations.QCollatz

/-- Clearing the denominator of the starting point clears it along the whole orbit. -/
lemma clear_next {N : ℕ} {b : Bool} {P P' : LaurentPolynomial ℤ} {f : ℤ[X]}
    (hf : toLaurent f = P * T N) (h : Step b P P') : ∃ f' : ℤ[X], toLaurent f' = P' * T N := by
  obtain ⟨M, r, hr⟩ := LaurentPolynomial.exists_T_pow (P' * T N)
  obtain ⟨s, hs⟩ : ∃ s : ℤ[X], toLaurent s = two * (P' * T N) := by
    cases b with
    | false =>
      have h' : two * P' = P := by simpa [Step] using h
      exact ⟨f, by rw [hf, ← h', mul_assoc]⟩
    | true =>
      have h' : two * P' = three * P + 1 := by simpa [Step] using h
      refine ⟨(X ^ 2 + X + 1) * f + X ^ N, ?_⟩
      rw [map_add, map_mul, hf, toLaurent_three, Polynomial.toLaurent_X_pow]
      linear_combination (-(T (N : ℤ))) * h'
  have e : (X + 1) * r = s * X ^ M := by
    apply Polynomial.toLaurent_injective
    rw [map_mul, map_mul, hr, hs, map_add, Polynomial.toLaurent_X, map_one,
      Polynomial.toLaurent_X_pow]
    simp only [two]; ring
  obtain ⟨f', hf'⟩ : (X ^ M : ℤ[X]) ∣ r :=
    (isCoprime_X_add_one_X.pow_right (n := M)).symm.dvd_of_dvd_mul_left ⟨s, by rw [e, mul_comm]⟩
  refine ⟨f', ?_⟩
  have : toLaurent f' * T (M : ℤ) = P' * T N * T M := by
    rw [← hr, hf', map_mul, Polynomial.toLaurent_X_pow, mul_comm]
  exact (LaurentPolynomial.isUnit_T (M : ℤ)).mul_right_cancel this

/-- **Every domain-stable orbit has bounded support.** -/
theorem boundedWindow (P : ℕ → LaurentPolynomial ℤ) (hP : DomainStableOrbit P) :
    BoundedWindow P := by
  obtain ⟨w, hw⟩ := hP
  obtain ⟨N, f0, hf0⟩ := LaurentPolynomial.exists_T_pow (P 0)
  have hall : ∀ j, ∃ f : ℤ[X], toLaurent f = P j * T N := by
    intro j
    induction j with
    | zero => exact ⟨f0, hf0⟩
    | succ j ih => obtain ⟨f, hf⟩ := ih; exact clear_next hf (hw j)
  choose f hf using hall
  have hrel : ∀ j (q : ℂ), if w j then
      (q + 1) * aeval q (f (j + 1)) = (q ^ 2 + q + 1) * aeval q (f j) + q ^ N
      else (q + 1) * aeval q (f (j + 1)) = aeval q (f j) := by
    intro j q
    have := poly_step (hf j) (hf (j + 1)) (hw j)
    cases hb : w j <;> simp only [hb, ite_true, ite_false, Bool.false_eq_true] at this ⊢
    · simpa using congrArg (aeval q) this
    · simpa using congrArg (aeval q) this
  obtain ⟨C, hC⟩ := curve_bound (fun j q => aeval q (f j))
    (fun j => (f j).differentiable_aeval) w N hrel
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt C (by norm_num : (1 : ℝ) < 21 / 20)
  refine ⟨N, m, f, fun j => ⟨hf j, ?_⟩⟩
  by_cases h0 : f j = 0
  · simp [h0]
  by_contra hlt
  push Not at hlt
  have h1 := degree_bound (f j) h0 C (hC j)
  have h2 := pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 21 / 20) hlt.le
  linarith

/-- **The `q`-Collatz theorem.** Every domain-stable orbit of the partial map on `ℤ[q^{±1}]`
reaches `0`, `-q⁻²` or the two-cycle `{q⁻¹, 1 + q⁻¹}`. -/
theorem q_collatz_convergence : QCollatzConvergence := fun P hP =>
  reaches_cycle_of_bounded_window P hP (boundedWindow P hP)

/-- **Liftable integers.** If `n` is the value at `q = 1` of a domain-stable element, then its
Syracuse orbit reaches `0`, `-1` or the cycle `{1, 2}`. -/
theorem syracuse_of_lift (P : ℕ → LaurentPolynomial ℤ) (hP : DomainStableOrbit P) :
    ∃ N, syracuse^[N] (evalOne (P 0)) = 0 ∨ syracuse^[N] (evalOne (P 0)) = -1 ∨
      syracuse^[N] (evalOne (P 0)) = 1 ∨ syracuse^[N] (evalOne (P 0)) = 2 := by
  obtain ⟨N, hN⟩ := q_collatz_convergence P hP
  obtain ⟨w, hw⟩ := hP
  have hit : ∀ j, evalOne (P j) = syracuse^[j] (evalOne (P 0)) := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [(syracuse_of_step evalOne evalOne_T1 (hw j)).1, ih, Function.iterate_succ_apply']
  have hT : ∀ n : ℤ, evalOne (T n) = 1 := fun n => by simp [evalOne]
  refine ⟨N, ?_⟩
  rw [← hit N]
  rcases hN with h | h | h | h <;> rw [h] <;> simp [hT]

/-- **The `q`-Collatz theorem, both items.** -/
theorem q_collatz_theorem :
    QCollatzConvergence ∧
    ∀ P : ℕ → LaurentPolynomial ℤ, DomainStableOrbit P →
      ∃ N, syracuse^[N] (evalOne (P 0)) = 0 ∨ syracuse^[N] (evalOne (P 0)) = -1 ∨
        syracuse^[N] (evalOne (P 0)) = 1 ∨ syracuse^[N] (evalOne (P 0)) = 2 :=
  ⟨q_collatz_convergence, syracuse_of_lift⟩

end QOU.Transcendental.Observations.QCollatz
