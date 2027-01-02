import QOU.Core.QGammaEulerTower
import QOU.Core.ArchimedeanStep
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# QOU.Core.QGammaEulerBound — the Euler product tail, over any ordered ring

Place 1 of the q-Gamma continuation. The tail bound for `(a;q)_∞ = ∏ (1 − a qⁱ)` needs one
thing from the real place: an exponential-like map `E` with `E(x+y) = E x · E y` and
`1 + x ≤ E x`, plus the archimedean tail `qⁿ → 0`. Everything else is ordered-field algebra, so it is stated here over any
archimedean ordered commutative ring `K`, and the single archimedean statement is that `ℝ` carries such
a map (`QOU.Transcendental.Core.QGammaEulerProductRate.realExpLike`).

For `0 < q < 1`: `|cₙ₊ₖ(a) − cₙ(a)| ≤ E_a² · |a| qⁿ w` with `E_a = E(|a| w)`, `w = (1−q)⁻¹`.
The finite places `(qⁿ)` are `QOU.Core.QGammaEulerTower.eulerCut`; with the rate they give an
`AdelicStep`, so the cut of the realised stages is located.

No empirical value enters this file.
-/

namespace QOU.Core.QGammaEulerBound

open QOU.Core.QGammaTower QOU.Core.QGammaEulerTower QOU.Core.ArchimedeanStep Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The algebraic content of `exp` that the tail bound uses. -/
structure ExpLike (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  E : K → K
  E_zero : E 0 = 1
  E_add : ∀ x y, E (x + y) = E x * E y
  E_pos : ∀ x, 0 < E x
  one_add_le : ∀ x, 1 + x ≤ E x
  /-- Archimedean tail: `B qⁿ` gets below every positive tolerance for `q ∈ (0,1)`. -/
  pow_lt : ∀ {q B ε : K}, 0 < ε → 0 ≤ B → 0 < q → q < 1 → ∃ n : ℕ, B * q ^ n < ε

namespace ExpLike

variable (X : ExpLike K)

theorem E_sum {ι : Type*} (s : Finset ι) (f : ι → K) :
    X.E (∑ i ∈ s, f i) = ∏ i ∈ s, X.E (f i) := by
  change X.E (s.val.map f).sum = (s.val.map fun i => X.E (f i)).prod
  induction s.val using Multiset.induction_on with
  | empty => simp [X.E_zero]
  | cons a m ih => simp [X.E_add, ih]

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
      have := prod_le_prod₀ (s := range k) (f := fun _ => (1:K)) (g := fun i => 1 + |y i|)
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
  refine prod_le_prod₀ (fun i _ => by linarith [abs_nonneg (y i)]) fun i _ => ?_
  have := X.one_add_le |y i|
  linarith

theorem geom_tail_le {q w : K} (h0 : 0 < q) (h1 : q < 1) (hw : (1 - q) * w = 1) (n k : ℕ) :
    ∑ i ∈ range k, q ^ (n + i) ≤ q ^ n * w := by
  have e : ∑ i ∈ range k, q ^ (n + i) = q ^ n * ∑ i ∈ range k, q ^ i := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by rw [pow_add]
  rw [e]
  have hg : ∑ i ∈ range k, q ^ i ≤ w := by
    have h := geom_sum_mul_neg q k
    have h1q : 0 < 1 - q := by linarith
    have : (1 - q) * (∑ i ∈ range k, q ^ i) ≤ (1 - q) * w := by
      rw [hw]; nlinarith [pow_pos h0 k]
    exact le_of_mul_le_mul_left this h1q
  gcongr

/-- `|cₙ(a)| ≤ E(|a|/(1−q))`. -/
theorem abs_cPoch_le (X : ExpLike K) {q w : K} (h0 : 0 < q) (h1 : q < 1) (hw : (1 - q) * w = 1) (a : K) (n : ℕ) :
    |cPoch q a n| ≤ X.E (|a| * w) := by
  unfold cPoch
  rw [abs_prod]
  have hy : ∀ i, |1 - a * q ^ i| ≤ 1 + |a| * q ^ i := fun i => by
    calc |1 - a * q ^ i| ≤ |1| + |a * q ^ i| := abs_sub _ _
      _ = 1 + |a| * q ^ i := by rw [abs_mul, abs_of_pos (pow_pos h0 i)]; simp
  calc ∏ i ∈ range n, |1 - a * q ^ i| ≤ ∏ i ∈ range n, (1 + |a| * q ^ i) :=
        prod_le_prod₀ (fun _ _ => abs_nonneg _) fun i _ => hy i
    _ ≤ X.E (∑ i ∈ range n, |a| * q ^ i) := by
        rw [X.E_sum]
        exact prod_le_prod₀ (fun i _ => by positivity) fun i _ => by
          linarith [X.one_add_le (|a| * q ^ i)]
    _ ≤ X.E (|a| * w) := by
        apply X.mono
        have := geom_tail_le h0 h1 hw 0 n
        simp only [zero_add, pow_zero, one_mul] at this
        rw [← mul_sum]
        gcongr

/-- **The tail bound.** `|c_{n+k}(a) − cₙ(a)| ≤ E² · (|a| qⁿ/(1−q))`, `E = E(|a|/(1−q))`. -/
theorem euler_tail (X : ExpLike K) {q w : K} (h0 : 0 < q) (h1 : q < 1)
    (hw : (1 - q) * w = 1) (a : K) (n k : ℕ) :
    |cPoch q a (n + k) - cPoch q a n|
      ≤ X.E (|a| * w) * (X.E (|a| * w) * (|a| * q ^ n * w)) := by
  set E := X.E (|a| * w) with hE
  set s := |a| * q ^ n * w with hs
  have h1q : 0 < 1 - q := by linarith
  have hwpos : 0 < w := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  have hsnn : 0 ≤ s := by positivity
  have hsE : s ≤ |a| * w := by
    rw [hs]; gcongr
    · exact mul_le_of_le_one_right (abs_nonneg a) (pow_le_one₀ h0.le h1.le)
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
    rw [this, hs, mul_assoc]
    gcongr
    exact geom_tail_le h0 h1 hw n k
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
        mul_le_mul (abs_cPoch_le X h0 h1 hw a n) hP (abs_nonneg _) (X.E_pos _).le
    _ = E * (E * s) := by ring

/-- The rate of the tail bound. -/
def eulerRate (X : ExpLike K) (a q w : K) (n : ℕ) : K :=
  X.E (|a| * w) * (X.E (|a| * w) * (|a| * q ^ n * w))

/-- **The tail rate gets below every positive tolerance** (`qⁿ → 0`). -/
theorem eulerRate_small (X : ExpLike K) {q w : K} (a : K) (h0 : 0 < q) (h1 : q < 1)
    (hw : (1 - q) * w = 1) {ε : K} (hε : 0 < ε) : ∃ n, eulerRate X a q w n < ε := by
  have hwpos : 0 < w := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  set C := X.E (|a| * w) * (X.E (|a| * w) * (|a| * w)) with hC
  have hCnn : 0 ≤ C := by
    have := X.E_pos (|a| * w)
    positivity
  obtain ⟨n, hn⟩ := X.pow_lt hε hCnn h0 h1
  refine ⟨n, ?_⟩
  have e : eulerRate X a q w n = C * q ^ n := by unfold eulerRate; rw [hC]; ring
  rw [e]; exact hn

end QOU.Core.QGammaEulerBound
