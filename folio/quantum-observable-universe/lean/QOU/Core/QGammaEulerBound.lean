import QOU.Core.QGammaEulerTower
import QOU.Core.ArchimedeanStep
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# QOU.Core.QGammaEulerBound — the Euler product tail, over any ordered field

Place 1 of the q-Gamma continuation. The tail bound for `(a;q)_∞ = ∏ (1 − a qⁱ)` needs one
thing from the real place: an exponential-like map `E` with `E(x+y) = E x · E y` and
`1 + x ≤ E x`. Everything else is ordered-field algebra, so it is stated here over any
archimedean ordered field `K`, and the single archimedean statement is that `ℝ` carries such
a map (`QOU.Transcendental.Core.QGammaEulerProductRate.realExpLike`).

For `0 < q < 1`: `|cₙ₊ₖ(a) − cₙ(a)| ≤ E_a² · |a| qⁿ/(1−q)` with `E_a = E(|a|/(1−q))`.
The finite places `(qⁿ)` are `QOU.Core.QGammaEulerTower.eulerCut`; with the rate they give an
`AdelicStep`, so the cut of the realised stages is located.

No empirical value enters this file.
-/

namespace QOU.Core.QGammaEulerBound

open QOU.Core.QGammaTower QOU.Core.QGammaEulerTower QOU.Core.ArchimedeanStep Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The algebraic content of `exp` that the tail bound uses. -/
structure ExpLike (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] where
  E : K → K
  E_zero : E 0 = 1
  E_add : ∀ x y, E (x + y) = E x * E y
  E_pos : ∀ x, 0 < E x
  one_add_le : ∀ x, 1 + x ≤ E x

namespace ExpLike

variable (X : ExpLike K)

theorem E_sum {ι : Type*} (s : Finset ι) (f : ι → K) :
    X.E (∑ i ∈ s, f i) = ∏ i ∈ s, X.E (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [X.E_zero]
  | insert a s ha ih => rw [sum_insert ha, prod_insert ha, X.E_add, ih]

theorem mono {x y : K} (h : x ≤ y) : X.E x ≤ X.E y := by
  have h1 : X.E y = X.E x * X.E (y - x) := by rw [← X.E_add]; ring_nf
  have h2 := X.one_add_le (y - x)
  have h3 := X.E_pos x
  rw [h1]
  nlinarith

theorem sub_one_le_mul {x : K} : X.E x - 1 ≤ x * X.E x := by
  have h1 := X.one_add_le (-x)
  have h2 : X.E (-x) * X.E x = 1 := by rw [← X.E_add]; simp [X.E_zero]
  have h3 := mul_le_mul_of_nonneg_right h1 (X.E_pos x).le
  nlinarith [X.E_pos x]

end ExpLike

/-- `|∏(1+yᵢ) − 1| ≤ ∏(1+|yᵢ|) − 1`. -/
theorem abs_prod_one_add_sub_one_le (y : ℕ → K) (k : ℕ) :
    |(∏ i ∈ range k, (1 + y i)) - 1| ≤ (∏ i ∈ range k, (1 + |y i|)) - 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [prod_range_succ, prod_range_succ]
    have hP : 1 ≤ ∏ i ∈ range k, (1 + |y i|) := by
      have := prod_le_prod (s := range k) (f := fun _ => (1:K)) (g := fun i => 1 + |y i|)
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

theorem prod_one_add_abs_le_exp (X : ExpLike K) (y : ℕ → K) (k : ℕ) :
    (∏ i ∈ range k, (1 + |y i|)) ≤ X.E (∑ i ∈ range k, |y i|) := by
  rw [X.E_sum]
  refine prod_le_prod (fun i _ => by linarith [abs_nonneg (y i)]) fun i _ => ?_
  have := X.one_add_le |y i|
  linarith

theorem geom_tail_le {q : K} (h0 : 0 < q) (h1 : q < 1) (n k : ℕ) :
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

/-- `|cₙ(a)| ≤ E(|a|/(1−q))`. -/
theorem abs_cPoch_le (X : ExpLike K) {q : K} (h0 : 0 < q) (h1 : q < 1) (a : K) (n : ℕ) :
    |cPoch q a n| ≤ X.E (|a| / (1 - q)) := by
  unfold cPoch
  rw [abs_prod]
  have hy : ∀ i, |1 - a * q ^ i| ≤ 1 + |a| * q ^ i := fun i => by
    calc |1 - a * q ^ i| ≤ |1| + |a * q ^ i| := abs_sub _ _
      _ = 1 + |a| * q ^ i := by rw [abs_mul, abs_of_pos (pow_pos h0 i)]; simp
  calc ∏ i ∈ range n, |1 - a * q ^ i| ≤ ∏ i ∈ range n, (1 + |a| * q ^ i) :=
        prod_le_prod (fun _ _ => abs_nonneg _) fun i _ => hy i
    _ ≤ X.E (∑ i ∈ range n, |a| * q ^ i) := by
        rw [X.E_sum]
        exact prod_le_prod (fun i _ => by positivity) fun i _ => by
          linarith [X.one_add_le (|a| * q ^ i)]
    _ ≤ X.E (|a| / (1 - q)) := by
        apply X.mono
        have := geom_tail_le h0 h1 0 n
        simp only [zero_add, pow_zero] at this
        rw [← mul_sum, div_eq_mul_one_div]
        calc |a| * ∑ i ∈ range n, q ^ i ≤ |a| * (1 / (1 - q)) := by
              gcongr
          _ = _ := by ring

/-- **The tail bound.** `|c_{n+k}(a) − cₙ(a)| ≤ E² · (|a| qⁿ/(1−q))`, `E = E(|a|/(1−q))`. -/
theorem euler_tail (X : ExpLike K) {q : K} (h0 : 0 < q) (h1 : q < 1) (a : K) (n k : ℕ) :
    |cPoch q a (n + k) - cPoch q a n|
      ≤ X.E (|a| / (1 - q)) * (X.E (|a| / (1 - q)) * (|a| * q ^ n / (1 - q))) := by
  set E := X.E (|a| / (1 - q)) with hE
  set s := |a| * q ^ n / (1 - q) with hs
  have h1q : 0 < 1 - q := by linarith
  have hsnn : 0 ≤ s := div_nonneg (by positivity) h1q.le
  have hsE : s ≤ |a| / (1 - q) :=
    div_le_div_of_nonneg_right (mul_le_of_le_one_right (abs_nonneg a)
      (pow_le_one₀ h0.le h1.le)) h1q.le
  set y : ℕ → K := fun i => -(a * q ^ (n + i)) with hy
  have hsplit : cPoch q a (n + k) = cPoch q a n * ∏ i ∈ range k, (1 + y i) := by
    unfold cPoch
    rw [prod_range_add]
    congr 1
    exact prod_congr rfl fun i _ => by simp [hy, sub_eq_add_neg]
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
      _ ≤ X.E (∑ i ∈ range k, |y i|) - 1 := by
          linarith [prod_one_add_abs_le_exp X y k]
      _ ≤ (∑ i ∈ range k, |y i|) * X.E (∑ i ∈ range k, |y i|) := X.sub_one_le_mul
      _ ≤ s * E := by
          apply mul_le_mul hSy (X.mono (hSy.trans hsE)) (X.E_pos _).le hsnn
  rw [hdiff, abs_mul]
  calc |cPoch q a n| * |(∏ i ∈ range k, (1 + y i)) - 1| ≤ E * (s * E) :=
        mul_le_mul (abs_cPoch_le X h0 h1 a n) hP (abs_nonneg _) (X.E_pos _).le
    _ = E * (E * s) := by ring

/-- **The Euler product as an adelic step** over an archimedean ordered field `K` carrying an
`ExpLike`: finite places `(qⁿ)` free, real place one explicit rate. -/
noncomputable def eulerStep [Archimedean K] {R : Type*} [CommRing R] (X : ExpLike K)
    (φ : R →+* K) (q a : R) (h0 : 0 < φ q) (h1 : φ q < 1) : AdelicStep R K where
  tower := eulerCut q a
  real := φ
  rate n := X.E (|φ a| / (1 - φ q)) *
    (X.E (|φ a| / (1 - φ q)) * (|φ a| * φ q ^ n / (1 - φ q)))
  tail n m hnm := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hnm
    have hmap : ∀ j, φ (cPoch q a j) = cPoch (φ q) (φ a) j := fun j => by
      simp [cPoch, map_prod]
    show |φ (cPoch q a (n + k)) - φ (cPoch q a n)| ≤ _
    rw [hmap, hmap]
    exact euler_tail X h0 h1 (φ a) n k
  rate_small ε hε := by
    have h1q : 0 < 1 - φ q := by linarith
    set C := X.E (|φ a| / (1 - φ q)) * (X.E (|φ a| / (1 - φ q)) * (|φ a| / (1 - φ q)))
      with hC
    have hCnn : 0 ≤ C := by
      have := X.E_pos (|φ a| / (1 - φ q))
      positivity
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hε (by linarith : 0 < C + 1)) h1
    refine ⟨n, ?_⟩
    have e : X.E (|φ a| / (1 - φ q)) *
        (X.E (|φ a| / (1 - φ q)) * (|φ a| * φ q ^ n / (1 - φ q))) = C * φ q ^ n := by
      rw [hC]; ring
    rw [e]
    calc C * φ q ^ n ≤ C * (ε / (C + 1)) := by gcongr
      _ < ε := by
          rw [mul_div_assoc', div_lt_iff₀ (by linarith)]; nlinarith

/-- **The Euler product is a located cut** over any archimedean ordered field with an
`ExpLike`. -/
theorem eulerStep_located [Archimedean K] {R : Type*} [CommRing R] (X : ExpLike K)
    (φ : R →+* K) (q a : R) (h0 : 0 < φ q) (h1 : φ q < 1) :
    (eulerStep X φ q a h0 h1).realCut.Located :=
  (eulerStep X φ q a h0 h1).located

end QOU.Core.QGammaEulerBound
