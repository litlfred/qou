import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A variance bound from a symmetric matrix of influences

Averages `P l`, one for each coordinate `l`, act on a set of observables. `B f d` says that
coordinate `k` changes `f` by at most `d k`. Averaging over `l` removes the dependence on `l` and
adds at most `C k l * d l` to the dependence on `k`; it lowers the variance `V` by at most
`d l ^ 2`. If `C` is symmetric with row sums `α < 1`, then

  `V f ≤ (number of coordinates) * D ^ 2 / (1 - α)`   (`variance_le`)

for every `f` with `d = D` constant. The reason: write `d = v - C v`. One average replaces `v` by
`v - d l • 1_l`, and the quadratic form `∑ v k * (v - C v) k` drops by at least `d l ^ 2`. So it
pays for all the variance that the averages remove, in any order. This is Dobrushin's uniqueness
argument with the quadratic form in place of the usual sum over paths.

`odds_bound`: if two probabilities have odds within a factor `1 / r ^ 2`, they differ by at most
`(1 - r) / (1 + r)`.
-/

namespace InfluenceVariance

open Finset

/-- Two probabilities `p / (p + q)` whose odds differ by at most a factor `1 / r ^ 2`. -/
theorem odds_bound {r p q p' q' : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hp' : 0 ≤ p') (hq' : 0 ≤ q') (h : 0 < p + q) (h' : 0 < p' + q')
    (hodds : r ^ 2 * (p * q') ≤ p' * q) :
    p / (p + q) - p' / (p' + q') ≤ (1 - r) / (1 + r) := by
  rw [div_sub_div _ _ h.ne' h'.ne', div_le_div_iff₀ (mul_pos h h') (by linarith)]
  set X := p * q' with hX
  set Y := p' * q with hY
  have hX0 : 0 ≤ X := mul_nonneg hp hq'
  have hY0 : 0 ≤ Y := mul_nonneg hp' hq
  set S := p * p' + q * q' with hS
  have hS0 : 0 ≤ S := add_nonneg (mul_nonneg hp hp') (mul_nonneg hq hq')
  have hS2 : 4 * (X * Y) ≤ S ^ 2 := by
    have : S ^ 2 - 4 * (X * Y) = (p * p' - q * q') ^ 2 := by rw [hS, hX, hY]; ring
    linarith [sq_nonneg (p * p' - q * q')]
  -- it is enough that `2 (r X - Y) ≤ (1 - r) S`
  have key : 2 * (r * X - Y) ≤ (1 - r) * S := by
    by_cases hc : r * X ≤ Y
    · nlinarith [mul_nonneg (sub_nonneg.2 hr1) hS0]
    · have hc' : Y ≤ r * X := (not_le.1 hc).le
      refine le_of_sq_le_sq ?_ (mul_nonneg (sub_nonneg.2 hr1) hS0)
      have h1 : (r * X - Y) ^ 2 ≤ (1 - r) ^ 2 * (X * Y) := by
        have h2 : 0 ≤ (Y - r ^ 2 * X) * (X - Y) :=
          mul_nonneg (by linarith) (by nlinarith)
        linarith [show (1 - r) ^ 2 * (X * Y) - (r * X - Y) ^ 2 = (Y - r ^ 2 * X) * (X - Y) by ring]
      have h3 := mul_le_mul_of_nonneg_left hS2 (sq_nonneg (1 - r))
      nlinarith
  have e1 : (p * (p' + q') - (p + q) * p') * (1 + r) = (X - Y) * (1 + r) := by rw [hX, hY]; ring
  have e2 : (1 - r) * ((p + q) * (p' + q')) = (1 - r) * (X + Y + S) := by rw [hX, hY, hS]; ring
  rw [e1, e2]
  linarith

/-- The influence bound is subadditive: `n` factors `r` count at most `n` times. -/
theorem influence_pow {r : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1) (n : ℕ) :
    (1 - r ^ n) / (1 + r ^ n) ≤ n * ((1 - r) / (1 + r)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h0 : 0 < r ^ n := pow_pos hr0 n
    have h1 : r ^ n ≤ 1 := pow_le_one₀ hr0.le hr1
    refine le_trans ?_ ((add_le_add_right ih ((1 - r) / (1 + r))).trans (by push_cast; linarith))
    rw [pow_succ]
    generalize r ^ n = s at h0 h1
    rw [div_add_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
    have : 0 ≤ (1 - s * r) * ((1 - s) * (1 - r)) :=
      mul_nonneg (sub_nonneg.2 (mul_le_one₀ h1 hr0.le hr1)) (mul_nonneg (by linarith) (by linarith))
    linarith [show ((1 - s) * (1 + r) + (1 + s) * (1 - r)) * (1 + s * r) -
      (1 - s * r) * ((1 + s) * (1 + r)) = (1 - s * r) * ((1 - s) * (1 - r)) by ring]

/-- Two weighted averages of the same function, `x / z` and `x' / z'`. The function lies between `a`
and `a + d`; `p, q` and `p', q'` are the integrals of its distances to the two ends. -/
theorem abs_avg_sub_avg {r κ a d p q p' q' x z x' z' : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1) (hκ : 0 < κ)
    (hd : 0 ≤ d) (hz : 0 < z) (hz' : 0 < z') (hp : 0 ≤ p) (hq : 0 ≤ q) (hp' : 0 ≤ p') (hq' : 0 ≤ q')
    (ep : p = x - a * z) (eq : q = (a + d) * z - x) (ep' : p' = x' - a * z')
    (eq' : q' = (a + d) * z' - x') (h1 : r * (κ * p) ≤ p') (h2 : r * p' ≤ κ * p)
    (h3 : r * (κ * q) ≤ q') (h4 : r * q' ≤ κ * q) :
    |x / z - x' / z'| ≤ (1 - r) / (1 + r) * d := by
  have s1 : p + q = d * z := by rw [ep, eq]; ring
  have s2 : p' + q' = d * z' := by rw [ep', eq']; ring
  rcases hd.eq_or_lt with h0 | h0
  · subst h0
    have e1 : p = 0 := by nlinarith
    have e2 : p' = 0 := by nlinarith
    have e3 : x / z = a := by rw [div_eq_iff hz.ne']; linarith
    have e4 : x' / z' = a := by rw [div_eq_iff hz'.ne']; linarith
    rw [e3, e4]; simp
  have e1 : x / z = a + d * (p / (p + q)) := by
    rw [s1, ← mul_div_assoc, mul_div_mul_left _ _ h0.ne', div_eq_iff hz.ne', add_mul,
      div_mul_cancel₀ _ hz.ne']
    linarith
  have e2 : x' / z' = a + d * (p' / (p' + q')) := by
    rw [s2, ← mul_div_assoc, mul_div_mul_left _ _ h0.ne', div_eq_iff hz'.ne', add_mul,
      div_mul_cancel₀ _ hz'.ne']
    linarith
  have t1 : 0 < p + q := by rw [s1]; positivity
  have t2 : 0 < p' + q' := by rw [s2]; positivity
  have o1 : r ^ 2 * (p * q') ≤ p' * q := by
    have := mul_le_mul h1 h4 (by positivity) hp'
    exact le_of_mul_le_mul_left (by linarith [this]) hκ
  have o2 : r ^ 2 * (p' * q) ≤ p * q' := by
    have := mul_le_mul h2 h3 (by positivity) (by positivity)
    exact le_of_mul_le_mul_left (by linarith [this]) hκ
  have b1 := odds_bound hr0 hr1 hp hq hp' hq' t1 t2 o1
  have b2 := odds_bound hr0 hr1 hp' hq' hp hq t2 t1 o2
  rw [e1, e2, show a + d * (p / (p + q)) - (a + d * (p' / (p' + q'))) =
    (p / (p + q) - p' / (p' + q')) * d by ring, abs_mul, abs_of_pos h0]
  exact mul_le_mul_of_nonneg_right (abs_le.2 ⟨by linarith, b1⟩) h0.le

variable {E : Type*} [Fintype E] [DecidableEq E]

/-- The total variation of a function of many coordinates is at most the sum over coordinates. -/
theorem abs_sub_le_sum {G : Type*} (F : (E → G) → ℝ) (d : E → ℝ)
    (h : ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ d k) (U U' : E → G) :
    |F U - F U'| ≤ ∑ k, d k := by
  have key : ∀ s : Finset E, |F U - F fun j => if j ∈ s then U' j else U j| ≤ ∑ k ∈ s, d k := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert k s hk ih =>
      rw [sum_insert hk, add_comm]
      refine (abs_sub_le _ (F fun j => if j ∈ s then U' j else U j) _).trans (add_le_add ih ?_)
      exact h k _ _ fun j hj => by simp [hj]
  simpa using key univ


/-- `v - C v`. -/
def res (C : E → E → ℝ) (v : E → ℝ) (k : E) : ℝ := v k - ∑ l, C k l * v l

/-- The quadratic form of `1 - C`. -/
def form (C : E → E → ℝ) (v : E → ℝ) : ℝ := ∑ k, v k * res C v k

variable {C : E → E → ℝ} (hsymm : ∀ k l, C k l = C l k) (hC : ∀ k l, 0 ≤ C k l) {α : ℝ}
  (hrow : ∀ k, ∑ l, C k l = α)

include hsymm hC hrow in
theorem le_form (v : E → ℝ) : (1 - α) * ∑ k, v k ^ 2 ≤ form C v := by
  have h1 : ∑ k, ∑ l, C k l * (v k * v l) ≤ ∑ k, ∑ l, C k l * ((v k ^ 2 + v l ^ 2) / 2) :=
    sum_le_sum fun k _ => sum_le_sum fun l _ => mul_le_mul_of_nonneg_left
      (by nlinarith [sq_nonneg (v k - v l)]) (hC k l)
  have h2 : ∑ k, ∑ l, C k l * v k ^ 2 = α * ∑ k, v k ^ 2 := by
    rw [mul_sum]; exact sum_congr rfl fun k _ => by rw [← sum_mul, hrow]
  have h3 : ∑ k, ∑ l, C k l * v l ^ 2 = α * ∑ k, v k ^ 2 := by
    rw [sum_comm, ← h2]
    exact sum_congr rfl fun k _ => sum_congr rfl fun l _ => by rw [hsymm]
  have h4 : ∑ k, ∑ l, C k l * ((v k ^ 2 + v l ^ 2) / 2) = α * ∑ k, v k ^ 2 := by
    have : ∀ k, ∑ l, C k l * ((v k ^ 2 + v l ^ 2) / 2) =
        (∑ l, C k l * v k ^ 2 + ∑ l, C k l * v l ^ 2) / 2 := fun k => by
      rw [← sum_add_distrib, sum_div]; exact sum_congr rfl fun l _ => by ring
    rw [sum_congr rfl fun k _ => this k, ← sum_div, sum_add_distrib, h2, h3]; ring
  have h5 : form C v = ∑ k, v k ^ 2 - ∑ k, ∑ l, C k l * (v k * v l) := by
    rw [form, ← sum_sub_distrib]
    refine sum_congr rfl fun k _ => ?_
    rw [res, mul_sub, mul_sum]; congr 1
    · ring
    · exact sum_congr rfl fun l _ => by ring
  rw [h5]; linarith

theorem res_step (v : E → ℝ) (a : ℝ) (l k : E) :
    res C (fun j => v j - if j = l then a else 0) k =
      res C v k - (if k = l then a else 0) + C k l * a := by
  have : ∑ j, C k j * (v j - if j = l then a else 0) = ∑ j, C k j * v j - C k l * a := by
    simp only [mul_sub, sum_sub_distrib, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]
  rw [res, res, this]; ring

include hsymm hC in
/-- One average pays for itself. -/
theorem form_step (v : E → ℝ) (l : E) :
    form C (fun j => v j - if j = l then res C v l else 0) ≤ form C v - res C v l ^ 2 := by
  set a := res C v l with ha
  have h1 : form C (fun j => v j - if j = l then a else 0) =
      form C v - a * v l + a * ∑ k, C l k * v k - a ^ 2 + a ^ 2 - C l l * a ^ 2 := by
    have h2 : ∀ k, (v k - if k = l then a else 0) *
        (res C v k - (if k = l then a else 0) + C k l * a) = v k * res C v k + a * (C l k * v k) -
          (if k = l then v k * a + a * res C v k - a ^ 2 + a * (C k l * a) else 0) := fun k => by
      rw [hsymm l k]; split_ifs <;> ring
    rw [form, sum_congr rfl fun k _ => by rw [res_step, h2], sum_sub_distrib, sum_add_distrib,
      ← mul_sum, sum_ite_eq' univ l, if_pos (mem_univ l), ← ha, form]
    ring
  have h3 : a = v l - ∑ k, C l k * v k := ha
  rw [h1]
  have h4 : 0 ≤ C l l * a ^ 2 := mul_nonneg (hC l l) (sq_nonneg a)
  linarith [show a * v l - a * ∑ k, C l k * v k = a ^ 2 by rw [← mul_sub, ← h3, sq]]

include hsymm hC hrow in
/-- **The variance of an observable with bounded dependence on every coordinate.** -/
theorem variance_le (hα : α < 1) {F : Type*} (V : F → ℝ) (B : F → (E → ℝ) → Prop)
    (P : E → F → F) (hB0 : ∀ f d, B f d → ∀ k, 0 ≤ d k)
    (hmono : ∀ f d d', B f d → (∀ k, d k ≤ d' k) → B f d')
    (hV : ∀ f d l, B f d → V f ≤ d l ^ 2 + V (P l f))
    (hP : ∀ f d l, B f d → B (P l f) fun k => (if k = l then 0 else d k) + C k l * d l)
    (hend : ∀ f d, B f d → V f ≤ (∑ k, d k) ^ 2) {D : ℝ} {f : F} (hf : B f fun _ => D) :
    V f ≤ Fintype.card E * D ^ 2 / (1 - α) := by
  have hα' : 0 < 1 - α := by linarith
  rcases isEmpty_or_nonempty E with hE | hE
  · have := hend f _ hf
    simpa using this
  have hn : (0 : ℝ) < Fintype.card E := Nat.cast_pos.2 Fintype.card_pos
  have hn1 : (1 : ℝ) ≤ Fintype.card E := Nat.one_le_cast.2 Fintype.card_pos
  have hα0 : 0 ≤ α := hE.elim fun k => by rw [← hrow k]; exact sum_nonneg fun _ _ => hC _ _
  set n : ℝ := (Fintype.card E : ℝ) with hndef
  set q : ℝ := 1 - (1 - α) / n with hq
  have hq0 : 0 ≤ q := by
    have : (1 - α) / n ≤ 1 := (div_le_one hn).2 (by linarith)
    rw [hq]; linarith
  have hq1 : q < 1 := by have := div_pos hα' hn; rw [hq]; linarith
  -- the variance is at most `(1 + n q ^ m) * form`
  have key : ∀ (m : ℕ) (f : F) (v : E → ℝ), B f (res C v) → V f ≤ (1 + n * q ^ m) * form C v := by
    intro m
    induction m with
    | zero =>
      intro f v hf
      have h1 := hend f _ hf
      have h2 : ∑ k, res C v k = (1 - α) * ∑ k, v k := by
        have : ∑ k, ∑ l, C k l * v l = α * ∑ k, v k := by
          rw [sum_comm, mul_sum]
          refine sum_congr rfl fun l _ => ?_
          rw [← sum_mul, sum_congr rfl fun k _ => hsymm k l, hrow]
        simp only [res, sum_sub_distrib, this]; ring
      have h3 : (∑ k, v k) ^ 2 ≤ n * ∑ k, v k ^ 2 := by
        have := sq_sum_le_card_mul_sum_sq (s := (univ : Finset E)) (f := v)
        rwa [card_univ] at this
      have h4 := le_form hsymm hC hrow v
      have h5 : 0 ≤ ∑ k, v k ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
      have h6 : 0 ≤ form C v := (mul_nonneg hα'.le h5).trans h4
      rw [h2, mul_pow] at h1
      calc V f ≤ (1 - α) ^ 2 * (∑ k, v k) ^ 2 := h1
        _ ≤ (1 - α) ^ 2 * (n * ∑ k, v k ^ 2) := mul_le_mul_of_nonneg_left h3 (sq_nonneg _)
        _ = (1 - α) * n * ((1 - α) * ∑ k, v k ^ 2) := by ring
        _ ≤ (1 - α) * n * form C v := mul_le_mul_of_nonneg_left h4 (by positivity)
        _ ≤ (1 + n * q ^ 0) * form C v := by
          refine mul_le_mul_of_nonneg_right ?_ h6
          rw [pow_zero]; nlinarith
    | succ m ih =>
      intro f v hf
      obtain ⟨l, -, hl⟩ := exists_max_image (univ : Finset E) (fun k => res C v k)
        univ_nonempty
      set a := res C v l with ha
      have ha0 : 0 ≤ a := hB0 f _ hf l
      -- the largest entry carries a fixed share of the form
      have h1 : form C v ≤ n * a ^ 2 / (1 - α) := by
        have h2 : ∑ k, res C v k ^ 2 ≤ n * a ^ 2 := by
          refine (sum_le_sum fun k _ => pow_le_pow_left₀ (hB0 f _ hf k)
            (hl k (mem_univ k)) 2).trans ?_
          rw [sum_const, card_univ, nsmul_eq_mul]
        have h3 := le_form hsymm hC hrow v
        have h4 : (1 - α) * (2 * form C v) ≤
            (1 - α) * ((1 - α) * ∑ k, v k ^ 2) + ∑ k, res C v k ^ 2 := by
          rw [form, mul_sum, mul_sum, mul_sum, mul_sum, ← sum_add_distrib]
          exact sum_le_sum fun k _ => by nlinarith [sq_nonneg ((1 - α) * v k - res C v k)]
        rw [le_div_iff₀ hα']
        have h5 := mul_le_mul_of_nonneg_left h3 hα'.le
        linarith
      have h1' : (1 - q) * form C v ≤ a ^ 2 := by
        have h2 := mul_le_mul_of_nonneg_left h1 (div_nonneg hα'.le hn.le)
        have h3 : (1 - α) / n * (n * a ^ 2 / (1 - α)) = a ^ 2 := by
          rw [div_mul_div_comm, div_eq_iff (mul_pos hn hα').ne']; ring
        rw [h3] at h2
        rwa [show 1 - q = (1 - α) / n by rw [hq]; ring]
      have hstep : B (P l f) (res C fun j => v j - if j = l then a else 0) := by
        refine hmono _ _ _ (hP f _ l hf) fun k => ?_
        rw [res_step]
        by_cases hk : k = l
        · subst hk; simp [ha]
        · simp [hk, ha]
      have h6 := ih _ _ hstep
      have h7 := form_step hsymm hC v l
      have h8 := hV f _ l hf
      have h9 : 0 ≤ n * q ^ m := by positivity
      have h10 := mul_le_mul_of_nonneg_left h7 (by linarith : 0 ≤ 1 + n * q ^ m)
      have h11 := mul_le_mul_of_nonneg_left h1' h9
      calc V f ≤ a ^ 2 + (1 + n * q ^ m) * (form C v - a ^ 2) := by linarith
        _ = (1 + n * q ^ m) * form C v - n * q ^ m * a ^ 2 := by ring
        _ ≤ (1 + n * q ^ m) * form C v - n * q ^ m * ((1 - q) * form C v) := by linarith
        _ = (1 + n * q ^ (m + 1)) * form C v := by ring
  -- start from a constant vector
  let v : E → ℝ := fun _ => D / (1 - α)
  have hv : ∀ k, res C v k = D := fun k => by
    change D / (1 - α) - ∑ l, C k l * (D / (1 - α)) = D
    rw [← sum_mul, hrow, ← one_sub_mul, ← mul_div_assoc, div_eq_iff hα'.ne']; ring
  have hform : form C v = n * D ^ 2 / (1 - α) := by
    rw [form, sum_congr rfl fun k _ => by rw [hv k]]
    change ∑ _k : E, D / (1 - α) * D = _
    rw [sum_const, card_univ, nsmul_eq_mul]
    ring
  have hbound := fun m => key m f v (hmono f _ _ hf fun k => (hv k).ge)
  rw [hform] at hbound
  set M := n * D ^ 2 / (1 - α) with hM
  have hM0 : 0 ≤ M := by positivity
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (div_pos hε (by positivity : 0 < n * M + 1)) hq1
  have h12 : q ^ m * (n * M + 1) < ε := (lt_div_iff₀ (by positivity)).1 hm
  have h13 : 0 ≤ q ^ m := pow_nonneg hq0 m
  have := hbound m
  nlinarith

end InfluenceVariance
