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

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)
variable (hq0 : 0 < (q : K)) (hu : ∀ n : ℕ, IsUnit (jk ((q : K) * q) (n + 1)))
include hq0 hu

/-- The triple product in the form used by the triad law. -/
theorem triple_nonneg' (k m n : ℕ) :
    0 ≤ haarState q (ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n))) := by
  have := haar_triple_nonneg q hu hq0 k m n
  rwa [map_mul (ev q)] at this

/-- The triad law with its hypothesis discharged. -/
theorem gamma_eq (k m n : ℕ) :
    haarState q (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n))) =
      (lam q k - lam q m - lam q n) *
        haarState q (ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n))) := by
  exact haarState_gamma_jacobi q hu k m n

/-- **Loss side.** If `λ_k ≤ λ_m + λ_n` then `h(P_k Γ(P_m, P_n)) ≤ 0`. -/
theorem gamma_le_zero_of_le {k m n : ℕ} (h : lam q k ≤ lam q m + lam q n) :
    haarState q (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n)))
      ≤ 0 := by
  rw [gamma_eq q hq0 hu]
  exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (triple_nonneg' q hq0 hu k m n)

/-- **Gain side.** If `λ_m + λ_n ≤ λ_k` then `h(P_k Γ(P_m, P_n)) ≥ 0`. -/
theorem gamma_nonneg_of_ge {k m n : ℕ} (h : lam q m + lam q n ≤ lam q k) :
    0 ≤ haarState q
      (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n))) := by
  rw [gamma_eq q hq0 hu]
  exact mul_nonneg (by linarith) (triple_nonneg' q hq0 hu k m n)

omit hu in
theorem lam_nonneg' (n : ℕ) : 0 ≤ lam q n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [lam_zero]
  · exact (lam_zero q).symm.le.trans (lam_strictMono q hq0 hn).le

/-- **A positive entry is at the top of its triad.** -/
theorem gamma_pos_top {k m n : ℕ}
    (h : 0 < haarState q
      (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n)))) :
    m < k ∧ n < k := by
  have hgain : lam q m + lam q n < lam q k := by
    by_contra hc
    exact absurd h (not_lt.mpr (gamma_le_zero_of_le q hq0 hu (not_lt.mp hc)))
  have hm := lam_nonneg' q hq0 m
  have hn := lam_nonneg' q hq0 n
  have hmono := lam_strictMono q hq0
  exact ⟨hmono.lt_iff_lt.mp (by linarith), hmono.lt_iff_lt.mp (by linarith)⟩

/-- **`Γ` is net dissipative on every triad.** -/
theorem gamma_roles_sum_nonpos (k m n : ℕ) :
    haarState q (ev q (jacobiPoly q k) * gammaC q (ev q (jacobiPoly q m)) (ev q (jacobiPoly q n)))
      + haarState q
          (ev q (jacobiPoly q m) * gammaC q (ev q (jacobiPoly q k)) (ev q (jacobiPoly q n)))
      + haarState q
          (ev q (jacobiPoly q n) * gammaC q (ev q (jacobiPoly q k)) (ev q (jacobiPoly q m)))
      ≤ 0 := by
  rw [gamma_eq q hq0 hu, gamma_eq q hq0 hu, gamma_eq q hq0 hu]
  have e1 : ev q (jacobiPoly q m) * (ev q (jacobiPoly q k) * ev q (jacobiPoly q n)) =
      ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)) := by
    simp only [← map_mul]; congr 1; ring
  have e2 : ev q (jacobiPoly q n) * (ev q (jacobiPoly q k) * ev q (jacobiPoly q m)) =
      ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)) := by
    simp only [← map_mul]; congr 1; ring
  rw [e1, e2]
  have hT := triple_nonneg' q hq0 hu k m n
  have hk := lam_nonneg' q hq0 k
  have hm := lam_nonneg' q hq0 m
  have hn := lam_nonneg' q hq0 n
  generalize haarState q (ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)))
    = T at hT ⊢
  nlinarith

section Statement

open QOU.FluidDynamics.QLegendreNorm

omit [LinearOrder K] [IsStrictOrderedRing K] hq0 in
/-- `P_n = mp q n` is a unit times `jacobiPoly q n`. -/
theorem ev_mp_eq (n : ℕ) : ∃ u : K, IsUnit u ∧ ev q (mp q n) = u • ev q (jacobiPoly q n) :=
  ⟨_, (TriadRaising.coeff_jacobiPoly_isUnit q hu n).ringInverse, by rw [mp, map_smul]⟩

omit [LinearOrder K] [IsStrictOrderedRing K] hq0 hu in
theorem gammaC_smul (u v : K) (a b : OqSU2 K q) :
    gammaC q (u • a) (v • b) = (u * v) • gammaC q a b := by
  simp only [gammaC, map_smul, smul_mul_smul_comm, smul_add, smul_smul]
  congr 2; ring

omit [LinearOrder K] [IsStrictOrderedRing K] hq0 in
/-- The triad law for the monic modes. -/
theorem gamma_mp (k m n : ℕ) :
    haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) =
      (lam q k - lam q m - lam q n) *
        haarState q (ev q (mp q k) * (ev q (mp q m) * ev q (mp q n))) := by
  obtain ⟨u, -, eu⟩ := ev_mp_eq q hu k
  obtain ⟨v, -, ev'⟩ := ev_mp_eq q hu m
  obtain ⟨w, -, ew⟩ := ev_mp_eq q hu n
  rw [eu, ev', ew, gammaC_smul, smul_mul_smul_comm, smul_mul_smul_comm, smul_mul_smul_comm,
    map_smul, map_smul, haarState_gamma_jacobi q hu]
  simp only [smul_eq_mul]; ring

omit [LinearOrder K] [IsStrictOrderedRing K] hq0 in
/-- The triple product of monic modes vanishes unless each index is at most the sum of the
other two. -/
theorem triple_mp_eq_zero {k m n : ℕ} (h : ¬ (m ≤ n + k ∧ n ≤ m + k ∧ k ≤ m + n)) :
    haarState q (ev q (mp q k) * (ev q (mp q m) * ev q (mp q n))) = 0 := by
  obtain ⟨u, -, eu⟩ := ev_mp_eq q hu k
  obtain ⟨v, -, ev'⟩ := ev_mp_eq q hu m
  obtain ⟨w, -, ew⟩ := ev_mp_eq q hu n
  rw [eu, ev', ew, smul_mul_smul_comm, smul_mul_smul_comm, map_smul]
  have h0 : haarState q (ev q (jacobiPoly q k) *
      (ev q (jacobiPoly q m) * ev q (jacobiPoly q n))) = 0 := by
    by_cases h1 : m + n < k
    · exact haarState_triple_eq_zero q hu h1
    by_cases h2 : k + n < m
    · rw [show ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)) =
        ev q (jacobiPoly q m) * (ev q (jacobiPoly q k) * ev q (jacobiPoly q n)) by
          simp only [← map_mul]; congr 1; ring]
      exact haarState_triple_eq_zero q hu h2
    · rw [show ev q (jacobiPoly q k) * (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)) =
        ev q (jacobiPoly q n) * (ev q (jacobiPoly q k) * ev q (jacobiPoly q m)) by
          simp only [← map_mul]; congr 1; ring]
      exact haarState_triple_eq_zero q hu (by omega)
  rw [h0, smul_zero]

/-- The triple product of monic modes is nonnegative. -/
theorem triple_mp_nonneg (k m n : ℕ) :
    0 ≤ haarState q (ev q (mp q k) * (ev q (mp q m) * ev q (mp q n))) := by
  have hc : ∀ n, 0 < Ring.inverse ((jacobiPoly q n).coeff n) := fun n =>
    ringInverse_pos (TriadRaising.coeff_jacobiPoly_isUnit q hu n)
      (by simpa using coeff_jacobiPoly_pos q hq0 n 0 (Nat.zero_le n))
  simp only [mp, map_smul]
  rw [smul_mul_smul_comm, smul_mul_smul_comm, map_smul, smul_eq_mul]
  exact mul_nonneg (mul_pos (hc k) (mul_pos (hc m) (hc n))).le (triple_nonneg' q hq0 hu k m n)

omit hq0 [LinearOrder K] [IsStrictOrderedRing K] in
/-- **The sign law of the triad coupling, all parts.** Over a commutative ring in which every
`[n]_{q²}`, `n ≥ 1`, is a unit, with `P_n = mp q n` the monic modes, `λ_n = lam q n` and
`Γ(a, b) = X₋a · X₊b + q² X₊a · X₋b`:
(a) `L(ab) = (La) b + Γ(a, b) + a (Lb)` on `K[ζ]`;
(b) the triad law, and the vanishing outside `|m - n| ≤ k ≤ m + n`;
(c) the lowest component of `X₊P_n · X₋P_n`, a unit for `n ≥ 1`.
If the ring is ordered and `q > 0`:
(d) every triple product is nonnegative;
(e) the sign of the coupling, the position of a positive entry, and the sum over the three
roles;
(f) across an eigenvalue cut `Λ` a mode below the cut gains only from pairs below it. -/
theorem triad_coupling_sign_law :
    (∀ P Q : K[X], lap q (ev q P * ev q Q) = lap q (ev q P) * ev q Q +
        (fieldMinus q (ev q P) * fieldPlus q (ev q Q) +
          ((q : K) * q) • (fieldPlus q (ev q P) * fieldMinus q (ev q Q))) +
        ev q P * lap q (ev q Q)) ∧
    (∀ k m n : ℕ,
      haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) =
        (lam q k - lam q m - lam q n) *
          haarState q (ev q (mp q k) * (ev q (mp q m) * ev q (mp q n))) ∧
      (¬ (m ≤ n + k ∧ n ≤ m + k ∧ k ≤ m + n) →
        haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) = 0 ∧
          haarState q (ev q (mp q k) * (ev q (mp q m) * ev q (mp q n))) = 0)) ∧
    (∀ n : ℕ,
      haarState q (fieldPlus q (ev q (mp q n)) * fieldMinus q (ev q (mp q n))) =
        -(((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K) * lam q n *
          haarState q (ev q (mp q n) * ev q (mp q n))) ∧
      (1 ≤ n → IsUnit
        (haarState q (fieldPlus q (ev q (mp q n)) * fieldMinus q (ev q (mp q n)))))) ∧
    (∀ [LinearOrder K] [IsStrictOrderedRing K], 0 < (q : K) →
      (∀ k m n : ℕ, 0 ≤ haarState q (ev q (mp q k) * (ev q (mp q m) * ev q (mp q n)))) ∧
      (∀ k m n : ℕ,
        (lam q k ≤ lam q m + lam q n →
          haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) ≤ 0) ∧
        (lam q m + lam q n ≤ lam q k →
          0 ≤ haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n)))) ∧
        (0 < haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) →
          m < k ∧ n < k) ∧
        (haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) +
            haarState q (ev q (mp q m) * gammaC q (ev q (mp q k)) (ev q (mp q n))) +
            haarState q (ev q (mp q n) * gammaC q (ev q (mp q k)) (ev q (mp q m))) =
          -(lam q k + lam q m + lam q n) *
            haarState q (ev q (mp q k) * (ev q (mp q m) * ev q (mp q n)))) ∧
        -(lam q k + lam q m + lam q n) *
            haarState q (ev q (mp q k) * (ev q (mp q m) * ev q (mp q n))) ≤ 0) ∧
      (∀ (k m n : ℕ) (Λ : K), lam q k < Λ →
        0 < haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) →
          lam q m + lam q n < Λ)) := by
  refine ⟨fun P Q => lap_mul_ev q P Q, fun k m n => ⟨gamma_mp q hu k m n, fun h => ?_⟩,
    fun n => ?_, ?_⟩
  · have h0 := triple_mp_eq_zero q hu h
    exact ⟨by rw [gamma_mp q hu, h0, mul_zero], h0⟩
  · obtain ⟨u, hu', eu⟩ := ev_mp_eq q hu n
    have e := haarState_pair_jacobi_self q hu n
    have hun := fun h => haarState_pair_jacobi_self_isUnit q hu (n := n) h
    simp only [pairC] at e hun
    rw [eu, map_smul, map_smul, smul_mul_smul_comm, smul_mul_smul_comm, map_smul, map_smul]
    refine ⟨?_, fun h => ?_⟩
    · rw [e]; simp only [smul_eq_mul]; ring
    · rw [smul_eq_mul]; exact (hu'.mul hu').mul (hun h)
  · intro _ _ hq0
    have hT := triple_mp_nonneg q hq0 hu
    have hl := lam_nonneg' q hq0
    have hle : ∀ k m n : ℕ, lam q k ≤ lam q m + lam q n →
        haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) ≤ 0 :=
      fun k m n h => by
        rw [gamma_mp q hu]
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (hT k m n)
    have hgain : ∀ k m n : ℕ,
        0 < haarState q (ev q (mp q k) * gammaC q (ev q (mp q m)) (ev q (mp q n))) →
          lam q m + lam q n < lam q k := fun k m n h => by
      by_contra hc
      exact absurd h (not_lt.mpr (hle k m n (not_lt.mp hc)))
    refine ⟨hT, fun k m n => ⟨hle k m n, fun h => ?_, fun h => ?_, ?_, ?_⟩,
      fun k m n Λ hk h => (hgain k m n h).trans hk⟩
    · rw [gamma_mp q hu]
      exact mul_nonneg (by linarith) (hT k m n)
    · have h1 := hgain k m n h
      have hmono := lam_strictMono q hq0
      exact ⟨hmono.lt_iff_lt.mp (by linarith [hl n]), hmono.lt_iff_lt.mp (by linarith [hl m])⟩
    · rw [gamma_mp q hu, gamma_mp q hu, gamma_mp q hu,
        show ev q (mp q m) * (ev q (mp q k) * ev q (mp q n)) =
          ev q (mp q k) * (ev q (mp q m) * ev q (mp q n)) by
            simp only [← map_mul]; congr 1; ring,
        show ev q (mp q n) * (ev q (mp q k) * ev q (mp q m)) =
          ev q (mp q k) * (ev q (mp q m) * ev q (mp q n)) by
            simp only [← map_mul]; congr 1; ring]
      ring
    · exact mul_nonpos_of_nonpos_of_nonneg (by linarith [hl k, hl m, hl n]) (hT k m n)

end Statement

end QOU.FluidDynamics.GammaSignLaw
