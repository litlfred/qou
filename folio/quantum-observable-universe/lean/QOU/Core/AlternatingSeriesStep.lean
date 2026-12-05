import QOU.Core.ArchimedeanStep
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.RingTheory.Ideal.Span
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# QOU.Core.AlternatingSeriesStep — period cuts from alternating series

Bean `qou-tnz2` (conjectures on cuts; owner's tap 2026-12-04 21:01Z, "Adopt all
families as drafted"). The volume periods `8G` (Borromean) and `2 Cl₂(π/3)`
(figure-eight) are alternating series with rational terms, so each is an
`AdelicStep` with **no analysis at all**:

* finite places: the `X`-adic tower `Σ_{k<n} (−1)ᵏ aₖ Xᵏ` over `ℚ[X]`;
* real place: evaluation at `X = 1`, tail rate `aₙ` (Leibniz's bound, proved
  here over `ℚ` by induction).

Instances:
* `catalanStep`: `aₖ = 1/(2k+1)²`, so the cut is Catalan's `G`;
* `clausenThirdStep`: `aₖ = 1/(3k+1)² + 1/(3k+2)²`, so the cut is
  `S = Σ_{n≥1} ψ(n)/n²` with `ψ = (1, 1, 0, −1, −1, 0)` of period 6, and
  `Cl₂(π/3) = (√3/2)·S`.

The naming bridges (`Bridges/Periods/Catalan.lean`,
`Bridges/Periods/ClausenPiThird.lean`) identify these cuts with the repo's
`catalanConstant` and `clausenPiThird`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.AlternatingSeriesStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep Polynomial Finset

/-! ## Leibniz's bound over `ℚ` -/

/-- The shifted alternating partial sum `S(n, j) = Σ_{i<j} (−1)ⁱ a_{n+i}`. -/
def shiftSum (a : ℕ → ℚ) (n j : ℕ) : ℚ := ∑ i ∈ range j, (-1 : ℚ) ^ i * a (n + i)

/-- **Leibniz.** For nonnegative antitone `a`, every shifted alternating partial
sum lies in `[0, aₙ]`. -/
theorem shiftSum_mem (a : ℕ → ℚ) (h0 : ∀ k, 0 ≤ a k) (ha : Antitone a) :
    ∀ j n, 0 ≤ shiftSum a n j ∧ shiftSum a n j ≤ a n := by
  intro j
  induction j with
  | zero => intro n; simp [shiftSum, h0 n]
  | succ j ih =>
    intro n
    have hrec : shiftSum a n (j + 1) = a n - shiftSum a (n + 1) j := by
      unfold shiftSum
      rw [sum_range_succ', pow_zero, one_mul, add_zero, sub_eq_add_neg, add_comm,
        ← sum_neg_distrib]
      congr 1
      refine sum_congr rfl fun i _ => ?_
      rw [pow_succ, show n + (i + 1) = n + 1 + i by omega]
      ring
    rw [hrec]
    obtain ⟨h1, h2⟩ := ih (n + 1)
    have h3 : a (n + 1) ≤ a n := ha (Nat.le_succ n)
    constructor <;> linarith

/-- The tail of an alternating series is bounded by its first term. -/
theorem abs_sum_Ico_le (a : ℕ → ℚ) (h0 : ∀ k, 0 ≤ a k) (ha : Antitone a) (n m : ℕ) : |∑ k ∈ Ico n m, (-1 : ℚ) ^ k * a k| ≤ a n := by
  have : ∑ k ∈ Ico n m, (-1 : ℚ) ^ k * a k = (-1 : ℚ) ^ n * shiftSum a n (m - n) := by
    rw [sum_Ico_eq_sum_range, shiftSum, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [pow_add]; ring
  rw [this, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
  obtain ⟨h1, h2⟩ := shiftSum_mem a h0 ha (m - n) n
  rw [abs_of_nonneg h1]
  exact h2

/-! ## The adelic step -/

/-- The `X`-adic ideals `(Xⁿ)`. -/
noncomputable def xIdeal (n : ℕ) : Ideal ℚ[X] := Ideal.span {X ^ n}

theorem xIdeal_anti : Antitone xIdeal := by
  intro n m hnm
  apply Ideal.span_le.mpr
  rintro _ rfl
  exact Ideal.mem_span_singleton.mpr (pow_dvd_pow X hnm)

/-- Stage `n` of the alternating tower: `Σ_{k<n} (−1)ᵏ aₖ Xᵏ`. -/
noncomputable def altPoly (a : ℕ → ℚ) (n : ℕ) : ℚ[X] :=
  ∑ k ∈ range n, C ((-1 : ℚ) ^ k * a k) * X ^ k

/-- **Finite places.** The alternating tower is an `X`-adic cut. -/
noncomputable def altTower (a : ℕ → ℚ) : AdicCut ℚ[X] where
  ideal := xIdeal
  ideal_anti := xIdeal_anti
  stage := altPoly a
  compat n := by
    rw [altPoly, altPoly, sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

theorem eval_altPoly (a : ℕ → ℚ) (n : ℕ) :
    (altPoly a n).eval 1 = ∑ k ∈ range n, (-1 : ℚ) ^ k * a k := by
  simp [altPoly, eval_finset_sum]

/-- **The adelic step** of an alternating series with nonnegative antitone terms
tending to `0`: evaluation at `1`, tail rate `aₙ`. -/
noncomputable def altStep (a : ℕ → ℚ) (h0 : ∀ k, 0 ≤ a k) (ha : Antitone a)
    (hsmall : ∀ ε : ℚ, 0 < ε → ∃ n, a n < ε) : AdelicStep ℚ[X] ℚ where
  tower := altTower a
  real := evalRingHom 1
  rate := a
  tail n m hnm := by
    show |(altPoly a m).eval 1 - (altPoly a n).eval 1| ≤ a n
    rw [eval_altPoly, eval_altPoly, ← sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
    exact abs_sum_Ico_le a h0 ha n m
  rate_small := hsmall

theorem altStep_realStage (a : ℕ → ℚ) (h0 : ∀ k, 0 ≤ a k) (ha : Antitone a)
    (hsmall : ∀ ε : ℚ, 0 < ε → ∃ n, a n < ε) (n : ℕ) :
    (altStep a h0 ha hsmall).realStage n = ∑ k ∈ range n, (-1 : ℚ) ^ k * a k :=
  eval_altPoly a n

/-- `1/(m+1)² < ε` eventually: the common rate for both instances. -/
theorem inv_sq_small {m : ℕ → ℕ} (hm : ∀ k, k ≤ m k) (ε : ℚ) (hε : 0 < ε) :
    ∃ n, 1 / ((m n : ℚ) + 1) ^ 2 < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨n, ?_⟩
  have h1 : (n : ℚ) ≤ m n := by exact_mod_cast hm n
  have h2 : (1 : ℚ) ≤ (m n : ℚ) + 1 := by have := Nat.cast_nonneg (α := ℚ) (m n); linarith
  have h3 : (m n : ℚ) + 1 ≤ ((m n : ℚ) + 1) ^ 2 := by nlinarith
  have h4 : 1 / ε < ((m n : ℚ) + 1) ^ 2 := by linarith
  rw [div_lt_iff₀ (by positivity)]
  rw [div_lt_iff₀ hε] at h4
  linarith

/-! ## Catalan's `G` -/

/-- Catalan terms `1/(2k+1)²`. -/
def catalanTerm (k : ℕ) : ℚ := 1 / (2 * (k : ℚ) + 1) ^ 2

theorem catalanTerm_nonneg (k : ℕ) : 0 ≤ catalanTerm k := by
  unfold catalanTerm; positivity

theorem catalanTerm_anti : Antitone catalanTerm := by
  intro i j hij
  unfold catalanTerm
  have : (i : ℚ) ≤ j := by exact_mod_cast hij
  apply one_div_le_one_div_of_le (by positivity)
  have : (0 : ℚ) ≤ i := Nat.cast_nonneg i
  nlinarith

theorem catalanTerm_small (ε : ℚ) (hε : 0 < ε) : ∃ n, catalanTerm n < ε := by
  obtain ⟨n, hn⟩ := inv_sq_small (m := fun k => 2 * k) (fun k => by dsimp only; omega) ε hε
  exact ⟨n, by simpa [catalanTerm, mul_comm] using hn⟩

/-- **Catalan's cut.** -/
noncomputable def catalanStep : AdelicStep ℚ[X] ℚ :=
  altStep catalanTerm catalanTerm_nonneg catalanTerm_anti catalanTerm_small

/-! ## The figure-eight period `S = (2/√3)·Cl₂(π/3)` -/

/-- Grouped figure-eight terms `1/(3k+1)² + 1/(3k+2)²`. -/
def clausenThirdTerm (k : ℕ) : ℚ := 1 / (3 * (k : ℚ) + 1) ^ 2 + 1 / (3 * (k : ℚ) + 2) ^ 2

theorem clausenThirdTerm_nonneg (k : ℕ) : 0 ≤ clausenThirdTerm k := by
  unfold clausenThirdTerm; positivity

theorem clausenThirdTerm_anti : Antitone clausenThirdTerm := by
  intro i j hij
  unfold clausenThirdTerm
  have : (i : ℚ) ≤ j := by exact_mod_cast hij
  have : (0 : ℚ) ≤ i := Nat.cast_nonneg i
  apply add_le_add
  · apply one_div_le_one_div_of_le (by positivity); nlinarith
  · apply one_div_le_one_div_of_le (by positivity); nlinarith

theorem clausenThirdTerm_small (ε : ℚ) (hε : 0 < ε) : ∃ n, clausenThirdTerm n < ε := by
  obtain ⟨n, hn⟩ := inv_sq_small (m := fun k => 3 * k) (fun k => by dsimp only; omega) (ε / 2)
    (half_pos hε)
  refine ⟨n, ?_⟩
  have hn' : 1 / (3 * (n : ℚ) + 1) ^ 2 < ε / 2 := by simpa using hn
  have : 1 / (3 * (n : ℚ) + 2) ^ 2 ≤ 1 / (3 * (n : ℚ) + 1) ^ 2 := by
    apply one_div_le_one_div_of_le (by positivity)
    have : (0 : ℚ) ≤ n := Nat.cast_nonneg n
    nlinarith
  unfold clausenThirdTerm
  linarith

/-- **The figure-eight cut** `S = Σ_{k} (−1)ᵏ (1/(3k+1)² + 1/(3k+2)²)`. -/
noncomputable def clausenThirdStep : AdelicStep ℚ[X] ℚ :=
  altStep clausenThirdTerm clausenThirdTerm_nonneg clausenThirdTerm_anti
    clausenThirdTerm_small

end QOU.Core.AlternatingSeriesStep
