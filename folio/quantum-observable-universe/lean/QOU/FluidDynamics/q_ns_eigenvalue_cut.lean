import QOU.FluidDynamics.q_ns_qlegendre_scales

/-!
# QOU.FluidDynamics.q_ns_eigenvalue_cut — cutting the triad budget by
eigenvalue (q-NS Part A, qou-q3dc / qou-pa7n)

**Scope.** *Within a QOU.* PR #11364 (`docs/audits/2026-12-04-qns-triad-eigenbasis-signs.md`)
proved that the candidate triad coupling (the twisted carré du champ `Γ`) has, in the
little q-Jacobi eigenbasis, the matrix element
`h(P_k Γ(P_m, P_n)) = (λ_k − λ_m − λ_n) · h(P_k P_m P_n)`.
This file proves what that **role coefficient** `λ_k − λ_m − λ_n` forces, as
algebra in an ordered field. The triple products `T = h(P_k P_m P_n)` enter only
through a hypothesis `0 ≤ T` (checked numerically in #11364, not proved). `Γ` is a
dissipative budget, not the energy-conserving q-NS advection, which the corpus does
not yet define. Nothing here proves Part A of `conj:regularity-breakdown`.

## Results

Role coefficients, for eigenvalues `λ ≥ 0`:
* `roles_sum`: the three role coefficients of a triad sum to `−(λ_k + λ_m + λ_n)`.
* `others_lose`: if mode `k` gains (`λ_k > λ_m + λ_n`), the other two roles have
  strictly negative coefficients. So **at most one mode of a triad gains**.
* `gainer_top`: the gainer's eigenvalue is strictly above each donor's,
  `λ_m < λ_k` and `λ_n < λ_k`.

The cut by eigenvalue (shallow means `λ < Λ`):
* `gainer_shallow_donors_shallow`: if a shallow mode gains, both donors are
  shallow, and in fact `λ_m + λ_n < Λ`.
* `deep_never_feeds_shallow`: if `λ_k < Λ ≤ λ_m`, the positive part of the role
  term `max(0, λ_k − λ_m − λ_n) · T` is zero. So no gain of a shallow mode involves
  a deep mode: across every eigenvalue cut the gains are one-way, upward.
* `shallow_gain_from_shallow`: summed over a finite set of pairs, the shallow
  gains equal the gains from shallow pairs alone.

Monotonicity, so that "top by eigenvalue" is "top by index":
* `lamz_strictMono`: for `1 < P` and `1 ≤ w < w'`, `lamz P w < lamz P w'`.
  With `w = P^m`, `λ_m` is strictly increasing in `m`.
* `gainer_top_index`: hence the gaining mode has strictly larger index than
  both donors.
* `gainer_index_jump`: with `ν ≤ δ ≤ 12ν` and `kδ ≤ 1/2`, a gain at `k` from
  `(m, n)` forces `m² + n² < 576 k²` (from `nu_lam_window_bounds`). The donors
  can be far below the gainer, but not far above `k` in the `ℓ²` sense.

## A reading (not a Lean statement)

The candidate coupling is not forward-only in the index (it has loss terms at every
corner of the triangle `|m − n| ≤ k ≤ m + n`), but its **gains** are: each triad has
at most one gainer, and it is the top mode, with `λ_k > λ_m + λ_n`. With the window
bounds `λ_n ≍ n²` (`nu_lam_window_bounds`, for `nδ ≤ 1/2`), a gain from `(m, n)`
lands at `k > √(m² + n²)/24` (`gainer_index_jump`); the constant `24` comes from the
two-sided window bounds and is not sharp.

## Not established

* Positivity of the triple products `h(P_k P_m P_n)`.
* That the q-NS advection has this structure: `Γ` is a dissipative budget
  (its three roles sum to a negative multiple of `T`).
* That the shallow modes lose a non-infinitesimal amount of energy. Part A stays open.

## References
- [leitner2026] fluid-dynamics/regularity-breakdown (Part A);
  PR #11364 (eigenbasis matrix element of `Γ`);
  QOU/FluidDynamics/q_ns_qlegendre_link_flux (`lamz`);
  QOU/FluidDynamics/q_ns_chain_cut_flux (the index cut).
-/

namespace QOU.FluidDynamics.EigenvalueCut

open Finset QOU.FluidDynamics.QLegendreClassical

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The **role coefficient** of mode `k` in the triad `(k; m, n)`. -/
def roleCoeff (lk lm ln : K) : K := lk - lm - ln

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The three role coefficients of a triad sum to `−(λ_k + λ_m + λ_n)`. -/
theorem roles_sum (lk lm ln : K) :
    roleCoeff lk lm ln + roleCoeff lm lk ln + roleCoeff ln lk lm = -(lk + lm + ln) := by
  unfold roleCoeff; ring

/-- **At most one gainer.** If `k` gains, the other two roles lose strictly. -/
theorem others_lose {lk lm ln : K} (hm : 0 ≤ lm) (hn : 0 ≤ ln)
    (hk : 0 < roleCoeff lk lm ln) :
    roleCoeff lm lk ln < 0 ∧ roleCoeff ln lk lm < 0 := by
  unfold roleCoeff at *
  constructor <;> linarith

/-- **The gainer is on top.** -/
theorem gainer_top {lk lm ln : K} (hm : 0 ≤ lm) (hn : 0 ≤ ln)
    (hk : 0 < roleCoeff lk lm ln) : lm < lk ∧ ln < lk := by
  unfold roleCoeff at hk
  constructor <;> linarith

/-- **A shallow gainer has shallow donors**, with `λ_m + λ_n < Λ`. -/
theorem gainer_shallow_donors_shallow {lk lm ln Λ : K} (hm : 0 ≤ lm) (hn : 0 ≤ ln)
    (hk : 0 < roleCoeff lk lm ln) (hΛ : lk < Λ) :
    lm + ln < Λ ∧ lm < Λ ∧ ln < Λ := by
  unfold roleCoeff at hk
  refine ⟨by linarith, by linarith, by linarith⟩

/-- **Deep never feeds shallow.** If `λ_k < Λ ≤ λ_m` (and `λ_n ≥ 0`), the positive
    part of the role term of `k` vanishes. -/
theorem deep_never_feeds_shallow {lk lm ln Λ T : K} (hn : 0 ≤ ln)
    (hk : lk < Λ) (hm : Λ ≤ lm) :
    max 0 (roleCoeff lk lm ln) * T = 0 := by
  have : roleCoeff lk lm ln ≤ 0 := by unfold roleCoeff; linarith
  rw [max_eq_left this, zero_mul]

/-- **Shallow gains come from shallow pairs.** For a shallow mode `k` and a finite
    set `S` of donor pairs with non-negative eigenvalues, the gain of `k` equals its
    gain from the pairs whose first donor is shallow. -/
theorem shallow_gain_from_shallow {ι : Type*} (S : Finset ι) (lk Λ : K)
    (lm ln T : ι → K) (hn : ∀ p ∈ S, 0 ≤ ln p) (hk : lk < Λ) :
    ∑ p ∈ S, max 0 (roleCoeff lk (lm p) (ln p)) * T p =
      ∑ p ∈ S.filter (fun p => lm p < Λ), max 0 (roleCoeff lk (lm p) (ln p)) * T p := by
  rw [sum_filter]
  refine sum_congr rfl fun p hp => ?_
  split_ifs with h
  · rfl
  · exact deep_never_feeds_shallow (hn p hp) hk (not_lt.mp h)

/-- **`λ` is strictly increasing in `w ≥ 1`** for `P > 1`. -/
theorem lamz_strictMono {P w w' : K} (hP : 1 < P) (hw : 1 ≤ w) (hww : w < w')
    (hPu : IsUnit (P - 1)) (hwu : IsUnit w) (hw'u : IsUnit w') :
    lamz P w < lamz P w' := by
  have hw0 : 0 < w := by linarith
  have hw'0 : 0 < w' := by linarith
  have hd : 0 < (P - 1) ^ 2 := by
    have : 0 < P - 1 := by linarith
    positivity
  have hdu : IsUnit ((P - 1) ^ 2) := hPu.pow 2
  have hdwu : IsUnit ((P - 1) ^ 2 * w) := hdu.mul hwu
  have hdw'u : IsUnit ((P - 1) ^ 2 * w') := hdu.mul hw'u
  have hDpos : 0 < (P - 1) ^ 2 * w * w' := mul_pos (mul_pos hd hw0) hw'0
  have hmul : (P - 1) ^ 2 * w * w' * lamz P w < (P - 1) ^ 2 * w * w' * lamz P w' := by
    rw [lamz, lamz]
    have h1 : (P - 1) ^ 2 * w * w' * (P * (w - 1) * (P * w - 1) * Ring.inverse ((P - 1) ^ 2 * w)) =
        P * w' * (w - 1) * (P * w - 1) := by
      calc (P - 1) ^ 2 * w * w' * (P * (w - 1) * (P * w - 1) * Ring.inverse ((P - 1) ^ 2 * w))
          = P * w' * (w - 1) * (P * w - 1) * (((P - 1) ^ 2 * w) * Ring.inverse ((P - 1) ^ 2 * w)) := by ring
        _ = P * w' * (w - 1) * (P * w - 1) := by rw [Ring.mul_inverse_cancel _ hdwu, mul_one]
    have h2 : (P - 1) ^ 2 * w * w' * (P * (w' - 1) * (P * w' - 1) * Ring.inverse ((P - 1) ^ 2 * w')) =
        P * w * (w' - 1) * (P * w' - 1) := by
      calc (P - 1) ^ 2 * w * w' * (P * (w' - 1) * (P * w' - 1) * Ring.inverse ((P - 1) ^ 2 * w'))
          = P * w * (w' - 1) * (P * w' - 1) * (((P - 1) ^ 2 * w') * Ring.inverse ((P - 1) ^ 2 * w')) := by ring
        _ = P * w * (w' - 1) * (P * w' - 1) := by rw [Ring.mul_inverse_cancel _ hdw'u, mul_one]
    rw [h1, h2]
    have hdiff : P * w * (w' - 1) * (P * w' - 1) - P * w' * (w - 1) * (P * w - 1) =
        P * (w' - w) * (P * w * w' - 1) := by ring
    have hpos : 0 < P * (w' - w) * (P * w * w' - 1) := by
      have hw'1 : 1 < w' := lt_of_le_of_lt hw hww
      have hPw : 1 < P * w := by nlinarith
      have : 1 < P * w * w' := by nlinarith
      exact mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)
    linarith
  exact lt_of_mul_lt_mul_left hmul hDpos.le

/-- `λ ≥ 0` for `P > 1` and `w ≥ 1`. -/
theorem lamz_nonneg {P w : K} (hP : 1 < P) (hw : 1 ≤ w)
    (hPu : IsUnit (P - 1)) (hwu : IsUnit w) : 0 ≤ lamz P w := by
  rw [lamz]
  have hden : 0 < (P - 1) ^ 2 * w := by
    have : 0 < P - 1 := by linarith
    have : 0 < w := by linarith
    positivity
  apply mul_nonneg
  · apply mul_nonneg (mul_nonneg (by linarith) (by linarith))
    nlinarith
  · exact (ring_inverse_pos hden ((hPu.pow 2).mul hwu)).le

/-- **`λ_m` is strictly increasing in the index** for `P = q² > 1`. -/
theorem lamz_pow_strictMono {P : K} (hP : 1 < P) (hPu : IsUnit (P - 1)) (hP0 : IsUnit P)
    {a b : ℕ} (hab : a < b) :
    lamz P (P ^ a) < lamz P (P ^ b) :=
  lamz_strictMono hP (one_le_pow₀ hP.le) (pow_lt_pow_right₀ hP hab) hPu (hP0.pow a) (hP0.pow b)

/-- **The gainer has the top index.** If mode `k` gains in the triad `(k; m, n)`
    (eigenvalues `λ_j = lamz P (P^j)`), then `m < k` and `n < k`. -/
theorem gainer_top_index {P : K} (hP : 1 < P) (hPu : IsUnit (P - 1)) (hP0 : IsUnit P)
    {k m n : ℕ}
    (hk : 0 < roleCoeff (lamz P (P ^ k)) (lamz P (P ^ m)) (lamz P (P ^ n))) :
    m < k ∧ n < k := by
  obtain ⟨h1, h2⟩ := gainer_top (lamz_nonneg hP (one_le_pow₀ hP.le) hPu (hP0.pow m))
    (lamz_nonneg hP (one_le_pow₀ hP.le) hPu (hP0.pow n)) hk
  refine ⟨?_, ?_⟩
  · by_contra h
    rcases (not_lt.mp h).lt_or_eq with h' | h'
    · exact absurd h1 (not_lt.mpr (lamz_pow_strictMono hP hPu hP0 h').le)
    · rw [h'] at h1; exact lt_irrefl _ h1
  · by_contra h
    rcases (not_lt.mp h).lt_or_eq with h' | h'
    · exact absurd h2 (not_lt.mpr (lamz_pow_strictMono hP hPu hP0 h').le)
    · rw [h'] at h2; exact lt_irrefl _ h2

/-- **Index jump of a gain.** With `0 < ν ≤ δ ≤ 12ν`, `0 < δ ≤ 1`, `1 ≤ m, n` and
    `2 kδ ≤ 1`, if mode `k` gains in the triad `(k; m, n)` then `m² + n² < 576 k²`. -/
theorem gainer_index_jump {δ ν : K} {k m n : ℕ} (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hν : 0 < ν) (hν1 : ν ≤ δ) (hν2 : δ ≤ 12 * ν) (hm1 : 1 ≤ m) (hn1 : 1 ≤ n)
    (hk1 : 1 ≤ k) (hkδ : 2 * ((k : K) * δ) ≤ 1)
    (hδu : IsUnit δ) (hPu : IsUnit (1 + δ))
    (hk : 0 < roleCoeff (lamz (1 + δ) ((1 + δ) ^ k)) (lamz (1 + δ) ((1 + δ) ^ m))
      (lamz (1 + δ) ((1 + δ) ^ n))) :
    ((m : K) ^ 2 + (n : K) ^ 2) < 576 * (k : K) ^ 2 := by
  have hP : (1 : K) < 1 + δ := by linarith
  have hP1u : IsUnit (1 + δ - 1) := by simpa using hδu
  obtain ⟨hmk, hnk⟩ := gainer_top_index hP hP1u hPu hk
  have hmk' : (m : K) ≤ k := by exact_mod_cast hmk.le
  have hnk' : (n : K) ≤ k := by exact_mod_cast hnk.le
  have hm0 : (0 : K) ≤ m := Nat.cast_nonneg m
  have hn0 : (0 : K) ≤ n := Nat.cast_nonneg n
  have hmδ : 2 * ((m : K) * δ) ≤ 1 := by
    have := mul_le_mul_of_nonneg_right hmk' hδ.le; linarith
  have hnδ : 2 * ((n : K) * δ) ≤ 1 := by
    have := mul_le_mul_of_nonneg_right hnk' hδ.le; linarith
  obtain ⟨-, hku⟩ := nu_lam_window_bounds k hδ hδ1 hν1 hν2 hk1 hkδ hδu (hPu.pow k)
  obtain ⟨hml, -⟩ := nu_lam_window_bounds m hδ hδ1 hν1 hν2 hm1 hmδ hδu (hPu.pow m)
  obtain ⟨hnl, -⟩ := nu_lam_window_bounds n hδ hδ1 hν1 hν2 hn1 hnδ hδu (hPu.pow n)
  unfold roleCoeff at hk
  have hgain : ν * lamz (1 + δ) ((1 + δ) ^ m) + ν * lamz (1 + δ) ((1 + δ) ^ n)
      < ν * lamz (1 + δ) ((1 + δ) ^ k) := by nlinarith
  have h1 : ((m : K) ^ 2 + (n : K) ^ 2) * δ < (576 * (k : K) ^ 2) * δ := by
    have := add_le_add hml hnl
    linarith [show ((m : K) ^ 2 + (n : K) ^ 2) * δ = (m : K) ^ 2 * δ + (n : K) ^ 2 * δ by ring,
      show (576 * (k : K) ^ 2) * δ = 24 * (24 * ((k : K) ^ 2 * δ)) by ring]
  exact lt_of_mul_lt_mul_right h1 hδ.le

end QOU.FluidDynamics.EigenvalueCut
