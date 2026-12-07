import QOU.Core.DiracPowerExpansion
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.RingTheory.Ideal.Span

/-!
# Filtered locality of the categorical Dirac operator

Pure algebra; no measured value. Owner, 2026-12-07: "the categorical Dirac operator in qou is a
graded operator with one part raising degree. Accounting for the twist / involution", and
"locality is only up to observational amount … a filtered locality … this avoids having to know
global state while being able to do local observation and compute up to the precision you want."

The corpus operator (`def:categorical-dirac-operator`, `QOU.DiracPowerExpansion.twoTerm`) is
`𝒟 = q⁻¹ X + ħ_q Y` with `X = ∇` (raises degree), `Y = ι_ξ∇` (preserves degree) and
`ħ_q = 1 − q⁻¹`. The two weights sum to `1` (`weights_sum_one`): the operator sits exactly on
the boundary between gain and loss. That is what makes both readings below exact.

**ħ-adic reading (generic ring).** `𝒟 = X + ħ • (Y − X)` (`dirac_eq_jet`). For any `Z`,
`(X + ħ • Z)ⁿ = Σⱼ ħʲ • W(n, j)` where `W(n, j)` is the sum of the words of length `n` with
exactly `j` letters `Z` (`jet_pow`). Hence `(X + ħZ)ⁿ` is determined modulo `ħᵏ` by the words
with fewer than `k` letters `Z` (`jet_truncation`): the order-`k` jet sees only words with
fewer than `k` departures from the pure raising word. The bar involution `q ↦ q⁻¹` sends `ħ_q`
to `ħ_{q⁻¹} = 1 − q = −q · ħ_q` (`hbar_bar`), a unit multiple, so the ideal `(ħ)` and the whole
filtration are twist invariant (`hbar_ideal_bar`).

**Fixed-`q` reading (`ℝ`, `0 ≤ ρ = q⁻¹ < 1`).** Read a word until its first preserving step
(the observation `ι_ξ`). The word `Xʳ Y` carries weight `ρʳ · ħ`, and these weights sum to
exactly `1` (the massive-chain Green function `q^{−|x|}/h`, normalised). Words that reach degree
`< R` before the observation carry mass `1 − ρᴿ` (`observation_mass`); the rest carry exactly
`ρᴿ`. So for any observable bounded by `C` per word (for the level-`k` tower, `C` is the level-`k`
bound), the full sum over any system size `M` is within `C ρᴺ` of the radius-`N` partial sum
(`tail_bound`), and for every `ε > 0` there is a radius `N`, independent of `M`, that achieves
`< ε` (`local_computability`). The radius is `N_ε = ⌈log_q (C/ε)⌉`.

Status. Algebra of the operator and of geometric weights only. Identifying the summands of the
mass tower with these word weights is not done here.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.FilteredLocality

open Finset QOU.DiracPowerExpansion

section Jet

variable {R M : Type*} [CommRing R] [Ring M] [Algebra R M]

/-- `words X Z n j`: the sum of the words of length `n` in `X`, `Z` with exactly `j` letters
`Z`, built by the first letter. -/
def words (X Z : M) : ℕ → ℕ → M
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, 0 => X * words X Z n 0
  | n + 1, j + 1 => X * words X Z n (j + 1) + Z * words X Z n j

theorem words_eq_zero (X Z : M) : ∀ n j, n < j → words X Z n j = 0
  | 0, 0, h => absurd h (lt_irrefl 0)
  | 0, _ + 1, _ => rfl
  | _ + 1, 0, h => absurd h (Nat.not_lt_zero _)
  | n + 1, j + 1, h => by
      simp only [words, words_eq_zero X Z n (j + 1) (by omega),
        words_eq_zero X Z n j (by omega), mul_zero, add_zero]

/-- The Dirac operator is the raising operator plus `ħ` times a departure. -/
theorem dirac_eq_jet (h : R) (X Y : M) : twoTerm (1 - h) h X Y = X + h • (Y - X) := by
  unfold twoTerm
  rw [sub_smul, one_smul, smul_sub]
  abel

/-- The word expansion of a power, graded by the number of departures. -/
theorem jet_pow (h : R) (X Z : M) (n : ℕ) :
    (X + h • Z) ^ n = ∑ j ∈ range (n + 1), h ^ j • words X Z n j := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    have e1 : ∑ j ∈ range (n + 1 + 1), h ^ j • (X * words X Z n j)
        = ∑ j ∈ range (n + 1), h ^ j • (X * words X Z n j) := by
      rw [sum_range_succ, words_eq_zero X Z n (n + 1) (Nat.lt_succ_self n), mul_zero,
        smul_zero, add_zero]
    have e2 : ∑ j ∈ range (n + 1), X * (h ^ j • words X Z n j)
        = ∑ j ∈ range (n + 1), h ^ (j + 1) • (X * words X Z n (j + 1))
          + h ^ 0 • (X * words X Z n 0) :=
      calc ∑ j ∈ range (n + 1), X * (h ^ j • words X Z n j)
          = ∑ j ∈ range (n + 1), h ^ j • (X * words X Z n j) :=
            sum_congr rfl fun j _ => mul_smul_comm _ _ _
        _ = ∑ j ∈ range (n + 1 + 1), h ^ j • (X * words X Z n j) := e1.symm
        _ = _ := sum_range_succ' (fun j => h ^ j • (X * words X Z n j)) (n + 1)
    have e3 : ∑ j ∈ range (n + 1), (h • Z) * (h ^ j • words X Z n j)
        = ∑ j ∈ range (n + 1), h ^ (j + 1) • (Z * words X Z n j) :=
      sum_congr rfl fun j _ => by rw [smul_mul_assoc, mul_smul_comm, smul_smul, pow_succ']
    rw [pow_succ', ih, add_mul, mul_sum, mul_sum, e2, e3,
      sum_range_succ' (fun j => h ^ j • words X Z (n + 1) j)]
    simp only [words, smul_add, sum_add_distrib]
    abel

/-- **ħ-adic locality.** Modulo `ħᵏ`, the `n`-th power is the sum over words with fewer than `k`
departures; the remainder is `ħᵏ` times an explicit element. -/
theorem jet_truncation (h : R) (X Z : M) (n k : ℕ) (hk : k ≤ n + 1) :
    (X + h • Z) ^ n - ∑ j ∈ range k, h ^ j • words X Z n j
      = h ^ k • ∑ j ∈ Ico k (n + 1), h ^ (j - k) • words X Z n j := by
  rw [jet_pow, ← sum_range_add_sum_Ico _ hk, add_sub_cancel_left, smul_sum]
  refine sum_congr rfl fun j hj => ?_
  rw [smul_smul, ← pow_add, Nat.add_sub_cancel' (mem_Ico.1 hj).1]

/-- The bar involution sends `ħ_q = 1 − q⁻¹` to `ħ_{q⁻¹} = 1 − q = −q · ħ_q`. -/
theorem hbar_bar (q : Rˣ) : (1 - (q : R)) = -(q : R) * (1 - ((q⁻¹ : Rˣ) : R)) := by
  have := Units.mul_inv q
  linear_combination (-1 : R) * this

/-- **Twist invariance of the filtration.** `(ħ_{q⁻¹}) = (ħ_q)` as ideals. -/
theorem hbar_ideal_bar (q : Rˣ) :
    Ideal.span {1 - (q : R)} = Ideal.span {1 - ((q⁻¹ : Rˣ) : R)} := by
  rw [hbar_bar, ← Units.val_neg, Ideal.span_singleton_mul_left_unit (-q).isUnit]

end Jet

section FixedQ

/-- Words that reach degree `< N` before the first observation carry mass `1 − ρᴺ`. -/
theorem observation_mass {R : Type*} [CommRing R] (ρ : R) (N : ℕ) :
    ∑ r ∈ range N, (1 - ρ) * ρ ^ r = 1 - ρ ^ N := by
  rw [← mul_sum, mul_neg_geom_sum]

/-- **Tail bound.** For an observable bounded by `C` per word, the radius-`N` partial sum is within
`C ρᴺ` of the sum at any larger size `M`. -/
theorem tail_bound (ρ : ℝ) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) (c : ℕ → ℝ) (C : ℝ)
    (hc : ∀ r, |c r| ≤ C) (N M : ℕ) (hNM : N ≤ M) :
    |∑ r ∈ range M, (1 - ρ) * ρ ^ r * c r - ∑ r ∈ range N, (1 - ρ) * ρ ^ r * c r|
      ≤ C * ρ ^ N := by
  have hw : ∀ r, 0 ≤ (1 - ρ) * ρ ^ r := fun r => mul_nonneg (by linarith) (pow_nonneg h0 r)
  have hmass : ∑ r ∈ Ico N M, (1 - ρ) * ρ ^ r = ρ ^ N - ρ ^ M := by
    rw [sum_Ico_eq_sub _ hNM, observation_mass, observation_mass]
    ring
  have hC : 0 ≤ C := (abs_nonneg _).trans (hc 0)
  rw [← sum_Ico_eq_sub _ hNM]
  calc |∑ r ∈ Ico N M, (1 - ρ) * ρ ^ r * c r|
      ≤ ∑ r ∈ Ico N M, |(1 - ρ) * ρ ^ r * c r| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ r ∈ Ico N M, (1 - ρ) * ρ ^ r * C := by
        refine sum_le_sum fun r _ => ?_
        rw [abs_mul, abs_of_nonneg (hw r)]
        exact mul_le_mul_of_nonneg_left (hc r) (hw r)
    _ = C * (ρ ^ N - ρ ^ M) := by rw [← sum_mul, hmass, mul_comm]
    _ ≤ C * ρ ^ N := by
        have := pow_nonneg h0 M
        nlinarith

/-- **Local computability to precision `ε`.** There is a radius `N`, independent of the system
size `M`, such that the radius-`N` partial sum is within `ε` of the size-`M` sum. -/
theorem local_computability (ρ : ℝ) (h0 : 0 ≤ ρ) (h1 : ρ < 1) (c : ℕ → ℝ) (C : ℝ)
    (hc : ∀ r, |c r| ≤ C) (ε : ℝ) (hε : 0 < ε) :
    ∃ N, ∀ M, N ≤ M →
      |∑ r ∈ range M, (1 - ρ) * ρ ^ r * c r - ∑ r ∈ range N, (1 - ρ) * ρ ^ r * c r| < ε := by
  have hC : 0 ≤ C := (abs_nonneg _).trans (hc 0)
  obtain ⟨N, hN⟩ : ∃ N, C * ρ ^ N < ε := by
    rcases hC.eq_or_lt with hC0 | hCpos
    · exact ⟨0, by rw [← hC0, zero_mul]; exact hε⟩
    · obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (div_pos hε hCpos) h1
      exact ⟨N, by rwa [lt_div_iff₀' hCpos] at hN⟩
  exact ⟨N, fun M hM => (tail_bound ρ h0 h1.le c C hc N M hM).trans_lt hN⟩

end FixedQ

end QOU.MassTheory.MTower.FilteredLocality
