import QOU.FluidDynamics.q_ns_triple_product_positivity

/-!
# QOU.FluidDynamics.q_ns_gamma_sign_law — the unconditional sign law of the
triad budget `Γ` (q-NS Part A, qou-q3dc / qou-pa7n)

**Scope.** *Within a QOU.* `q_ns_triad_eigen_signs` (#11364) proved the exact triad law
`h(P_k Γ(P_m, P_n)) = (λ_k − λ_m − λ_n)·h(P_k P_m P_n)` and sign rules **conditional** on
`h(P_k P_m P_n) > 0`. `q_ns_triple_product_positivity` (#11418) proved
`h(P_k P_m P_n) ≥ 0` (`haar_triple_nonneg`). This file combines the two, so the sign
law of `Γ` holds with no positivity hypothesis left. It also discharges the hypothesis
`0 ≤ T` of the eigenvalue cut (`q_ns_eigenvalue_cut`, #11367) for the actual `Γ`.

`Γ` is the twisted carré du champ, a dissipative budget. It is not the q-NS advection,
which the corpus does not define yet. Nothing here proves Part A.

## Results (for `0 < q`, `q² ≠ 1`, in an ordered field)

* `gamma_le_zero_of_le`: if `λ_k ≤ λ_m + λ_n` then `h(P_k Γ(P_m, P_n)) ≤ 0`.
* `gamma_nonneg_of_ge`: if `λ_m + λ_n ≤ λ_k` then `h(P_k Γ(P_m, P_n)) ≥ 0`.
* `gamma_pos_top`: if `h(P_k Γ(P_m, P_n)) > 0` then `m < k` and `n < k`. A positive
  entry sits only at the top of its triad, by index.
* `gamma_roles_sum_nonpos`: the three role entries of a triad sum to
  `−(λ_k + λ_m + λ_n)·h(P_k P_m P_n) ≤ 0`, so `Γ` is net dissipative on every triad.

## Not established

* Signs of the amplitudes along a solution. Only `T·a_k a_m a_n` has dynamical meaning.
* The q-NS advection, and any lower bound on the inertial-range enstrophy. Part A stays open.

## References
- [leitner2026] fluid-dynamics/regularity-breakdown (Part A);
  QOU/FluidDynamics/q_ns_triad_eigen_signs, q_ns_triple_product_positivity,
  q_ns_eigenvalue_cut.
-/

namespace QOU.FluidDynamics.GammaSignLaw

open Polynomial
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.TriadEigenSigns QOU.FluidDynamics.TriplePositivity

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)
variable (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1)
include hq0 hq1

/-- The triple product in the form used by the triad law. -/
theorem triple_nonneg' (k m n : ℕ) :
    0 ≤ haarState q (ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n))) := by
  have := haar_triple_nonneg q hq0 hq1 k m n
  rwa [map_mul (ev q)] at this

/-- The triad law with its hypothesis discharged. -/
theorem gamma_eq (k m n : ℕ) :
    haarState q (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n))) =
      (lam q k - lam q m - lam q n) *
        haarState q (ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n))) := by
  have hp := QLegendreRecurrence.hp_of_pos_ne_one q hq0 hq1
  exact haarState_gamma_jacobi q (qSqNum_ne_zero_of_not_root q hp) k m n

/-- **Loss side.** If `λ_k ≤ λ_m + λ_n` then `h(P_k Γ(P_m, P_n)) ≤ 0`. -/
theorem gamma_le_zero_of_le {k m n : ℕ} (h : lam q k ≤ lam q m + lam q n) :
    haarState q (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n)))
      ≤ 0 := by
  rw [gamma_eq q hq0 hq1]
  exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (triple_nonneg' q hq0 hq1 k m n)

/-- **Gain side.** If `λ_m + λ_n ≤ λ_k` then `h(P_k Γ(P_m, P_n)) ≥ 0`. -/
theorem gamma_nonneg_of_ge {k m n : ℕ} (h : lam q m + lam q n ≤ lam q k) :
    0 ≤ haarState q
      (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n))) := by
  rw [gamma_eq q hq0 hq1]
  exact mul_nonneg (by linarith) (triple_nonneg' q hq0 hq1 k m n)

theorem lam_nonneg' (n : ℕ) : 0 ≤ lam q n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [lam_zero]
  · exact (lam_zero q).symm.le.trans (lam_strictMono q hq0 hq1 hn).le

/-- **A positive entry is at the top of its triad.** -/
theorem gamma_pos_top {k m n : ℕ}
    (h : 0 < haarState q
      (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n)))) :
    m < k ∧ n < k := by
  have hgain : lam q m + lam q n < lam q k := by
    by_contra hc
    exact absurd h (not_lt.mpr (gamma_le_zero_of_le q hq0 hq1 (not_lt.mp hc)))
  have hm := lam_nonneg' q hq0 hq1 m
  have hn := lam_nonneg' q hq0 hq1 n
  have hmono := lam_strictMono q hq0 hq1
  exact ⟨hmono.lt_iff_lt.mp (by linarith), hmono.lt_iff_lt.mp (by linarith)⟩

/-- **`Γ` is net dissipative on every triad.** -/
theorem gamma_roles_sum_nonpos (k m n : ℕ) :
    haarState q (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n)))
      + haarState q
          (ev q (jacobiPoly q m) * gammaC q (ev q (jacobiPoly q k)) (ev q (jacobiPoly q n)))
      + haarState q
          (ev q (jacobiPoly q n) * gammaC q (ev q (jacobiPoly q k)) (ev q (jacobiPoly q m)))
      ≤ 0 := by
  rw [gamma_eq q hq0 hq1, gamma_eq q hq0 hq1, gamma_eq q hq0 hq1]
  have e1 : ev q (jacobiPoly q m) * (ev q (jacobiPoly q k) * ev q (jacobiPoly q n)) =
      ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)) := by
    simp only [← map_mul]; congr 1; ring
  have e2 : ev q (jacobiPoly q n) * (ev q (jacobiPoly q k) * ev q (jacobiPoly q m)) =
      ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)) := by
    simp only [← map_mul]; congr 1; ring
  rw [e1, e2]
  have hT := triple_nonneg' q hq0 hq1 k m n
  have hk := lam_nonneg' q hq0 hq1 k
  have hm := lam_nonneg' q hq0 hq1 m
  have hn := lam_nonneg' q hq0 hq1 n
  generalize haarState q (ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)))
    = T at hT ⊢
  nlinarith

end QOU.FluidDynamics.GammaSignLaw
