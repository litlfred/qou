import QOU.Core.QGaussianMoments
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Linear cumulants force Gaussian moments

Let `m n r` be moments and `κ n r` cumulants, linked by the moment–cumulant
recursion `m_{r+1} = Σ_j C(r, j) κ_{j+1} m_{r−j}`. Suppose `κ₁ = 0`, `κ₂ = n v`,
and every `κ_r` grows at most linearly in `n`. Then
`n · |m n (2k) − v^k (2k−1)!! n^k| ≤ C n^k` for `n ≥ 1` (`grows_error`): the moments are
Gaussian to top order, with relative error `O(1/n)`.

Why: each step of the recursion that uses `κ_{j+1}` spends `j + 1` letters and
gains at most one power of `n`. Only `κ₂` gains a full power for two letters, so
at the top order `n^k` nothing but `κ₂` survives, and the recursion collapses to
`m_{2k+2} ≈ (2k+1) n v m_{2k}`, which is the recursion of the double factorial.

The Gaussian moments appear here as the `q = 1` values of the `q`-Gaussian
moments `qGaussMoment` (`eval_one_qGaussMoment_succ`).

The base is an ordered commutative ring; nothing is divided. The limit of
`m n (2k) / n^k`, which needs an Archimedean field, follows by
`CutLimit.convergesTo_div_of_rate`. No measured value is used.

  -- Ref: [leitner2026] bean qou-e1uf (classical limit for the Markov trace)
-/

namespace QOU.Core.CumulantGaussianLimit

open Finset QOU.Core.QGaussianMoments

/-! ## The Gaussian moments at `q = 1` -/

/-- Weighted Dyck paths at `q = 1`: from height `h` with `n` steps left, choose
which steps close the `h` open arcs; the rest is a Gaussian moment. -/
theorem eval_one_dyck : ∀ n h : ℕ, (dyck n h).eval 1 =
    (n.descFactorial h : ℤ) * (dyck (n - h) 0).eval 1
  | n, 0 => by simp
  | 0, h + 1 => by simp [dyck]
  | n + 1, h + 1 => by
    have hq : ∀ j : ℕ, (qIntGeo j).eval 1 = (j : ℤ) := by
      intro j
      induction j with
      | zero => simp [qIntGeo]
      | succ j ih => simp [qIntGeo, ih]
    rw [dyck, Polynomial.eval_add, Polynomial.eval_mul, hq,
      eval_one_dyck n (h + 2), eval_one_dyck n h, Nat.succ_descFactorial_succ,
      Nat.succ_sub_succ]
    rcases Nat.lt_or_ge n (h + 1) with hn | hn
    · rcases Nat.lt_or_ge n h with hn' | hn'
      · simp [Nat.descFactorial_of_lt hn']
      · obtain rfl : n = h := by omega
        simp [mul_assoc]
    · obtain ⟨p, rfl⟩ : ∃ p, n = h + 1 + p := ⟨n - (h + 1), by omega⟩
      have e1 : h + 1 + p - h = p + 1 := by omega
      have e2 : h + 1 + p - (h + 2) = p - 1 := by omega
      rw [e1, e2, show dyck (p + 1) 0 = dyck p 1 from rfl, eval_one_dyck p 1,
        Nat.descFactorial_succ (h + 1 + p) (h + 1), Nat.descFactorial_succ (h + 1 + p) h, e1,
        show h + 1 + p - (h + 1) = p by omega]
      push_cast [Nat.descFactorial_one]
      ring
termination_by n h => (n, h)

/-- `G_{r+2} = (r+1) G_r` for the Gaussian moments. -/
theorem eval_one_qGaussMoment_succ (r : ℕ) :
    (qGaussMoment (r + 2)).eval 1 = ((r + 1 : ℕ) : ℤ) * (qGaussMoment r).eval 1 := by
  rw [qGaussMoment, show dyck (r + 2) 0 = dyck (r + 1) 1 from rfl, eval_one_dyck (r + 1) 1,
    Nat.descFactorial_one]
  rfl

/-! ## Polynomial growth -/

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `f n = O(n^p)` for `n ≥ 1`, with an explicit constant. -/
def Grows (f : ℕ → K) (p : ℕ) : Prop :=
  ∃ C : K, 0 ≤ C ∧ ∀ n : ℕ, 1 ≤ n → |f n| ≤ C * (n : K) ^ p

theorem Grows.mono {f : ℕ → K} {p q : ℕ} (h : Grows f p) (hpq : p ≤ q) : Grows f q := by
  obtain ⟨C, hC, h⟩ := h
  refine ⟨C, hC, fun n hn => (h n hn).trans ?_⟩
  exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by exact_mod_cast hn) hpq) hC

theorem Grows.add {f g : ℕ → K} {p : ℕ} (hf : Grows f p) (hg : Grows g p) :
    Grows (fun n => f n + g n) p := by
  obtain ⟨C, hC, hf⟩ := hf
  obtain ⟨D, hD, hg⟩ := hg
  refine ⟨C + D, add_nonneg hC hD, fun n hn => ?_⟩
  rw [add_mul]
  exact (abs_add_le _ _).trans (add_le_add (hf n hn) (hg n hn))

theorem Grows.mul {f g : ℕ → K} {p q : ℕ} (hf : Grows f p) (hg : Grows g q) :
    Grows (fun n => f n * g n) (p + q) := by
  obtain ⟨C, hC, hf⟩ := hf
  obtain ⟨D, hD, hg⟩ := hg
  refine ⟨C * D, mul_nonneg hC hD, fun n hn => ?_⟩
  rw [abs_mul, pow_add, mul_mul_mul_comm]
  exact mul_le_mul (hf n hn) (hg n hn) (abs_nonneg _)
    (mul_nonneg hC (pow_nonneg (Nat.cast_nonneg n) p))

theorem grows_const (c : K) (p : ℕ) : Grows (fun _ => c) p :=
  Grows.mono (p := 0) ⟨|c|, abs_nonneg c, fun _ _ => by simp⟩ (Nat.zero_le p)

theorem grows_id : Grows (fun n => (n : K)) 1 :=
  ⟨1, zero_le_one, fun n _ => by simp⟩

theorem grows_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ → K) (p : ℕ)
    (h : ∀ i ∈ s, Grows (f i) p) : Grows (fun n => ∑ i ∈ s, f i n) p := by
  induction s using Finset.cons_induction with
  | empty => simpa using grows_const (0 : K) p
  | cons a s ha ih =>
    simp only [Finset.sum_cons]
    exact (h a (mem_cons_self a s)).add (ih fun i hi => h i (mem_cons_of_mem hi))

/-- A sequence that is eventually affine grows at most linearly. -/
theorem grows_of_eventually_affine {f : ℕ → K} (N : ℕ) (c d : K)
    (h : ∀ n, N ≤ n → f n = n * c + d) : Grows f 1 := by
  refine ⟨|c| + |d| + ∑ i ∈ range N, |f i|, by positivity, fun n hn => ?_⟩
  have hn1 : (1 : K) ≤ n := by exact_mod_cast hn
  have hs : 0 ≤ ∑ i ∈ range N, |f i| := sum_nonneg fun i _ => abs_nonneg _
  rw [pow_one]
  rcases Nat.lt_or_ge n N with hlt | hge
  · have h1 : |f n| ≤ ∑ i ∈ range N, |f i| :=
      single_le_sum (f := fun i => |f i|) (fun i _ => abs_nonneg _) (mem_range.mpr hlt)
    nlinarith [abs_nonneg c, abs_nonneg d]
  · have h1 : |f n| ≤ n * |c| + |d| := by
      rw [h n hge]
      refine (abs_add_le _ _).trans_eq ?_
      rw [abs_mul, Nat.abs_cast]
    nlinarith [abs_nonneg c, abs_nonneg d]

/-! ## Moments from cumulants -/

section Moments

variable {m κ : ℕ → ℕ → K} {v : K}

/-- **Moments of order `r` grow at most like `n^{⌊r/2⌋}`.** -/
theorem grows_moment (h0 : ∀ n, m n 0 = 1)
    (hrec : ∀ n r, m n (r + 1)
      = ∑ j ∈ range (r + 1), (r.choose j : K) * κ n (j + 1) * m n (r - j))
    (h1 : ∀ n, κ n 1 = 0) (hκ : ∀ r, Grows (fun n => κ n r) 1) (r : ℕ) :
    Grows (fun n => m n r) (r / 2) := by
  induction r using Nat.strong_induction_on with
  | _ r ih =>
    match r, ih with
    | 0, _ => simpa only [h0] using grows_const (1 : K) (0 / 2)
    | r + 1, ih =>
      simp only [hrec]
      refine grows_sum _ _ _ fun j hj => ?_
      rw [mem_range] at hj
      rcases j with _ | j
      · simpa [h1] using grows_const (0 : K) ((r + 1) / 2)
      · exact (((grows_const _ 0).mul (hκ _)).mul (ih (r - (j + 1)) (by omega))).mono
          (by omega)

/-- **The top-order term is Gaussian**: `n·(m_{2k} − v^k G_{2k} n^k) = O(n^k)`. -/
theorem grows_error (h0 : ∀ n, m n 0 = 1)
    (hrec : ∀ n r, m n (r + 1)
      = ∑ j ∈ range (r + 1), (r.choose j : K) * κ n (j + 1) * m n (r - j))
    (h1 : ∀ n, κ n 1 = 0) (h2 : ∀ n, κ n 2 = n * v)
    (hκ : ∀ r, Grows (fun n => κ n r) 1) (k : ℕ) :
    Grows (fun n => (n : K) * (m n (2 * k)
      - v ^ k * (((qGaussMoment (2 * k)).eval 1 : ℤ) : K) * (n : K) ^ k)) k := by
  induction k with
  | zero => simpa [h0, qGaussMoment_zero] using grows_const (0 : K) 0
  | succ k ih =>
    have hrest : Grows (fun n => ∑ j ∈ range (2 * k),
        ((2 * k + 1).choose (j + 1 + 1) : K) * κ n (j + 1 + 1 + 1)
          * m n (2 * k + 1 - (j + 1 + 1))) k := by
      refine grows_sum _ _ _ fun j hj => ?_
      rw [mem_range] at hj
      exact (((grows_const _ 0).mul (hκ _)).mul (grows_moment h0 hrec h1 hκ _)).mono (by omega)
    have key := (grows_id.mul hrest).add
      (((grows_const (((2 * k + 1 : ℕ) : K) * v) 0).mul grows_id).mul ih)
    have hexp : 0 + 1 + k = 1 + k := by omega
    rw [hexp] at key
    refine (add_comm 1 k ▸ key : Grows _ (k + 1)).mono le_rfl |> fun h => ?_
    convert h using 2 with n
    rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, hrec, sum_range_succ', sum_range_succ',
      show 2 * k + 1 + 1 = 2 * k + 2 by ring, eval_one_qGaussMoment_succ]
    simp only [zero_add, h1, h2, Nat.choose_one_right, Nat.add_sub_cancel]
    push_cast
    ring

end Moments

end QOU.Core.CumulantGaussianLimit
