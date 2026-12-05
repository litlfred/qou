import QOU.Core.QGammaEulerTower
import QOU.Core.ArchimedeanStep
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The q-Gamma Euler product is a located cut, with an explicit rate

Place 1 of the q-Gamma continuation (docs/audits/2026-12-05-q-gamma-regions-and-where-
continuation-is-needed.md): convergence of `(a;q)_∞ = ∏ (1 − a qⁱ)` for `0 < q < 1`.

The finite places are free: `QOU.Core.QGammaEulerTower.eulerCut`. The real place is one
explicit tail bound. For `n ≤ m`,

  `|cₘ(a) − cₙ(a)| ≤ E² · |a| qⁿ / (1 − q)`,  `E = exp(|a| / (1 − q))`,

from `|∏(1+yᵢ) − 1| ≤ ∏(1+|yᵢ|) − 1 ≤ exp(Σ|yᵢ|) − 1 ≤ s·exp s`. The rate tends to `0`
because `qⁿ → 0`. So the realised stages form an `AdelicStep` and the cut is located
(`AdelicStep.located`), with no `[Coev]`. The infinite theta laws of
`QOU.Core.QGammaTower` are limits of the finite ones, whose boundary terms are `qⁿ`.

Archimedean step: T2 eulerStep_located

No empirical value enters this file.
-/

namespace QOU.Transcendental.QGammaEulerProductRate

open QOU.Core.QGammaTower QOU.Core.QGammaEulerTower QOU.Core.ArchimedeanStep Finset

/-- `|∏(1+yᵢ) − 1| ≤ ∏(1+|yᵢ|) − 1`. -/
theorem abs_prod_one_add_sub_one_le (y : ℕ → ℝ) (k : ℕ) :
    |(∏ i ∈ range k, (1 + y i)) - 1| ≤ (∏ i ∈ range k, (1 + |y i|)) - 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [prod_range_succ, prod_range_succ]
    have hP : 1 ≤ ∏ i ∈ range k, (1 + |y i|) :=
      by
        have := prod_le_prod (s := range k) (f := fun _ => (1:ℝ)) (g := fun i => 1 + |y i|)
          (fun _ _ => zero_le_one) (fun i _ => by linarith [abs_nonneg (y i)])
        simpa using this
    have e : (∏ i ∈ range k, (1 + y i)) * (1 + y k) - 1
        = ((∏ i ∈ range k, (1 + y i)) - 1) * (1 + y k) + y k := by ring
    rw [e]
    calc _ ≤ |((∏ i ∈ range k, (1 + y i)) - 1) * (1 + y k)| + |y k| := abs_add_le _ _
      _ = |(∏ i ∈ range k, (1 + y i)) - 1| * |1 + y k| + |y k| := by rw [abs_mul]
      _ ≤ ((∏ i ∈ range k, (1 + |y i|)) - 1) * (1 + |y k|) + |y k| := by
          have h2 : |1 + y k| ≤ 1 + |y k| := by simpa using abs_add_le 1 (y k)
          have := mul_le_mul ih h2 (abs_nonneg _) (by linarith)
          linarith
      _ = _ := by ring

theorem prod_one_add_abs_le_exp (y : ℕ → ℝ) (k : ℕ) :
    (∏ i ∈ range k, (1 + |y i|)) ≤ Real.exp (∑ i ∈ range k, |y i|) := by
  rw [Real.exp_sum]
  refine prod_le_prod (fun i _ => by linarith [abs_nonneg (y i)]) fun i _ => ?_
  have := Real.add_one_le_exp |y i|
  linarith

theorem geom_tail_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (n k : ℕ) :
    ∑ i ∈ range k, q ^ (n + i) ≤ q ^ n / (1 - q) := by
  have e : ∑ i ∈ range k, q ^ (n + i) = q ^ n * ∑ i ∈ range k, q ^ i := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by rw [pow_add]
  rw [e]
  have hg : ∑ i ∈ range k, q ^ i ≤ 1 / (1 - q) := by
    rw [le_div_iff₀ (by linarith)]
    have := geom_sum_mul_neg q k
    nlinarith [pow_pos h0 k]
  calc q ^ n * ∑ i ∈ range k, q ^ i ≤ q ^ n * (1 / (1 - q)) := by gcongr
    _ = q ^ n / (1 - q) := by ring



theorem exp_sub_one_le_mul {x : ℝ} (_hx : 0 ≤ x) : Real.exp x - 1 ≤ x * Real.exp x := by
  have h1 := Real.add_one_le_exp (-x)
  have h2 : Real.exp (-x) * Real.exp x = 1 := by rw [← Real.exp_add]; simp
  have h3 := mul_le_mul_of_nonneg_right h1 (Real.exp_pos x).le
  nlinarith [Real.exp_pos x]

/-- `|cₙ(a)| ≤ exp(|a|/(1−q))`. -/
theorem abs_cPoch_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (a : ℝ) (n : ℕ) :
    |cPoch q a n| ≤ Real.exp (|a| / (1 - q)) := by
  unfold cPoch
  rw [abs_prod]
  have hy : ∀ i, |1 - a * q ^ i| ≤ 1 + |a| * q ^ i := fun i => by
    calc |1 - a * q ^ i| ≤ |1| + |a * q ^ i| := abs_sub _ _
      _ = 1 + |a| * q ^ i := by rw [abs_mul, abs_of_pos (pow_pos h0 i)]; simp
  calc ∏ i ∈ range n, |1 - a * q ^ i| ≤ ∏ i ∈ range n, (1 + |a| * q ^ i) :=
        prod_le_prod (fun _ _ => abs_nonneg _) fun i _ => hy i
    _ ≤ Real.exp (∑ i ∈ range n, |a| * q ^ i) := by
        rw [Real.exp_sum]
        exact prod_le_prod (fun i _ => by positivity) fun i _ => by
          linarith [Real.add_one_le_exp (|a| * q ^ i)]
    _ ≤ Real.exp (|a| / (1 - q)) := by
        apply Real.exp_le_exp.mpr
        have := geom_tail_le h0 h1 0 n
        simp only [zero_add, pow_zero] at this
        rw [← mul_sum, div_eq_mul_one_div]
        calc |a| * ∑ i ∈ range n, q ^ i ≤ |a| * (1 / (1 - q)) := by
              gcongr
          _ = _ := by ring

/-- **The tail bound.** `|c_{n+k}(a) − cₙ(a)| ≤ E² · (|a| qⁿ/(1−q))`, `E = exp(|a|/(1−q))`. -/
theorem euler_tail {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (a : ℝ) (n k : ℕ) :
    |cPoch q a (n + k) - cPoch q a n|
      ≤ Real.exp (|a| / (1 - q)) * (Real.exp (|a| / (1 - q)) * (|a| * q ^ n / (1 - q))) := by
  set E := Real.exp (|a| / (1 - q)) with hE
  set s := |a| * q ^ n / (1 - q) with hs
  have h1q : 0 < 1 - q := by linarith
  have hsnn : 0 ≤ s := div_nonneg (by positivity) h1q.le
  have hsE : s ≤ |a| / (1 - q) :=
    div_le_div_of_nonneg_right (mul_le_of_le_one_right (abs_nonneg a)
      (pow_le_one₀ h0.le h1.le)) h1q.le
  set y : ℕ → ℝ := fun i => -(a * q ^ (n + i)) with hy
  have hsplit : cPoch q a (n + k) = cPoch q a n * ∏ i ∈ range k, (1 + y i) := by
    unfold cPoch
    rw [prod_range_add]
    congr 1
  have hdiff : cPoch q a (n + k) - cPoch q a n
      = cPoch q a n * ((∏ i ∈ range k, (1 + y i)) - 1) := by rw [hsplit]; ring
  have hSy : ∑ i ∈ range k, |y i| ≤ s := by
    have : ∑ i ∈ range k, |y i| = |a| * ∑ i ∈ range k, q ^ (n + i) := by
      rw [mul_sum]; refine sum_congr rfl fun i _ => ?_
      simp [hy, abs_mul, abs_of_pos (pow_pos h0 (n + i))]
    rw [this, hs, mul_div_assoc]
    gcongr
    exact geom_tail_le h0 h1 n k
  have hSnn : 0 ≤ ∑ i ∈ range k, |y i| := sum_nonneg fun _ _ => abs_nonneg _
  have hP : |(∏ i ∈ range k, (1 + y i)) - 1| ≤ s * E := by
    calc _ ≤ (∏ i ∈ range k, (1 + |y i|)) - 1 := abs_prod_one_add_sub_one_le y k
      _ ≤ Real.exp (∑ i ∈ range k, |y i|) - 1 := by
          linarith [prod_one_add_abs_le_exp y k]
      _ ≤ (∑ i ∈ range k, |y i|) * Real.exp (∑ i ∈ range k, |y i|) := exp_sub_one_le_mul hSnn
      _ ≤ s * E := by
          apply mul_le_mul hSy (Real.exp_le_exp.mpr (hSy.trans hsE)) (Real.exp_pos _).le hsnn
  rw [hdiff, abs_mul]
  calc |cPoch q a n| * |(∏ i ∈ range k, (1 + y i)) - 1| ≤ E * (s * E) :=
        mul_le_mul (abs_cPoch_le h0 h1 a n) hP (abs_nonneg _) (Real.exp_pos _).le
    _ = E * (E * s) := by ring

/-- **The Euler product as an adelic step.** For a ring map `φ : R → ℝ` realising `q` in
`(0,1)`, the stages `cₙ(a)` form an `AdelicStep`: finite places `(qⁿ)` free in Core, real
place one explicit rate. -/
noncomputable def eulerStep {R : Type*} [CommRing R] (φ : R →+* ℝ) (q a : R)
    (h0 : 0 < φ q) (h1 : φ q < 1) : AdelicStep R ℝ where
  tower := eulerCut q a
  real := φ
  rate n := Real.exp (|φ a| / (1 - φ q)) *
    (Real.exp (|φ a| / (1 - φ q)) * (|φ a| * φ q ^ n / (1 - φ q)))
  tail n m hnm := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hnm
    have hmap : ∀ j, φ (cPoch q a j) = cPoch (φ q) (φ a) j := fun j => by
      simp [cPoch, map_prod]
    show |φ (cPoch q a (n + k)) - φ (cPoch q a n)| ≤ _
    rw [hmap, hmap]
    exact euler_tail h0 h1 (φ a) n k
  rate_small ε hε := by
    have ht := (tendsto_pow_atTop_nhds_zero_of_lt_one h0.le h1).const_mul
      (Real.exp (|φ a| / (1 - φ q)) * (Real.exp (|φ a| / (1 - φ q)) * (|φ a| / (1 - φ q))))
    rw [mul_zero] at ht
    obtain ⟨n, hn⟩ := (ht.eventually (gt_mem_nhds hε)).exists
    refine ⟨n, ?_⟩
    have e : Real.exp (|φ a| / (1 - φ q)) *
        (Real.exp (|φ a| / (1 - φ q)) * (|φ a| * φ q ^ n / (1 - φ q)))
        = Real.exp (|φ a| / (1 - φ q)) * (Real.exp (|φ a| / (1 - φ q)) *
          (|φ a| / (1 - φ q))) * φ q ^ n := by ring
    rw [e]; exact hn

/-- **The one archimedean statement of this module: the Euler product `(a;q)_∞` is a located
cut for `0 < q < 1`.** -/
theorem eulerStep_located {R : Type*} [CommRing R] (φ : R →+* ℝ) (q a : R)
    (h0 : 0 < φ q) (h1 : φ q < 1) : (eulerStep φ q a h0 h1).realCut.Located :=
  (eulerStep φ q a h0 h1).located

end QOU.Transcendental.QGammaEulerProductRate
