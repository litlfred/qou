import MathlibExt.QStep
import QOU.Core.QRothe
import QOU.MassTheory.MTower.ColourFidelity

/-!
# The binding cost read on a strand of any degree

Algebra of the binding cost for a strand `Y` of degree `k` whose crossing has two eigenvalues.
Any commutative ring; no measured value, no positivity, no infinite sum.

**Human statement.** Let a word act on `n` strands, each of colour `j`. Semisimple decomposition
gives channels `μ` with quantum dimension `D μ`, multiplicity `d μ` and channel trace `t μ`, and
`N = Σ D d` is the value of the `n` closed strands. The chart `x` of the word is the ratio
`(Σ D t)² / (N · Σ D t² / d)`. The cost is `Σ_j w_j (f(x_j) − f(1))` for a slot function `f`.

* `chart_eq_one_of_scalar`: if every channel has the same mean eigenvalue, then `x = 1`.
  In particular (`chart_one_strand`) `x = 1` on one strand, so the cost is zero there.
* `chart_smul`: multiplying the word by a unit does not change `x`. So the scale of the crossing
  cancels for a braid word, and so does the colour part of a quark strand on the colour singlet.
* `strandCost_eq_zero`, `linkCost_append`: the cost is zero when every chart is one, and the cost
  of a list of pieces adds.
* `oneRow_degree_two`, `strandCost_degree_two`: at degree two the one-row dimensions are `[j+1]`,
  and the cost is the sum with the colour weights of `ColourFidelity`.
* `singlet_degree_two`, `singlet_degree_three`: three strands in the channel `(1,1,1)` have
  dimension `0` at degree two and `1` at degree three.
* `chart_one_crossing`: one crossing on two strands, whose closure is the unknot, has
  `x · ([k]² + q^{2k} − 1) = q^{2k}`. So the cost depends on the word on its `n` strands, not only
  on the link.
* `slot_trunc_eq_exterior`: the slot product cut after `k` levels is
  `Σ_i x^i p^{i²} [k choose i]_{p²}`, the exterior states of a strand of degree `k`.

Semisimplicity, the channel data of a given word and the choice of `f` are inputs, not results.

-- Ref: [leitner2026] docs/audits/2027-01-01-binding-cost-of-a-strand.md
-- Ref: [gasper-rahman-2004] Ex. 1.2(vi), through `QOU.Core.QRothe.rothe`.
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QStep QOU.MTower.ColourFidelity

variable {R : Type*} [CommRing R]

/-! ### The chart of a word, from its channels -/

section Chart

variable {ι : Type*} (s : Finset ι) (D d dinv t : ι → R) (N x : R)

/-- `x` is the chart of the channel data: `x · (N · Σ D t² / d) = (Σ D t)²`. -/
def IsChart : Prop := x * (N * ∑ i ∈ s, D i * t i ^ 2 * dinv i) = (∑ i ∈ s, D i * t i) ^ 2

variable {s D d dinv t N x}

/-- If the word has one mean eigenvalue `c` on all channels, its chart is `1`. -/
theorem chart_eq_one_of_scalar (hd : ∀ i ∈ s, d i * dinv i = 1) (hN : ∑ i ∈ s, D i * d i = N)
    {c : R} (ht : ∀ i ∈ s, t i = c * d i) (hu : IsUnit N) (hc : IsUnit c)
    (hx : IsChart s D dinv t N x) : x = 1 := by
  have h1 : ∑ i ∈ s, D i * t i = c * N := by
    rw [← hN, mul_sum]
    exact sum_congr rfl fun i hi => by rw [ht i hi]; ring
  have h2 : ∑ i ∈ s, D i * t i ^ 2 * dinv i = c ^ 2 * N := by
    rw [← hN, mul_sum]
    refine sum_congr rfl fun i hi => ?_
    rw [ht i hi]
    linear_combination (c ^ 2 * D i * d i) * hd i hi
  unfold IsChart at hx
  rw [h1, h2] at hx
  have hunit : IsUnit ((c * N) ^ 2) := (hc.mul hu).pow 2
  refine hunit.mul_right_cancel ?_
  linear_combination hx

/-- **One strand.** There is one channel, of multiplicity one: the chart is `1`. -/
theorem chart_one_strand {δ c y : R} (hδ : IsUnit δ) (hc : IsUnit c)
    (hx : IsChart (univ : Finset Unit) (fun _ => δ) (fun _ => 1) (fun _ => c) δ y) : y = 1 :=
  chart_eq_one_of_scalar (d := fun _ => 1) (by simp) (by simp) (by simp) hδ hc hx

/-- A unit multiple of the word has the same chart. -/
theorem chart_smul {u : R} (hu : IsUnit u) :
    IsChart s D dinv (fun i => u * t i) N x ↔ IsChart s D dinv t N x := by
  have h1 : ∑ i ∈ s, D i * (u * t i) = u * ∑ i ∈ s, D i * t i := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
  have h2 : ∑ i ∈ s, D i * (u * t i) ^ 2 * dinv i = u ^ 2 * ∑ i ∈ s, D i * t i ^ 2 * dinv i := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
  unfold IsChart
  rw [h1, h2]
  constructor
  · intro h
    refine (hu.pow 2).mul_left_cancel ?_
    linear_combination h
  · intro h
    linear_combination u ^ 2 * h

end Chart

/-! ### The cost -/

/-- The cost of a word with charts `x j`, weights `w j` and slot function `f`, on the colours `J`. -/
def strandCost (J : Finset ℕ) (w : ℕ → R) (f : R → R) (x : ℕ → R) : R :=
  ∑ j ∈ J, w j * (f (x j) - f 1)

/-- The cost of a list of pieces is the sum of their costs. -/
def linkCost (J : Finset ℕ) (w : ℕ → R) (f : R → R) (pieces : List (ℕ → R)) : R :=
  (pieces.map (strandCost J w f)).sum

theorem strandCost_eq_zero (J : Finset ℕ) (w : ℕ → R) (f : R → R) {x : ℕ → R}
    (hx : ∀ j ∈ J, x j = 1) : strandCost J w f x = 0 :=
  sum_eq_zero fun j hj => by rw [hx j hj, sub_self, mul_zero]

theorem linkCost_append (J : Finset ℕ) (w : ℕ → R) (f : R → R) (A B : List (ℕ → R)) :
    linkCost J w f (A ++ B) = linkCost J w f A + linkCost J w f B := by
  simp [linkCost]

theorem linkCost_singleton (J : Finset ℕ) (w : ℕ → R) (f : R → R) (x : ℕ → R) :
    linkCost J w f [x] = strandCost J w f x := by
  simp [linkCost]

/-! ### Dimensions and weights -/

variable (q qi : R)

/-- `S` is the sequence of one-row dimensions at degree `k`:
`S 0 = 1` and `[j+1] S (j+1) = [k+j] S j`. -/
def IsOneRow (k : ℕ) (S : ℕ → R) : Prop :=
  S 0 = 1 ∧ ∀ j, qIntSym q qi (j + 1) * S (j + 1) = qIntSym q qi (k + j) * S j

variable {q qi}

/-- Non-vacuity: the sequence `[j+1]` is a one-row sequence at degree two, over any ring. -/
theorem isOneRow_two : IsOneRow q qi 2 (fun j => qIntSym q qi (j + 1)) := by
  refine ⟨by simp [qIntSym], fun j => ?_⟩
  beta_reduce
  rw [show 2 + j = j + 1 + 1 by omega]
  ring

/-- At degree two the one-row dimension of colour `j` is `[j+1]`. -/
theorem oneRow_degree_two (hu : ∀ j, IsUnit (qIntSym q qi (j + 1))) {S : ℕ → R}
    (hS : IsOneRow q qi 2 S) (j : ℕ) : S j = qIntSym q qi (j + 1) := by
  induction j with
  | zero => rw [hS.1]; simp [qIntSym]
  | succ j ih =>
    refine (hu j).mul_left_cancel ?_
    rw [hS.2 j, ih, show 2 + j = j + 1 + 1 by omega]
    ring

/-- `(q − q̄) [n] = qⁿ − q̄ⁿ`. -/
theorem sub_mul_qIntSym (n : ℕ) : (q - qi) * qIntSym q qi n = q ^ n - qi ^ n := by
  rw [qIntSym]
  have h := (Commute.all q qi).geom_sum₂_mul n
  rw [← h, mul_comm]

/-- At degree two the weight `S j / [2]^j` is the colour weight of the present binding cost. -/
theorem weight_degree_two (hh : IsUnit (q - qi)) (hu : ∀ j, IsUnit (qIntSym q qi (j + 1)))
    {S : ℕ → R} (hS : IsOneRow q qi 2 S) (j : ℕ) :
    S j * Ring.inverse ((q + qi) ^ j) = colourWeight q qi j := by
  rw [oneRow_degree_two hu hS, colourWeight, ← sub_mul_qIntSym]
  have e := Ring.mul_inverse_cancel _ hh
  linear_combination (-(qIntSym q qi (j + 1) * Ring.inverse ((q + qi) ^ j))) * e

/-- **Reduction to the present formula.** At degree two the cost is the sum with the colour
weights `w_j = [j+1]/[2]^j`. -/
theorem strandCost_degree_two (hh : IsUnit (q - qi)) (hu : ∀ j, IsUnit (qIntSym q qi (j + 1)))
    {S : ℕ → R} (hS : IsOneRow q qi 2 S) (J : Finset ℕ) (f : R → R) (x : ℕ → R) :
    strandCost J (fun j => S j * Ring.inverse ((q + qi) ^ j)) f x =
      ∑ j ∈ J, colourWeight q qi j * (f (x j) - f 1) :=
  sum_congr rfl fun j _ => by beta_reduce; rw [weight_degree_two hh hu hS]

/-! ### The singlet of three strands -/

variable (q qi) in
/-- `E` is the dimension of the channel `(1,1,1)` at degree `k`: `[2][3] E = [k][k−1][k−2]`. -/
def IsThreeColumn (k : ℕ) (E : R) : Prop :=
  qIntSym q qi 2 * qIntSym q qi 3 * E =
    qIntSym q qi k * qIntSym q qi (k - 1) * qIntSym q qi (k - 2)

theorem singlet_degree_two (h2 : IsUnit (qIntSym q qi 2)) (h3 : IsUnit (qIntSym q qi 3)) {E : R}
    (hE : IsThreeColumn q qi 2 E) : E = 0 := by
  refine (h2.mul h3).mul_left_cancel ?_
  rw [hE]
  simp [qIntSym]

theorem singlet_degree_three (h2 : IsUnit (qIntSym q qi 2)) (h3 : IsUnit (qIntSym q qi 3)) {E : R}
    (hE : IsThreeColumn q qi 3 E) : E = 1 := by
  refine (h2.mul h3).mul_left_cancel ?_
  rw [hE]
  simp [qIntSym, mul_comm]

/-! ### One crossing on two strands -/

/-- **One crossing.** On two strands of degree `k`, with `δ = [k]` and `A = q^k`, the two channels
have dimensions `S`, `L` with `S + L = δ²` and `q S − q̄ L = A δ` (the closed crossing), and
eigenvalues `q`, `−q̄`. The chart satisfies `x (δ² + A² − 1) = A²`, although the closure is the
unknot. -/
theorem chart_one_crossing (hqq : q * qi = 1) {δ A S L x : R} (hδ : IsUnit δ)
    (hδA : (q - qi) * δ * A = A ^ 2 - 1) (hdim : S + L = δ ^ 2) (hcurl : q * S - qi * L = A * δ)
    (hx : IsChart (univ : Finset Bool) (cond · S L) (fun _ => 1) (cond · q (-qi)) (δ ^ 2) x) :
    x * (δ ^ 2 + A ^ 2 - 1) = A ^ 2 := by
  simp only [IsChart, Fintype.sum_bool, cond_true, cond_false] at hx
  have hsq : S * q ^ 2 + L * qi ^ 2 = (q - qi) * (A * δ) + δ ^ 2 := by
    rw [← hcurl, ← hdim]
    linear_combination (S + L) * hqq
  have hx' : x * (δ ^ 2 * ((q - qi) * (A * δ) + δ ^ 2)) = (A * δ) ^ 2 := by
    rw [← hsq, ← hcurl]
    linear_combination hx
  refine (hδ.pow 2).mul_left_cancel ?_
  linear_combination hx' - x * δ ^ 2 * hδA

/-- The same with `δ = [k]` and `A = q^k`: `x ([k]² + q^{2k} − 1) = q^{2k}`. -/
theorem chart_one_crossing_degree (hqq : q * qi = 1) (k : ℕ) {S L x : R}
    (hδ : IsUnit (qIntSym q qi k)) (hdim : S + L = qIntSym q qi k ^ 2)
    (hcurl : q * S - qi * L = q ^ k * qIntSym q qi k)
    (hx : IsChart (univ : Finset Bool) (cond · S L) (fun _ => 1) (cond · q (-qi)) (qIntSym q qi k ^ 2) x) :
    x * (qIntSym q qi k ^ 2 + (q ^ k) ^ 2 - 1) = (q ^ k) ^ 2 := by
  refine chart_one_crossing hqq hδ ?_ hdim hcurl hx
  have h1 : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hqq, one_pow]
  rw [sub_mul_qIntSym]
  linear_combination -h1

/-! ### The slot, cut after `k` levels -/

/-- `i² = i + 2 · tri i`. -/
theorem sq_eq_add_two_tri (i : ℕ) : i ^ 2 = i + 2 * QOU.Core.QRothe.tri i := by
  induction i with
  | zero => simp
  | succ i ih => rw [QOU.Core.QRothe.tri_succ]; linarith [ih, show (i + 1) ^ 2 = i ^ 2 + 2 * i + 1 by ring]

/-- **The slot product cut after `k` levels is the exterior-state sum of a strand of degree `k`.**
With `p = q⁻¹`: `Π_{m<k} (1 + y p^{2m+1}) = Σ_{i ≤ k} p^{i²} [k choose i]_{p²} yⁱ`. -/
theorem slot_trunc_eq_exterior (p y : R) (k : ℕ) :
    ∏ m ∈ range k, (1 + y * p ^ (2 * m + 1)) =
      ∑ i ∈ range (k + 1), p ^ (i ^ 2) * QOU.Core.QRothe.gauss (p ^ 2) k i * y ^ i := by
  have h := QOU.Core.QRothe.rothe (p ^ 2) (-(y * p)) k
  have hl : QOU.Core.QGammaTower.cPoch (p ^ 2) (-(y * p)) k =
      ∏ m ∈ range k, (1 + y * p ^ (2 * m + 1)) :=
    prod_congr rfl fun m _ => by rw [← pow_mul, pow_succ]; ring
  rw [← hl, h]
  refine sum_congr rfl fun i _ => ?_
  have hs : ((-1 : R) ^ i) * (-1) ^ i = 1 := by rw [← mul_pow]; simp
  rw [sq_eq_add_two_tri, pow_add, pow_mul, neg_pow (y * p), mul_pow]
  linear_combination ((p ^ 2) ^ QOU.Core.QRothe.tri i * QOU.Core.QRothe.gauss (p ^ 2) k i *
    (y ^ i * p ^ i)) * hs

end QOU.MTower.StrandBindingCost
