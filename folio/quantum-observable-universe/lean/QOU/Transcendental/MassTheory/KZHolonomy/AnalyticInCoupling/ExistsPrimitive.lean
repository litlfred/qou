import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.HasDerivAtLogEArc
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.HasDerivAtGenPath
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfApply
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# The integral of the symmetrised KZ weights along a half-turn

Along the half-turn that exchanges the points `j`, `j+1`, let `w_ab = d log (z_a - z_b)` and let
`s` be the transposition of `j` and `j+1`. The sum `w_ab + w_{s a, s b}` has a primitive on `[0,1]`
whose increment is `2πi` for `{a, b} = {j, j+1}` and `0` for every other pair: for `b` outside the
pair the sum is `d log ((z_j - z_b)(z_{j+1} - z_b))`, and the product returns to its initial value
without
going round `0`.

Archimedean step: T1 exists_primitive_dlog
-/

set_option autoImplicit false

namespace KZHolonomy

open Complex Set

variable {m : ℕ}

/-- **The primitive of the symmetrised weights.** -/
theorem exists_primitive_dlog (j : Fin m) (a b : Fin (m + 1)) :
    ∃ g : ℝ → ℂ, g 0 = 0 ∧
      g 1 = (if (a = j.castSucc ∧ b = j.succ) ∨ (a = j.succ ∧ b = j.castSucc) then
        2 * (Real.pi * I) else 0) ∧
      ∀ t, HasDerivAt g (dlogPair (genPath j t) (genPath' j t) a b +
        dlogPair (genPath j t) (genPath' j t) (Equiv.swap j.castSucc j.succ a)
          (Equiv.swap j.castSucc j.succ b)) t := by
  have hjj : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  have z1 (t) : genPath j t j.castSucc = ((j : ℕ) : ℂ) + 1 / 2 - eArc t / 2 := if_pos rfl
  have z2 (t) : genPath j t j.succ = ((j : ℕ) : ℂ) + 1 / 2 + eArc t / 2 := by
    rw [genPath, if_neg hjj.symm, if_pos rfl]
  have u1 (t) : genPath' j t j.castSucc = -(eArc' t / 2) := if_pos rfl
  have u2 (t) : genPath' j t j.succ = eArc' t / 2 := by
    rw [genPath', if_neg hjj.symm, if_pos rfl]
  have zo (t) {k : Fin (m + 1)} (h1 : k ≠ j.castSucc) (h2 : k ≠ j.succ) :
      genPath j t k = ((k : ℕ) : ℂ) := by rw [genPath, if_neg h1, if_neg h2]
  have uo (t) {k : Fin (m + 1)} (h1 : k ≠ j.castSucc) (h2 : k ≠ j.succ) :
      genPath' j t k = 0 := by rw [genPath', if_neg h1, if_neg h2]
  have dsymm (z u : Fin (m + 1) → ℂ) (a b) : dlogPair z u a b = dlogPair z u b a := by
    rw [dlogPair, dlogPair, ← neg_sub (u b), ← neg_sub (z b), neg_div_neg_eq]
  -- a moving point against a point at rest
  have rest {k : Fin (m + 1)} (h1 : k ≠ j.castSucc) (h2 : k ≠ j.succ) :
      ∃ g : ℝ → ℂ, g 0 = 0 ∧ g 1 = 0 ∧
        ∀ t, HasDerivAt g (dlogPair (genPath j t) (genPath' j t) j.castSucc k +
          dlogPair (genPath j t) (genPath' j t) j.succ k) t := by
    let x : ℂ := ((j : ℕ) : ℂ) + 1 / 2 - ((k : ℕ) : ℂ)
    have hx : 3 / 2 ≤ ‖x‖ := by
      have e : x = (((j : ℕ) + 1 / 2 - (k : ℕ) : ℝ) : ℂ) := by simp [x]
      rw [e, norm_real, Real.norm_eq_abs]
      have h1' : (k : ℕ) ≠ j := fun h => h1 (Fin.ext h)
      have h2' : (k : ℕ) ≠ j + 1 := fun h => h2 (Fin.ext h)
      rcases lt_or_gt_of_ne h1' with h | h
      · have : ((k : ℕ) : ℝ) + 1 ≤ (j : ℕ) := by exact_mod_cast h
        exact le_abs.2 (Or.inl (by linarith))
      · have : ((j : ℕ) : ℝ) + 2 ≤ (k : ℕ) := by exact_mod_cast (by omega : (j : ℕ) + 2 ≤ k)
        exact le_abs.2 (Or.inr (by linarith))
    refine ⟨fun t => log (1 - eArc t / (2 * x)) + log (1 + eArc t / (2 * x)) -
      (log (1 - eArc 0 / (2 * x)) + log (1 + eArc 0 / (2 * x))), sub_self _, ?_, fun t => ?_⟩
    · simp only [eArc_one, eArc_zero, neg_div, sub_neg_eq_add, ← sub_eq_add_neg]
      ring
    · refine ((hasDerivAt_log_eArc x hx t).sub_const _).congr_deriv ?_
      rw [dlogPair, dlogPair, z1, z2, u1, u2, zo t h1 h2, uo t h1 h2, sub_zero, sub_zero]
      congr 2 <;> ring
  -- the moving pair
  have pair : ∀ t, HasDerivAt (fun t : ℝ => (t : ℂ) * (2 * (Real.pi * I)))
      (dlogPair (genPath j t) (genPath' j t) j.castSucc j.succ +
        dlogPair (genPath j t) (genPath' j t) j.succ j.castSucc) t := fun t => by
    refine ((hasDerivAt_id t).ofReal_comp.mul_const (2 * (Real.pi * I))).congr_deriv ?_
    have h0 := QOU.Mass.KZTwoStrandHecke.eArc_ne_zero t
    rw [dsymm _ _ j.succ, dlogPair, z1, z2, u1, u2]
    rw [QOU.Mass.KZTwoStrandHecke.eArc'_eq,
      show -(Real.pi * I * eArc t / 2) - Real.pi * I * eArc t / 2 = Real.pi * I * -eArc t by ring,
      show ((j : ℕ) : ℂ) + 1 / 2 - eArc t / 2 - (((j : ℕ) : ℂ) + 1 / 2 + eArc t / 2) = -eArc t by
        ring, mul_div_cancel_right₀ _ (neg_ne_zero.2 h0), ofReal_one]
    ring
  -- pairs of equal points and pairs of points at rest
  have zero (h : ∀ t, dlogPair (genPath j t) (genPath' j t) a b +
      dlogPair (genPath j t) (genPath' j t) (Equiv.swap j.castSucc j.succ a)
        (Equiv.swap j.castSucc j.succ b) = 0) :
      ∃ g : ℝ → ℂ, g 0 = 0 ∧ g 1 = 0 ∧ ∀ t, HasDerivAt g
        (dlogPair (genPath j t) (genPath' j t) a b + dlogPair (genPath j t) (genPath' j t)
          (Equiv.swap j.castSucc j.succ a) (Equiv.swap j.castSucc j.succ b)) t :=
    ⟨fun _ => 0, rfl, rfl, fun t => by rw [h]; exact hasDerivAt_const _ _⟩
  have self (z u : Fin (m + 1) → ℂ) (a) : dlogPair z u a a = 0 := by
    rw [dlogPair, sub_self, zero_div]
  by_cases a1 : a = j.castSucc
  · subst a1
    by_cases b1 : b = j.castSucc
    · subst b1
      rw [if_neg (by simp [hjj])]
      exact zero fun t => by rw [self, self, add_zero]
    by_cases b2 : b = j.succ
    · subst b2
      rw [if_pos (Or.inl ⟨rfl, rfl⟩), Equiv.swap_apply_left, Equiv.swap_apply_right]
      exact ⟨fun t : ℝ => (t : ℂ) * (2 * (Real.pi * I)), by simp, by simp, pair⟩
    rw [if_neg (by simp [b1, b2]), Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne b1 b2]
    exact rest b1 b2
  by_cases a2 : a = j.succ
  · subst a2
    by_cases b1 : b = j.castSucc
    · subst b1
      rw [if_pos (Or.inr ⟨rfl, rfl⟩), Equiv.swap_apply_left, Equiv.swap_apply_right]
      refine ⟨fun t : ℝ => (t : ℂ) * (2 * (Real.pi * I)), by simp, by simp, fun t => ?_⟩
      rw [add_comm]
      exact pair t
    by_cases b2 : b = j.succ
    · subst b2
      rw [if_neg (by simp [hjj.symm])]
      exact zero fun t => by rw [self, self, add_zero]
    rw [if_neg (by simp [b1, b2]), Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne b1 b2]
    obtain ⟨g, g0, g1, hg⟩ := rest b1 b2
    exact ⟨g, g0, g1, fun t => by rw [add_comm]; exact hg t⟩
  rw [if_neg (by simp [a1, a2]), Equiv.swap_apply_of_ne_of_ne a1 a2]
  by_cases b1 : b = j.castSucc
  · subst b1
    obtain ⟨g, g0, g1, hg⟩ := rest a1 a2
    refine ⟨g, g0, g1, fun t => ?_⟩
    rw [Equiv.swap_apply_left, dsymm _ _ a, dsymm _ _ a]
    exact hg t
  by_cases b2 : b = j.succ
  · subst b2
    obtain ⟨g, g0, g1, hg⟩ := rest a1 a2
    refine ⟨g, g0, g1, fun t => ?_⟩
    rw [Equiv.swap_apply_right, dsymm _ _ a, dsymm _ _ a, add_comm]
    exact hg t
  have := zero
  rw [Equiv.swap_apply_of_ne_of_ne a1 a2, Equiv.swap_apply_of_ne_of_ne b1 b2] at this
  rw [Equiv.swap_apply_of_ne_of_ne b1 b2]
  exact this fun t => by rw [dlogPair, uo t a1 a2, uo t b1 b2, sub_self, zero_div, add_zero]

end KZHolonomy
