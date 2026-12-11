import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# QOU.Transcendental.Bridges.Liouville.DigitTowerValue — the real place of a digit tower

Owner, 2026-12-04 (Carl): "if P=NP then some # is algebraic, if != then
transcendental"; "just formalize in lean over any comm ring R". Family
`Bridges/Liouville/` (encoding numbers), its own sub-KG with no governing
conjecture.

The algebraic half is `QOU.Core.DigitTower`, over any commutative ring. This
file is the one archimedean step: the digit tower at `t = 1/10` over `ℚ`, with
tail rate `2 · 10^{-(n+1)!}`, realised in `ℝ` by
`QOU.Transcendental.Realisation.CutRealisation.value`.

## Human-readable statements

For a digit sequence `d : ℕ → Bool`, let `liouvilleValue d = Σ_{n : d n} 10^{-n!}`
(the real value of the tower; `liouvilleValue`, with `tendsto_stage` saying the
stages converge to it in Mathlib's sense).

* If `d` is eventually zero, `liouvilleValue d` is rational
  (`exists_rat_eq_of_eventuallyZero`).
* If `d` is not eventually zero, `liouvilleValue d` is a Liouville number
  (`liouville_of_not_eventuallyZero`: for every `n` the rational stage
  `a/10^{N!}` with `N = n+1` satisfies `0 < |x − a/b| < 1/b^n`), hence
  transcendental over `ℤ` and over `ℚ` (Mathlib `Liouville.transcendental`),
  and `LiouvilleWith p x` for every real exponent `p`.
* **Dichotomy.** `IsAlgebraic ℚ (liouvilleValue d) ↔ EventuallyZero d`, and
  `Transcendental ℚ (liouvilleValue d) ↔ ¬ EventuallyZero d`
  (`isAlgebraic_iff_eventuallyZero`, `transcendental_iff_not_eventuallyZero`).
  Algebraic, rational, and "finitely many digits" coincide for these numbers.

Archimedean step: T2 liouvilleStep

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue

open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- The ratio `1/10`. -/
abbrev r : ℚ := 1 / 10

theorem r_pos : (0 : ℚ) < r := by norm_num
theorem r_le_one : r ≤ 1 := by norm_num

theorem stage_mono (d : ℕ → Bool) : Monotone (stage r d) := by
  refine monotone_nat_of_le_succ fun n => ?_
  rw [stage_succ]
  split_ifs
  · have : (0 : ℚ) ≤ r ^ (n + 1).factorial := pow_nonneg r_pos.le _
    linarith
  · simp

/-- `(n+1)! < (n+2)!`, as an exponent gap of at least one. -/
theorem factorial_succ_lt (n : ℕ) : (n + 1).factorial + 1 ≤ (n + 2).factorial := by
  have h1 : 1 ≤ (n + 1).factorial := Nat.one_le_iff_ne_zero.2 (Nat.factorial_ne_zero _)
  rw [Nat.factorial_succ (n + 1)]
  nlinarith

/-- The tail bound, in the form `s_m − s_n ≤ 2 rⁿ⁺¹! − 2 rᵐ⁺¹!`. -/
theorem stage_sub_le (d : ℕ → Bool) (n : ℕ) :
    ∀ m, n ≤ m → stage r d m - stage r d n ≤ 2 * r ^ (n + 1).factorial
      - 2 * r ^ (m + 1).factorial := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m hm ih =>
    have hgap : r ^ (m + 2).factorial ≤ r ^ (m + 1).factorial * r := by
      rw [← pow_succ]
      exact pow_le_pow_of_le_one r_pos.le r_le_one (factorial_succ_lt m)
    have hinc : (if d (m + 1) then r ^ (m + 1).factorial else 0) ≤ r ^ (m + 1).factorial := by
      split_ifs
      · exact le_rfl
      · exact pow_nonneg r_pos.le _
    rw [stage_succ]
    have hr : r = 1 / 10 := rfl
    have hp : 0 ≤ r ^ (m + 1).factorial := pow_nonneg r_pos.le _
    rw [hr] at hgap
    nlinarith

/-- **The archimedean step.** The digit tower at `t = 1/10`, realised in `ℚ`
with tail rate `2 · 10^{-(n+1)!}`. -/
def liouvilleStep (d : ℕ → Bool) : AdelicStep ℚ ℚ where
  tower := tower r d
  real := RingHom.id ℚ
  rate n := 2 * r ^ (n + 1).factorial
  tail n m hnm := by
    show |stage r d m - stage r d n| ≤ 2 * r ^ (n + 1).factorial
    rw [abs_le]
    have h1 := stage_sub_le d n m hnm
    have h2 := stage_mono d hnm
    have h3 : 0 ≤ r ^ (m + 1).factorial := pow_nonneg r_pos.le _
    have h4 : 0 ≤ r ^ (n + 1).factorial := pow_nonneg r_pos.le _
    constructor <;> linarith
  rate_small ε hε := by
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : r < 1)
    refine ⟨k, ?_⟩
    have : r ^ (k + 1).factorial ≤ r ^ k :=
      pow_le_pow_of_le_one r_pos.le r_le_one
        ((Nat.self_le_factorial (k + 1)).trans' (Nat.le_succ k))
    linarith

/-- The real number `Σ_{n : d n} 10^{-n!}`. -/
noncomputable def liouvilleValue (d : ℕ → Bool) : ℝ := value (liouvilleStep d)

theorem realStage_eq (d : ℕ → Bool) (n : ℕ) :
    (liouvilleStep d).realStage n = stage r d n := rfl

/-- The stages converge to the value in Mathlib's sense. -/
theorem tendsto_stage (d : ℕ → Bool) :
    Tendsto (fun n => ((stage r d n : ℚ) : ℝ)) atTop (nhds (liouvilleValue d)) :=
  tendsto_realise (liouvilleStep d)

/-- **Finitely many digits: rational.** -/
theorem exists_rat_eq_of_eventuallyZero {d : ℕ → Bool} (h : EventuallyZero d) :
    ∃ q : ℚ, liouvilleValue d = q := by
  obtain ⟨N, hN⟩ := stationary_of_eventuallyZero r h
  refine ⟨stage r d N, tendsto_nhds_unique (tendsto_stage d) ?_⟩
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop N] with n hn
  rw [hN n hn]

/-- The stage `N` is a fraction with denominator `10^{N!}`. -/
theorem stage_mul_pow_int (d : ℕ → Bool) (N : ℕ) :
    ∃ a : ℤ, stage r d N * 10 ^ N.factorial = a := by
  induction N with
  | zero =>
    refine ⟨if d 0 then 1 else 0, ?_⟩
    rw [stage_zero]; split_ifs <;> norm_num
  | succ N ih =>
    obtain ⟨a, ha⟩ := ih
    have hle : N.factorial ≤ (N + 1).factorial := Nat.factorial_le (Nat.le_succ N)
    refine ⟨a * 10 ^ ((N + 1).factorial - N.factorial) + if d (N + 1) then 1 else 0, ?_⟩
    have hsplit : (10 : ℚ) ^ (N + 1).factorial =
        10 ^ N.factorial * 10 ^ ((N + 1).factorial - N.factorial) := by
      rw [← pow_add, Nat.add_sub_cancel' hle]
    rw [stage_succ, add_mul, hsplit, ← mul_assoc, ha]
    push_cast
    congr 1
    split_ifs
    · rw [← hsplit, ← mul_pow]; norm_num
    · simp

/-- The exponent gap behind the Liouville estimate: `n·N! + 1 ≤ (N+1)!` for `n ≤ N`. -/
theorem exponent_gap {n N : ℕ} (h : n ≤ N) : n * N.factorial + 1 ≤ (N + 1).factorial := by
  have h1 : 1 ≤ N.factorial := Nat.one_le_iff_ne_zero.2 (Nat.factorial_ne_zero _)
  have h2 : n * N.factorial ≤ N * N.factorial := Nat.mul_le_mul_right _ h
  have h3 : (N + 1).factorial = N * N.factorial + N.factorial := by
    rw [Nat.factorial_succ, Nat.succ_mul]
  omega

/-- The value lies above every stage. -/
theorem stage_le_value (d : ℕ → Bool) (M : ℕ) : ((stage r d M : ℚ) : ℝ) ≤ liouvilleValue d := by
  have h := (realise_spec (liouvilleStep d).realCut (liouvilleStep d).located).1
  exact h _ ⟨M, fun m hm => stage_mono d hm⟩

/-- **Infinitely many digits: a Liouville number.** -/
theorem liouville_of_not_eventuallyZero {d : ℕ → Bool} (h : ¬ EventuallyZero d) :
    Liouville (liouvilleValue d) := by
  intro n
  set N := n + 1 with hNdef
  obtain ⟨a, ha⟩ := stage_mul_pow_int d N
  -- a later nonzero digit
  have : ∃ M, N + 1 ≤ M ∧ d M = true := by
    by_contra hc
    push_neg at hc
    exact h ⟨N + 1, fun m hm => by simpa using hc m hm⟩
  obtain ⟨M, hM, hdM⟩ := this
  have hb : (1 : ℤ) < 10 ^ N.factorial := one_lt_pow₀ (by norm_num) (Nat.factorial_ne_zero _)
  refine ⟨a, 10 ^ N.factorial, hb, ?_⟩
  have hpos : (0 : ℚ) < 10 ^ N.factorial := by positivity
  have hq : (stage r d N : ℚ) = a / 10 ^ N.factorial := by
    rw [← ha]; field_simp
  have hqR : ((a : ℤ) : ℝ) / ((10 ^ N.factorial : ℤ) : ℝ) = ((stage r d N : ℚ) : ℝ) := by
    rw [hq]; push_cast; ring
  rw [hqR]
  -- strict lower bound: the digit at M lifts the value above stage N
  have hgt : ((stage r d N : ℚ) : ℝ) < liouvilleValue d := by
    have h1 : stage r d N < stage r d M := by
      have hM' : stage r d (M - 1) + r ^ M.factorial = stage r d M := by
        obtain ⟨k, rfl⟩ : ∃ k, M = k + 1 := ⟨M - 1, by omega⟩
        rw [stage_succ, if_pos hdM]; simp
      have hmono := stage_mono d (show N ≤ M - 1 by omega)
      have : 0 < r ^ M.factorial := pow_pos r_pos _
      linarith
    exact lt_of_lt_of_le (by exact_mod_cast h1) (stage_le_value d M)
  refine ⟨ne_of_gt hgt, ?_⟩
  -- upper bound from the tail rate
  have htail := abs_sub_le_rate (liouvilleStep d) N
  rw [show (liouvilleStep d).rate N = 2 * r ^ (N + 1).factorial from rfl,
    realStage_eq] at htail
  have hkey : 2 * r ^ (N + 1).factorial < 1 / ((10 : ℚ) ^ N.factorial) ^ n := by
    have hexp : n * N.factorial + 1 ≤ (N + 1).factorial := exponent_gap (by omega)
    have h1 : r ^ (N + 1).factorial ≤ r ^ (n * N.factorial + 1) :=
      pow_le_pow_of_le_one r_pos.le r_le_one hexp
    have h2 : r ^ (n * N.factorial + 1) = 1 / ((10 : ℚ) ^ N.factorial) ^ n / 10 := by
      rw [pow_succ, pow_mul, ← pow_mul, mul_comm n N.factorial, pow_mul]
      simp only [r, one_div, inv_pow]
      ring
    have h3 : 0 < 1 / ((10 : ℚ) ^ N.factorial) ^ n := by positivity
    rw [h2] at h1
    linarith
  have hkeyR : ((2 * r ^ (N + 1).factorial : ℚ) : ℝ) <
      1 / (((10 ^ N.factorial : ℤ) : ℝ)) ^ n := by
    have := (Rat.cast_lt (K := ℝ)).2 hkey
    push_cast at this ⊢
    exact this
  calc |liouvilleValue d - ((stage r d N : ℚ) : ℝ)| ≤ ((2 * r ^ (N + 1).factorial : ℚ) : ℝ) :=
        htail
    _ < _ := hkeyR

theorem transcendental_int_of_not_eventuallyZero {d : ℕ → Bool} (h : ¬ EventuallyZero d) :
    Transcendental ℤ (liouvilleValue d) :=
  (liouville_of_not_eventuallyZero h).transcendental

theorem transcendental_of_not_eventuallyZero {d : ℕ → Bool} (h : ¬ EventuallyZero d) :
    Transcendental ℚ (liouvilleValue d) := by
  haveI : Algebra.IsAlgebraic ℤ ℚ := IsLocalization.isAlgebraic ℚ (nonZeroDivisors ℤ)
  exact (transcendental_int_of_not_eventuallyZero h).extendScalars ℚ

/-- Infinitely many digits: irrationality exponent `∞` (`LiouvilleWith p` for
every real `p`). -/
theorem liouvilleWith_of_not_eventuallyZero {d : ℕ → Bool} (h : ¬ EventuallyZero d) (p : ℝ) :
    LiouvilleWith p (liouvilleValue d) :=
  (liouville_of_not_eventuallyZero h).liouvilleWith p

/-- **The dichotomy.** The value is algebraic over `ℚ` iff the digits are
eventually zero. -/
theorem isAlgebraic_iff_eventuallyZero (d : ℕ → Bool) :
    IsAlgebraic ℚ (liouvilleValue d) ↔ EventuallyZero d := by
  constructor
  · intro ha
    by_contra h
    exact transcendental_of_not_eventuallyZero h ha
  · intro h
    obtain ⟨q, hq⟩ := exists_rat_eq_of_eventuallyZero h
    rw [hq]
    exact isAlgebraic_algebraMap (R := ℚ) q

theorem transcendental_iff_not_eventuallyZero (d : ℕ → Bool) :
    Transcendental ℚ (liouvilleValue d) ↔ ¬ EventuallyZero d := by
  rw [Transcendental, isAlgebraic_iff_eventuallyZero]

/-- For these numbers, algebraic is the same as rational. -/
theorem isAlgebraic_iff_exists_rat (d : ℕ → Bool) :
    IsAlgebraic ℚ (liouvilleValue d) ↔ ∃ q : ℚ, liouvilleValue d = q := by
  constructor
  · intro ha
    exact exists_rat_eq_of_eventuallyZero ((isAlgebraic_iff_eventuallyZero d).1 ha)
  · rintro ⟨q, hq⟩
    rw [hq]
    exact isAlgebraic_algebraMap (R := ℚ) q

/-! ## Σ₂ and Π₁ statements -/

/-- **Σ₂ statements are algebraic.** `∃ j, ∀ m, R j m` iff the candidate-search
number of `R` is algebraic (equivalently rational); otherwise it is a Liouville
number. -/
theorem sigmaTwo_iff_isAlgebraic (R : ℕ → ℕ → Bool) :
    (∃ j, ∀ m, R j m = true) ↔ IsAlgebraic ℚ (liouvilleValue (sigmaTwoDigit R)) := by
  rw [isAlgebraic_iff_eventuallyZero, sigmaTwo_iff_eventuallyZero]

/-- **Π₁ statements are transcendental.** `∀ m, P m` iff the Π₁ number of `P`
is transcendental; if some check fails it is rational. -/
theorem piOne_iff_transcendental (P : ℕ → Bool) :
    (∀ m, P m = true) ↔ Transcendental ℚ (liouvilleValue (piOneDigit P)) := by
  rw [transcendental_iff_not_eventuallyZero, piOne_iff_not_eventuallyZero]

end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
