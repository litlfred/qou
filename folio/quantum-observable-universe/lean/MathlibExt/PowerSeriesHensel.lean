import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Polynomial.Identities
import Mathlib.Algebra.Polynomial.Derivative

/-!
# Hensel's lemma for formal power series, by Newton's method

Over any commutative ring `R`, a polynomial `f` with coefficients in `R⟦X⟧` whose reduction
`f̄ = f mod X` has a simple root `w₀ ∈ R` (`f̄(w₀) = 0`, `f̄′(w₀)` a unit) has a root `w ∈ R⟦X⟧`
with constant term `w₀`.

The proof is constructive: Newton's iteration `w ↦ w − f(w) · f′(w)⁻¹` (the inverse exists in
`R⟦X⟧` because the constant term of `f′(w)` is the unit `f̄′(w₀)`) improves the `X`-adic order
of `f(w)` at every step, consecutive iterates agree to growing order, and the root is the
coefficientwise limit. No completeness instance and no choice is used.

This is the formal implicit function theorem in one variable. It is the algebraic content of
the square-root local model of a nondegenerate branch point
(`BraidKnotOctonion/ColourCubicSquareRootModel`).

-- Ref: [eisenbud1995] D. Eisenbud, Commutative Algebra with a View Toward Algebraic Geometry,
--      Springer GTM 150 (1995), Thm. 7.3 (Hensel's lemma).
-/

namespace PowerSeries.Hensel

open PowerSeries

variable {R : Type*} [CommRing R]

/-- Reduction mod `X` commutes with evaluation. -/
theorem constantCoeff_eval (f : Polynomial R⟦X⟧) (w : R⟦X⟧) :
    constantCoeff (f.eval w) = (f.map constantCoeff).eval (constantCoeff w) := by
  rw [Polynomial.eval_map, Polynomial.eval₂_hom]

/-- One Newton step. -/
noncomputable def newton (f : Polynomial R⟦X⟧) (w : R⟦X⟧) : R⟦X⟧ :=
  w - f.eval w * Ring.inverse (f.derivative.eval w)

/-- The Newton iterates from the constant `w₀`. -/
noncomputable def iter (f : Polynomial R⟦X⟧) (w₀ : R) : ℕ → R⟦X⟧
  | 0 => C w₀
  | n + 1 => newton f (iter f w₀ n)

section

variable (f : Polynomial R⟦X⟧) (w₀ : R)
  (hroot : (f.map constantCoeff).eval w₀ = 0)
  (hunit : IsUnit ((f.map constantCoeff).derivative.eval w₀))
include hroot hunit

/-- The Newton invariant: the iterate has constant term `w₀` and `X^(n+1) ∣ f(wₙ)`; the next
iterate agrees with it to order `n + 1`. -/
theorem iter_spec (n : ℕ) :
    constantCoeff (iter f w₀ n) = w₀ ∧ X ^ (n + 1) ∣ f.eval (iter f w₀ n) ∧
      X ^ (n + 1) ∣ iter f w₀ (n + 1) - iter f w₀ n := by
  -- the invariant without the last clause
  have key : ∀ n, constantCoeff (iter f w₀ n) = w₀ ∧ X ^ (n + 1) ∣ f.eval (iter f w₀ n) := by
    intro n
    induction n with
    | zero =>
      refine ⟨by simp [iter], ?_⟩
      rw [pow_one, X_dvd_iff, constantCoeff_eval]
      simpa [iter] using hroot
    | succ n ih =>
      obtain ⟨hc, hd⟩ := ih
      set w := iter f w₀ n with hw
      have hu : IsUnit (f.derivative.eval w) := by
        rw [isUnit_iff_constantCoeff, constantCoeff_eval, ← Polynomial.derivative_map, hc]
        exact hunit
      set h := -(f.eval w * Ring.inverse (f.derivative.eval w)) with hh
      have hnew : iter f w₀ (n + 1) = w + h := by
        simp only [iter, newton, hh, hw]; ring
      have hdh : X ^ (n + 1) ∣ h := by
        rw [hh]; exact (Dvd.dvd.mul_right hd _).neg_right
      obtain ⟨k, hk⟩ := Polynomial.binomExpansion f w h
      have hlin : f.derivative.eval w * h = -f.eval w := by
        rw [hh, mul_neg, ← mul_assoc, mul_comm (f.derivative.eval w), mul_assoc,
          Ring.mul_inverse_cancel _ hu, mul_one]
      refine ⟨?_, ?_⟩
      · rw [hnew, map_add, hc]
        have : constantCoeff h = 0 := by
          rw [← X_dvd_iff]; exact (dvd_pow_self X (Nat.succ_ne_zero n)).trans hdh
        rw [this, add_zero]
      · rw [hnew, hk, hlin, add_neg_cancel, zero_add]
        refine Dvd.dvd.mul_left ?_ _
        have h2 : (X : R⟦X⟧) ^ (n + 1 + 1) ∣ X ^ ((n + 1) * 2) := pow_dvd_pow _ (by omega)
        exact h2.trans (by rw [pow_mul]; exact pow_dvd_pow_of_dvd hdh 2)
  refine ⟨(key n).1, (key n).2, ?_⟩
  have : iter f w₀ (n + 1) - iter f w₀ n =
      -(f.eval (iter f w₀ n) * Ring.inverse (f.derivative.eval (iter f w₀ n))) := by
    simp only [iter, newton]; ring
  rw [this]; exact (Dvd.dvd.mul_right (key n).2 _).neg_right

/-- Iterates agree to order `n + 1` from step `n` on. -/
theorem iter_sub_dvd (n : ℕ) : ∀ m, X ^ (n + 1) ∣ iter f w₀ (n + m) - iter f w₀ n
  | 0 => by simp
  | m + 1 => by
    have h1 := (iter_spec f w₀ hroot hunit (n + m)).2.2
    have h1' : X ^ (n + 1) ∣ iter f w₀ (n + m + 1) - iter f w₀ (n + m) :=
      (pow_dvd_pow _ (by omega)).trans h1
    have := dvd_add h1' (iter_sub_dvd n m)
    rw [show n + (m + 1) = n + m + 1 by omega]
    simpa using this

/-- The Newton limit: its `k`-th coefficient is that of the `k`-th iterate. -/
noncomputable def root : R⟦X⟧ := PowerSeries.mk fun k => coeff k (iter f w₀ k)

omit hroot hunit in
theorem coeff_root (k : ℕ) : coeff k (root f w₀) = coeff k (iter f w₀ k) := coeff_mk _ _

theorem root_sub_iter_dvd (n : ℕ) : X ^ (n + 1) ∣ root f w₀ - iter f w₀ n := by
  rw [X_pow_dvd_iff]
  intro k hk
  rw [map_sub, coeff_root]
  have hkn : k ≤ n := by omega
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hkn
  have := iter_sub_dvd f w₀ hroot hunit k m
  rw [X_pow_dvd_iff] at this
  have := this k (by omega)
  rw [map_sub] at this
  rw [← neg_sub, this, neg_zero]

/-- **Hensel's lemma for `R⟦X⟧`.** The Newton limit is a root of `f` with constant term `w₀`. -/
theorem root_spec : constantCoeff (root f w₀) = w₀ ∧ f.eval (root f w₀) = 0 := by
  refine ⟨?_, ?_⟩
  · rw [← coeff_zero_eq_constantCoeff_apply, coeff_root, coeff_zero_eq_constantCoeff_apply]
    exact (iter_spec f w₀ hroot hunit 0).1
  · ext k
    have h1 := Polynomial.sub_dvd_eval_sub (root f w₀) (iter f w₀ k) f
    have h2 := (root_sub_iter_dvd f w₀ hroot hunit k).trans h1
    have h3 := dvd_add h2 (iter_spec f w₀ hroot hunit k).2.1
    rw [sub_add_cancel, X_pow_dvd_iff] at h3
    simpa using h3 k (Nat.lt_succ_self k)

end

end PowerSeries.Hensel
