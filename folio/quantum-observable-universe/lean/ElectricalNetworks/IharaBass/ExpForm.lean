/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.WellKnown
import ElectricalNetworks.IharaBass.EulerProduct
import MathlibExt.PowerSeriesChainRule

/-!
# The exponential form of `det(1 − uK)` and of the Ihara zeta function

Over a commutative `ℚ`-algebra, `det(1 − uK) = exp(−Σ_{k ≥ 1} tr(K^k) u^k / k)` in `R[[u]]` (`detPoly_eq_exp`). For the Hashimoto operator of
a graph this is `det(1 − uB) = exp(−Σ_{k ≥ 1} N_k u^k / k)`, where `N_k` is the number of closed non-backtracking walks of length `k`
(`Graph.ihara_exp`).

The rational numbers are needed only to write the statement. Without them the same information is in `kernel_newton`, which holds over every
commutative ring.

**Why.** Both sides have the constant term 1 and satisfy Newton's recursion, the right side by the chain rule. Over a `ℚ`-algebra the
recursion determines the coefficients.
-/

set_option autoImplicit false

namespace IharaBass

open PeriodicOrbits PowerSeries

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {R : Type*} [CommRing R] [Algebra ℚ R]

/-- `Σ_{k ≥ 1} z k · u^k / k`. -/
noncomputable def logSeries (z : ℕ → R) : R⟦X⟧ := PowerSeries.mk fun k => algebraMap ℚ R (1 / k) * z k

omit [Fintype ι] [DecidableEq ι] in
/-- Newton's recursion for an exponential. -/
theorem newton_exp (z : ℕ → R) (m : ℕ) :
    (m : R) * coeff m ((exp R).subst (-logSeries z)) +
      ∑ k ∈ Finset.range m, coeff (m - (k + 1)) ((exp R).subst (-logSeries z)) * z (k + 1) = 0 := by
  have h0 : constantCoeff (-logSeries z) = 0 := by
    rw [map_neg, ← coeff_zero_eq_constantCoeff_apply, logSeries, coeff_mk]; simp
  have hd : d⁄dX (exp R) = exp R := by
    ext n
    rw [coeff_derivative, coeff_exp, coeff_exp, ← map_natCast (algebraMap ℚ R), ← map_one (algebraMap ℚ R), ← map_add, ← map_mul]
    congr 1
    rw [Nat.factorial_succ]; push_cast
    have h1 : (n.factorial : ℚ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
    have h2 : (n : ℚ) + 1 ≠ 0 := by positivity
    rw [one_div, one_div, mul_inv, mul_right_comm, inv_mul_cancel₀ h2, one_mul]
  have h : X * d⁄dX ((exp R).subst (-logSeries z)) + (exp R).subst (-logSeries z) * (X * d⁄dX (logSeries z)) = 0 := by
    rw [derivative_subst_eq h0, hd, map_neg]; ring
  rw [← newton_of_derivative h (by simp) m]
  refine congrArg _ (Finset.sum_congr rfl fun k _ => congrArg _ ?_)
  rw [coeff_succ_X_mul, coeff_derivative, logSeries, coeff_mk]
  have h3 : algebraMap ℚ R (1 / ((k + 1 : ℕ) : ℚ)) * ((k : R) + 1) = 1 := by
    rw [← map_natCast (algebraMap ℚ R) k, ← map_one (algebraMap ℚ R), ← map_add, ← map_mul]
    congr 1
    have : ((k + 1 : ℕ) : ℚ) ≠ 0 := by positivity
    rw [show (k : ℚ) + 1 = ((k + 1 : ℕ) : ℚ) by push_cast; rfl, one_div, inv_mul_cancel₀ this]
  linear_combination -z (k + 1) * h3

omit [Fintype ι] [DecidableEq ι] in
/-- Over a `ℚ`-algebra, Newton's recursion has one solution with the first coefficient 1, the exponential. -/
theorem eq_exp_of_newton {q : R⟦X⟧} {z : ℕ → R} (h0 : coeff 0 q = 1)
    (h : ∀ m : ℕ, (m : R) * coeff m q + ∑ k ∈ Finset.range m, coeff (m - (k + 1)) q * z (k + 1) = 0) :
    q = (exp R).subst (-logSeries z) := by
  have hc : constantCoeff (-logSeries z) = 0 := by
    rw [map_neg, ← coeff_zero_eq_constantCoeff_apply, logSeries, coeff_mk]; simp
  have hs : HasSubst (-logSeries z) := HasSubst.of_constantCoeff_zero' hc
  ext m
  refine coeff_eq_of_newton (N := m) (q := fun m => coeff m q) (q' := fun m => coeff m ((exp R).subst (-logSeries z)))
    (z := fun k => z (k + 1)) (fun n r hn hr => ?_) ?_ (fun m _ => h m) (fun m _ => newton_exp z m) le_rfl
  · have h1 : algebraMap ℚ R (1 / n) * (n : R) = 1 := by
      rw [← map_natCast (algebraMap ℚ R) n, ← map_mul, one_div, inv_mul_cancel₀ (Nat.cast_ne_zero.2 hn), map_one]
    calc r = algebraMap ℚ R (1 / n) * (n * r) := by rw [← mul_assoc, h1, one_mul]
      _ = 0 := by rw [hr, mul_zero]
  · obtain ⟨g, hg⟩ : (X : R⟦X⟧) ∣ exp R - 1 := X_dvd_iff.2 (by simp)
    have h1 : exp R = 1 + X * g := by rw [← hg]; ring
    have h2 : (exp R).subst (-logSeries z) = 1 + -logSeries z * g.subst (-logSeries z) := by
      rw [h1, subst_add hs, subst_mul hs, subst_X hs, ← coe_substAlgHom hs, map_one]
    show coeff 0 q = coeff 0 ((exp R).subst (-logSeries z))
    rw [h0, h2, coeff_zero_eq_constantCoeff_apply, map_add, map_mul, hc, zero_mul, add_zero, map_one]

/-- **The exponential form**: `det(1 − uK) = exp(−Σ_{k ≥ 1} tr(K^k) u^k / k)`. -/
theorem detPoly_eq_exp (b : ι → ι → R) :
    (detPoly b : R⟦X⟧) = (exp R).subst (-logSeries fun k => LinearMap.trace R (ι → R) (kerEnd b ^ k)) :=
  eq_exp_of_newton (by rw [Polynomial.coeff_coe, detPoly_coeff_zero]) fun m => by
    simpa only [detPoly, Polynomial.coeff_coe] using kernel_newton b m

namespace Graph

variable {V : Type*} [Fintype V] [DecidableEq V] (G : Graph V ι)

omit [Fintype V] in
/-- **The exponential form of the Ihara zeta function**: `det(1 − uB) = exp(−Σ_{k ≥ 1} N_k u^k / k)`, where `N_k` is the number of closed
non-backtracking walks of length `k`. -/
theorem ihara_exp :
    ((LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R)) : Polynomial R) : R⟦X⟧) =
      (exp R).subst (-logSeries fun k => (G.walkCount k : R)) := by
  rw [G.hashimoto_eq_kerEnd]
  refine (detPoly_eq_exp _).trans ?_
  congr 3; funext k
  rw [← G.hashimoto_eq_kerEnd', trace_hashimoto_pow]; rfl

end Graph

end IharaBass
