import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
import QOU.MassTheory.BondRecurrence

/-!
# Odd bonded pairs eventually fail confinement

A pair character `χ_m` (the trace of `P·Bᵐ` in one block, `B` the bond word) satisfies the bond
recurrence `χ_{m+3} = −(1+x)χ_{m+2} + (1+x)χ_{m+1} + χ_m` once `BondCubic x B` holds
(`QOU.Mass.BondRecurrence.bond_trace_recurrence`; on the `H₆` pair blocks `BondCubic` is
`QOU.Mass.BondCubicTL6`). The characteristic roots are `1`, `μ`, `ν` with `μ < −1 < ν < 0`.

This file proves, for any real sequence `t` with the recurrence:

* the three modes: `t(k+2) − (1+ν)t(k+1) + νt(k) = μᵏ·(…)₀`, and likewise for `ν` and `1`
  (`muMode_eq`, `nuMode_eq`, `oneMode_eq`);
* the closed form `t k = a + b μᵏ + c νᵏ` (`closed_form`);
* if `b < 0`, then `t k < 0` for every large even `k` (`eventually_neg_even`).

Then the `(4,2)` block. With `t k = χ_{k+1}` and the initial values `χ₁, χ₂, χ₃` of the `(4,2)`
character of the pair `(3,3,m)` as polynomials in `x`, the `μ`-coefficient is negative at every
`x > 0` (`pair42_muMode_neg`), so `χ_m < 0` for every large odd `m`: the odd pairs eventually leave
the confined set, at every `x > 0` (`odd_pairs_fail`).

What is not in Lean: the three initial polynomials. They are the exact Laurent interpolation of
`computations/probes/nucleon_pair_edge_exact_probe.py` (integer coefficients, recovered exactly),
entered here as hypotheses `h1 h2 h3`. Nothing numerical enters the proofs.
-/

namespace QOU.Mass.PairOddFails

/-- The bond recurrence for a real sequence. -/
def BondRec (x : ℝ) (t : ℕ → ℝ) : Prop :=
  ∀ k, t (k + 3) = -(1 + x) * t (k + 2) + (1 + x) * t (k + 1) + t k

/-- Characters of `P·B^(k+1)` satisfy `BondRec` whenever `B` satisfies the bond cubic. -/
theorem bondRec_of_cubic {A : Type*} [Ring A] [Algebra ℝ A] {x : ℝ} {B : A}
    (hB : QOU.Mass.BondRecurrence.BondCubic x B) (φ : A →ₗ[ℝ] ℝ) (P : A) :
    BondRec x (fun k => φ (P * B ^ (k + 1))) := fun k =>
  QOU.Mass.BondRecurrence.bond_trace_recurrence hB φ P (k + 1)

variable {x μ ν : ℝ} {t : ℕ → ℝ}

/-- The `μ`-mode: removing the roots `1` and `ν`. -/
def muMode (ν : ℝ) (t : ℕ → ℝ) (k : ℕ) : ℝ := t (k + 2) - (1 + ν) * t (k + 1) + ν * t k

/-- The `ν`-mode: removing the roots `1` and `μ`. -/
def nuMode (μ : ℝ) (t : ℕ → ℝ) (k : ℕ) : ℝ := t (k + 2) - (1 + μ) * t (k + 1) + μ * t k

/-- The `1`-mode: removing the roots `μ` and `ν`. -/
def oneMode (μ ν : ℝ) (t : ℕ → ℝ) (k : ℕ) : ℝ :=
  t (k + 2) - (μ + ν) * t (k + 1) + μ * ν * t k

theorem muMode_succ (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    muMode ν t (k + 1) = μ * muMode ν t k := by
  simp only [muMode]
  linear_combination ht k + (t (k + 1) - t (k + 2)) * hs + (t (k + 1) - t k) * hp

theorem nuMode_succ (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    nuMode μ t (k + 1) = ν * nuMode μ t k := by
  simp only [nuMode]
  linear_combination ht k + (t (k + 1) - t (k + 2)) * hs + (t (k + 1) - t k) * hp

theorem oneMode_succ (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    oneMode μ ν t (k + 1) = oneMode μ ν t k := by
  simp only [oneMode]
  linear_combination ht k + (t (k + 1) - t (k + 2)) * hs + (t (k + 1) - t k) * hp

theorem muMode_eq (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    muMode ν t k = μ ^ k * muMode ν t 0 := by
  induction k with
  | zero => simp
  | succ k ih => rw [muMode_succ hs hp ht, ih, pow_succ]; ring

theorem nuMode_eq (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    nuMode μ t k = ν ^ k * nuMode μ t 0 := by
  induction k with
  | zero => simp
  | succ k ih => rw [nuMode_succ hs hp ht, ih, pow_succ]; ring

theorem oneMode_eq (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    oneMode μ ν t k = oneMode μ ν t 0 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [oneMode_succ hs hp ht, ih]

/-- **Closed form**: `t k = a + b μᵏ + c νᵏ`. -/
theorem closed_form (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t)
    (h1μ : μ ≠ 1) (h1ν : ν ≠ 1) (hμν : μ ≠ ν) (k : ℕ) :
    t k = oneMode μ ν t 0 / ((1 - μ) * (1 - ν)) +
      muMode ν t 0 / ((μ - 1) * (μ - ν)) * μ ^ k +
      nuMode μ t 0 / ((ν - 1) * (ν - μ)) * ν ^ k := by
  have a : (1 - μ) ≠ 0 := sub_ne_zero.mpr (Ne.symm h1μ)
  have b : (1 - ν) ≠ 0 := sub_ne_zero.mpr (Ne.symm h1ν)
  have c : (μ - 1) ≠ 0 := sub_ne_zero.mpr h1μ
  have d : (ν - 1) ≠ 0 := sub_ne_zero.mpr h1ν
  have e : (μ - ν) ≠ 0 := sub_ne_zero.mpr hμν
  have f : (ν - μ) ≠ 0 := sub_ne_zero.mpr (Ne.symm hμν)
  have pf : t k = oneMode μ ν t k / ((1 - μ) * (1 - ν)) + muMode ν t k / ((μ - 1) * (μ - ν)) +
      nuMode μ t k / ((ν - 1) * (ν - μ)) := by
    simp only [oneMode, muMode, nuMode]
    field_simp
    ring
  rw [pf, oneMode_eq hs hp ht k, muMode_eq hs hp ht k, nuMode_eq hs hp ht k]
  ring

/-- **Eventual sign**: with `μ < −1`, `|ν| ≤ 1` and `b < 0`, `a + b μᵏ + c νᵏ < 0` for every large
even `k`. -/
theorem eventually_neg_even (a b c : ℝ) (hμ : μ < -1) (hν : |ν| ≤ 1) (hb : b < 0) :
    ∃ K : ℕ, ∀ k ≥ K, Even k → a + b * μ ^ k + c * ν ^ k < 0 := by
  have hμ1 : 1 < |μ| := by rw [abs_of_neg (by linarith)]; linarith
  obtain ⟨K, hK⟩ := pow_unbounded_of_one_lt ((|a| + |c|) / (-b)) hμ1
  refine ⟨K, fun k hk he => ?_⟩
  have hpow : |μ| ^ K ≤ |μ| ^ k := pow_le_pow_right₀ hμ1.le hk
  have hev : μ ^ k = |μ| ^ k := (he.pow_abs μ).symm
  have hνk : |c * ν ^ k| ≤ |c| := by
    rw [abs_mul, abs_pow]
    exact mul_le_of_le_one_right (abs_nonneg c) (pow_le_one₀ (abs_nonneg ν) hν)
  have hbig : |a| + |c| < -b * |μ| ^ k := by
    have := (div_lt_iff₀ (by linarith : (0 : ℝ) < -b)).mp hK
    nlinarith
  rw [hev]
  have := le_abs_self a
  have := le_abs_self (c * ν ^ k)
  nlinarith

/-! ### The `(4,2)` block of the pair `(3,3,m)` -/

/-- `χ₁, χ₂, χ₃` of the `(4,2)` block, polynomials in `x` (exact interpolation, see module doc). -/
def chi42_1 {R : Type*} [CommRing R] (x : R) : R :=
  -x ^ 4 - 6 * x ^ 3 - 8 * x ^ 2 - 2 * x + 1

def chi42_2 {R : Type*} [CommRing R] (x : R) : R :=
  x ^ 7 + 8 * x ^ 6 + 20 * x ^ 5 + 15 * x ^ 4 - 10 * x ^ 3 - 12 * x ^ 2 + 8 * x + 9

def chi42_3 {R : Type*} [CommRing R] (x : R) : R :=
  -x ^ 8 - 9 * x ^ 7 - 27 * x ^ 6 - 30 * x ^ 5 - 3 * x ^ 4 + 2 * x ^ 3 - 24 * x ^ 2 - 18 * x + 1

/-- The `μ`-mode of the `(4,2)` pair character is negative at every `x > 0`. -/
theorem pair42_muMode_neg {x ν : ℝ} (hx : 0 < x)
    (hν : ν = (-(2 + x) + Real.sqrt (x * (x + 4))) / 2) :
    chi42_3 x - (1 + ν) * chi42_2 x + ν * chi42_1 x < 0 := by
  set r := Real.sqrt (x * (x + 4)) with hrdef
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have h2 := pow_pos hx 2
  have h3 := pow_pos hx 3
  have h4 := pow_pos hx 4
  have h5 := pow_pos hx 5
  have h6 := pow_pos hx 6
  have h7 := pow_pos hx 7
  have hP : 0 < x ^ 7 + 10 * x ^ 6 + 34 * x ^ 5 + 44 * x ^ 4 + 8 * x ^ 3 - 12 * x ^ 2 +
      22 * x + 24 := by
    nlinarith [mul_pos hx (sq_pos_of_pos hx), sq_nonneg (x - 3 / 4)]
  have hQ : 0 < x ^ 7 + 8 * x ^ 6 + 20 * x ^ 5 + 16 * x ^ 4 - 4 * x ^ 3 - 4 * x ^ 2 +
      10 * x + 8 := by
    nlinarith [sq_nonneg (x ^ 2 - 1 / 2), sq_nonneg (x - 1 / 2), sq_nonneg (4 * x ^ 2 - x)]
  have key : chi42_3 x - (1 + ν) * chi42_2 x + ν * chi42_1 x =
      -x * (x ^ 7 + 10 * x ^ 6 + 34 * x ^ 5 + 44 * x ^ 4 + 8 * x ^ 3 - 12 * x ^ 2 +
        22 * x + 24) / 2 -
      (x ^ 7 + 8 * x ^ 6 + 20 * x ^ 5 + 16 * x ^ 4 - 4 * x ^ 3 - 4 * x ^ 2 + 10 * x + 8) / 2 *
        r := by
    rw [hν]; simp only [chi42_1, chi42_2, chi42_3]; ring
  rw [key]
  nlinarith [mul_nonneg hQ.le hr, mul_pos hx hP]

/-- **Odd pairs eventually fail.** At every `x > 0`, any sequence with the bond recurrence and the
`(4,2)` initial values `t 0 = χ₁, t 1 = χ₂, t 2 = χ₃` is negative at every large even `k`, that is
`χ_m < 0` for every large odd `m = k + 1`. -/
theorem odd_pairs_fail {x : ℝ} (hx : 0 < x) {t : ℕ → ℝ} (ht : BondRec x t)
    (h1 : t 0 = chi42_1 x) (h2 : t 1 = chi42_2 x) (h3 : t 2 = chi42_3 x) :
    ∃ K : ℕ, ∀ k ≥ K, Even k → t k < 0 := by
  obtain ⟨hμr, hνr, hp, hμ, hν1, hν0⟩ := QOU.Mass.BondRecurrence.bond_roots hx
  set r := Real.sqrt (x * (x + 4)) with hr
  set μ := (-(2 + x) - r) / 2 with hμdef
  set ν := (-(2 + x) + r) / 2 with hνdef
  have hs : μ + ν = -(2 + x) := by simp only [hμdef, hνdef]; ring
  have hd : muMode ν t 0 < 0 := by
    simp only [muMode, h1, h2, h3]
    exact pair42_muMode_neg hx hνdef
  have hden : 0 < (μ - 1) * (μ - ν) := mul_pos_of_neg_of_neg (by linarith) (by linarith)
  have hb : muMode ν t 0 / ((μ - 1) * (μ - ν)) < 0 := div_neg_of_neg_of_pos hd hden
  have hνabs : |ν| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
  obtain ⟨K, hK⟩ := eventually_neg_even (oneMode μ ν t 0 / ((1 - μ) * (1 - ν)))
    (muMode ν t 0 / ((μ - 1) * (μ - ν))) (nuMode μ t 0 / ((ν - 1) * (ν - μ))) hμ hνabs hb
  refine ⟨K, fun k hk he => ?_⟩
  rw [closed_form hs hp ht (by linarith) (by linarith) (by linarith) k]
  exact hK k hk he

end QOU.Mass.PairOddFails
