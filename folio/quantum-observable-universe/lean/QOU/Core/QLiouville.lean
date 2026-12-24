/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Polynomial.Degree.Definitions
import Mathlib.Tactic.Linarith

/-!
# q-Liouville: lacunary q-series are not rational, over any commutative ring

The function-field Liouville theorem, in the variable `q` (the deformation parameter).
A power series in `q` whose support has unboundedly long gaps after infinitely many of its
`1`-coefficients is not a ratio `P / Q` of polynomials with `Q ≠ 0`. Over `ℚ(q)` this is the
product formula on `ℙ¹`: a rational function's coefficient sequence obeys a linear recurrence
of order `deg Q` beyond `deg P`, and a gap longer than `deg Q` breaks it. No absolute value,
no limit and no real place are used, so the statement holds over every commutative ring `R`
(including `ℤ/2^N`, `𝔽_{p₁}`, `ℤ_{p₁}`).

Corollary (`exponentSeries`): for a strictly increasing exponent sequence `e` with gaps
`e (n+1) - e n → ∞` (for example `e n = (n+1)!`) and a selector `f : ℕ → Prop`, the series
`X_f = Σ_{f n} q^{e n}` is a polynomial when `{n | f n}` is finite and is not rational when it
is infinite. With `f n` = "the n-th candidate of a decision procedure changes", this is the
q-analogue of the P vs NP and RH dichotomies: a stationary tower gives a polynomial, a tower
that never stabilises gives a series that is not rational. The real-number Liouville version
(`Σ 10^{-n!}`) is its realisation at the real place and lives in
`QOU/Transcendental/Bridges/Liouville/`.

Notation: `q` is the deformation parameter; rationals are written `m / n`; primes are
`p₁, p₂` (owner, 2026-12-04).
-/

namespace QOU.Core.QLiouville

open Polynomial PowerSeries

variable {R : Type*} [CommRing R]

/-- `X` has a gap of length `> d` after a `1` at `a`. -/
def GapAfter (X : PowerSeries R) (a d : ℕ) : Prop :=
  PowerSeries.coeff a X = 1 ∧ ∀ m, a < m → m ≤ a + d → PowerSeries.coeff m X = 0

/-- Lacunary: arbitrarily late `1`s followed by arbitrarily long gaps. -/
def Lacunary (X : PowerSeries R) : Prop :=
  ∀ N d : ℕ, ∃ a, N ≤ a ∧ GapAfter X a d

/-- The recurrence step: if `Q · X = P` and `X` has a gap longer than `deg Q` after a `1` at `a`,
then the coefficient of `q^(a + deg Q)` in `P` is the leading coefficient of `Q`. -/
theorem coeff_mul_at_gap (Q : R[X]) (X : PowerSeries R) {a : ℕ}
    (h : GapAfter X a Q.natDegree) :
    PowerSeries.coeff (a + Q.natDegree) ((Q : PowerSeries R) * X) = Q.leadingCoeff := by
  classical
  rw [PowerSeries.coeff_mul]
  rw [Finset.sum_eq_single (Q.natDegree, a)]
  · rw [Polynomial.coeff_coe, h.1, mul_one]; rfl
  · rintro ⟨i, j⟩ hij hne
    rw [Finset.mem_antidiagonal] at hij
    simp only at hij
    rw [Polynomial.coeff_coe]
    rcases lt_trichotomy i Q.natDegree with hi | hi | hi
    · rw [h.2 j (by omega) (by omega), mul_zero]
    · exact absurd (Prod.ext hi (by omega)) hne
    · rw [Polynomial.coeff_eq_zero_of_natDegree_lt hi, zero_mul]
  · intro hn
    simp [Finset.mem_antidiagonal, add_comm] at hn

/-- **q-Liouville over a commutative ring.** A lacunary q-series is not `P / Q` with `Q ≠ 0`. -/
theorem not_rational_of_lacunary {X : PowerSeries R} (hX : Lacunary X)
    (P Q : R[X]) (hQ : Q ≠ 0) : (Q : PowerSeries R) * X ≠ (P : PowerSeries R) := by
  intro hPQ
  obtain ⟨a, ha, hgap⟩ := hX (P.natDegree + 1) Q.natDegree
  have h1 := coeff_mul_at_gap Q X hgap
  rw [hPQ, Polynomial.coeff_coe,
    Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)] at h1
  exact hQ (Polynomial.leadingCoeff_eq_zero.mp h1.symm)

section exponent

open Classical in
/-- `X_f = Σ_{f n} q^{e n}`. -/
noncomputable def exponentSeries (e : ℕ → ℕ) (f : ℕ → Prop) : PowerSeries R :=
  PowerSeries.mk fun m => if ∃ n, f n ∧ e n = m then 1 else 0

open Classical in
theorem coeff_exponentSeries (e : ℕ → ℕ) (f : ℕ → Prop) (m : ℕ) :
    PowerSeries.coeff m (exponentSeries (R := R) e f) = if ∃ n, f n ∧ e n = m then 1 else 0 := by
  simp [exponentSeries]

/-- Infinitely many selected exponents with gaps tending to infinity give a lacunary series. -/
theorem lacunary_exponentSeries {e : ℕ → ℕ} (he : StrictMono e)
    (hgap : ∀ d, ∃ N, ∀ n, N ≤ n → e n + d < e (n + 1))
    {f : ℕ → Prop} (hf : ∀ N, ∃ n, N ≤ n ∧ f n) :
    Lacunary (exponentSeries (R := R) e f) := by
  classical
  intro N d
  obtain ⟨M, hM⟩ := hgap d
  obtain ⟨n, hn, hfn⟩ := hf (N + M)
  refine ⟨e n, le_trans (by omega : N ≤ n) (he.le_apply), ?_, ?_⟩
  · rw [coeff_exponentSeries, if_pos ⟨n, hfn, rfl⟩]
  · intro m hm1 hm2
    rw [coeff_exponentSeries, if_neg]
    rintro ⟨k, -, rfl⟩
    rcases lt_or_ge k (n + 1) with hk | hk
    · have : e k ≤ e n := he.monotone (by omega)
      omega
    · have h1 : e (n + 1) ≤ e k := he.monotone hk
      have h2 := hM n (by omega)
      omega

/-- **The q-dichotomy.** If the selector fires infinitely often, `X_f` is not rational. -/
theorem exponentSeries_not_rational {e : ℕ → ℕ} (he : StrictMono e)
    (hgap : ∀ d, ∃ N, ∀ n, N ≤ n → e n + d < e (n + 1))
    {f : ℕ → Prop} (hf : ∀ N, ∃ n, N ≤ n ∧ f n) (P Q : R[X]) (hQ : Q ≠ 0) :
    (Q : PowerSeries R) * exponentSeries e f ≠ (P : PowerSeries R) :=
  not_rational_of_lacunary (lacunary_exponentSeries he hgap hf) P Q hQ

/-- **The other side.** If the selector fires only finitely often, `X_f` is a polynomial. -/
theorem exponentSeries_polynomial {e : ℕ → ℕ} (he : StrictMono e)
    {f : ℕ → Prop} (hf : ∃ N, ∀ n, N ≤ n → ¬ f n) :
    ∃ P : R[X], (P : PowerSeries R) = exponentSeries e f := by
  classical
  obtain ⟨N, hN⟩ := hf
  refine ⟨∑ n ∈ (Finset.range N).filter f, Polynomial.X ^ e n, ?_⟩
  ext m
  rw [Polynomial.coeff_coe, coeff_exponentSeries, Polynomial.finset_sum_coeff]
  simp only [Polynomial.coeff_X_pow]
  by_cases hm : ∃ n, f n ∧ e n = m
  · obtain ⟨n, hfn, rfl⟩ := hm
    have hnN : n < N := by
      by_contra h; exact hN n (by omega) hfn
    rw [if_pos ⟨n, hfn, rfl⟩, Finset.sum_eq_single n]
    · simp
    · intro b _ hb; rw [if_neg]; intro h; exact hb (he.injective h.symm)
    · intro h; simp_all
  · rw [if_neg hm, Finset.sum_eq_zero]
    intro b hb
    rw [Finset.mem_filter] at hb
    rw [if_neg]; rintro rfl; exact hm ⟨b, hb.2, rfl⟩

end exponent

end QOU.Core.QLiouville
