import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# One closed turn per face in the fourth power of a Hodge–Dirac operator

`D = d + d'` on the cells of a complex; the entries of `d` carry phases, and `d'` carries the inverse
phases, so that `d i k * d' k i = c i k` is the same with and without phases. The trace of a power is
the sum over the closed walks on the cells (`walk₂`, `walk₄`). Commutative ring, no fractions.

* `face_telescope`, `face_map`: round a face with any number `p` of corners the face map after the
  coboundary is `(H - 1)` times the value at the first corner.
* `trace_square`: no phase in `tr (d d')`, hence none in `tr D²` (`trace_dirac_square`).
* `trace_rest`: if two cells share at most one cell below them, `tr ((d d')²)` has no phase.
* `trace_faces`: `tr (d² d'²) = ∑ (2 - H - H⁻¹)`.
* `trace_dirac_four`: `tr D⁴ = 4 ∑ (2 - H - H⁻¹)` plus a number without phases.
* `signed_trace_zero`: with the sign of the degree every power `D^(2m)`, `m ≥ 1`, has trace zero.
* `charge_pairs`: the exact sum over `r` letters of charge `1/r` and one of charge `-1`.
* `pure_gauge_not_seen`: a phase that is pure gauge is not seen by any power.
* `touch_weight`: what one touch of light costs in `q⁻¹ N + (1 - q⁻¹) P`.

Note: `docs/audits/2027-01-02-why-exactly-one-vacuum-pair.md`.
-/

namespace QOU.Electromagnetism.OneTurnPerFace

open Finset

variable {R : Type*} [CommRing R]

/-- Transport along the corners: `∑ P_i (u_i φ_{i+1} - φ_i)` telescopes. -/
theorem face_telescope (u φ : ℕ → R) (p : ℕ) :
    ∑ i ∈ range p, (∏ j ∈ range i, u j) * (u i * φ (i + 1) - φ i)
      = (∏ j ∈ range p, u j) * φ p - φ 0 := by
  induction p with
  | zero => simp
  | succ p ih => rw [sum_range_succ, ih, prod_range_succ]; ring

/-- A face with any number of corners: curvature is `(H - 1)` at the first corner. -/
theorem face_map (u φ : ℕ → R) (p : ℕ) (hp : φ p = φ 0) :
    ∑ i ∈ range p, (∏ j ∈ range i, u j) * (u i * φ (i + 1) - φ i)
      = ((∏ j ∈ range p, u j) - 1) * φ 0 := by
  rw [face_telescope, hp]; ring

variable {n : Type*} [Fintype n]

/-- The sum over the closed walks of two steps: the trace of a product. -/
def walk₂ (a b : n → n → R) : R := ∑ i, ∑ k, a i k * b k i

/-- The sum over the closed walks of four steps: the trace of a product of four. -/
def walk₄ (a b c e : n → n → R) : R := ∑ i, ∑ j, ∑ k, ∑ l, a i j * b j k * c k l * e l i

theorem walk₂_comm (a b : n → n → R) : walk₂ a b = walk₂ b a := by
  rw [walk₂, sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => mul_comm _ _

/-- A closed walk may begin at any of its steps. -/
theorem walk₄_rot (a b c e : n → n → R) : walk₄ a b c e = walk₄ b c e a := by
  rw [walk₄, sum_comm]
  refine sum_congr rfl fun j _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun k _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun l _ => sum_congr rfl fun i _ => by ring

/-- No phase in `tr (d d')`. -/
theorem trace_square (d d' c : n → n → R) (h : ∀ i k, d i k * d' k i = c i k) :
    walk₂ d d' = ∑ i, ∑ k, c i k := by simp only [walk₂, h]

/-- `a` raises the degree by `s`. -/
def Raises (deg : n → ℤ) (s : ℤ) (a : n → n → R) : Prop := ∀ i k, deg i ≠ deg k + s → a i k = 0

theorem walk₂_zero {deg : n → ℤ} {s t : ℤ} {a b : n → n → R} (ha : Raises deg s a)
    (hb : Raises deg t b) (h : s + t ≠ 0) : walk₂ a b = 0 := by
  refine sum_eq_zero fun i _ => sum_eq_zero fun k _ => ?_
  by_cases h1 : deg i = deg k + s
  · rw [hb k i (by omega), mul_zero]
  · rw [ha i k h1, zero_mul]

theorem walk₄_zero {deg : n → ℤ} {s t u v : ℤ} {a b c e : n → n → R} (ha : Raises deg s a)
    (hb : Raises deg t b) (hc : Raises deg u c) (he : Raises deg v e) (h : s + t + u + v ≠ 0) :
    walk₄ a b c e = 0 := by
  refine sum_eq_zero fun i _ => sum_eq_zero fun j _ => sum_eq_zero fun k _ => sum_eq_zero fun l _ => ?_
  by_cases h1 : deg i = deg j + s
  · by_cases h2 : deg j = deg k + t
    · by_cases h3 : deg k = deg l + u
      · rw [he l i (by omega), mul_zero]
      · rw [hc k l h3]; ring
    · rw [hb j k h2]; ring
  · rw [ha i j h1]; ring

/-- No phase in `tr D²`. -/
theorem trace_dirac_square (d d' c : n → n → R) (deg : n → ℤ)
    (hd : Raises deg 1 d) (hd' : Raises deg (-1) d') (h : ∀ i k, d i k * d' k i = c i k) :
    walk₂ (d + d') (d + d') = 2 * ∑ i, ∑ k, c i k := by
  have e : walk₂ (d + d') (d + d') = walk₂ d d + walk₂ d d' + walk₂ d' d + walk₂ d' d' := by
    simp only [walk₂, Pi.add_apply, add_mul, mul_add, sum_add_distrib]; ring
  rw [e, walk₂_zero hd hd (by norm_num), walk₂_zero hd' hd' (by norm_num), walk₂_comm d' d,
    trace_square d d' c h]
  ring

/-- The fourth power of `D = d + d'`: only walks with two steps up and two steps down are closed. -/
theorem trace_four_split (d d' : n → n → R) (deg : n → ℤ)
    (hd : Raises deg 1 d) (hd' : Raises deg (-1) d') :
    walk₄ (d + d') (d + d') (d + d') (d + d') = 4 * walk₄ d d d' d' + 2 * walk₄ d d' d d' := by
  have e : walk₄ (d + d') (d + d') (d + d') (d + d')
      = walk₄ d d d d + walk₄ d d d d' + walk₄ d d d' d + walk₄ d d d' d'
        + (walk₄ d d' d d + walk₄ d d' d d' + walk₄ d d' d' d + walk₄ d d' d' d')
        + (walk₄ d' d d d + walk₄ d' d d d' + walk₄ d' d d' d + walk₄ d' d d' d')
        + (walk₄ d' d' d d + walk₄ d' d' d d' + walk₄ d' d' d' d + walk₄ d' d' d' d') := by
    simp only [walk₄, ← sum_add_distrib, Pi.add_apply]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_congr rfl fun _ _ =>
      sum_congr rfl fun _ _ => by ring
  rw [e, walk₄_zero hd hd hd hd (by norm_num), walk₄_zero hd hd hd hd' (by norm_num),
    walk₄_zero hd hd hd' hd (by norm_num), walk₄_zero hd hd' hd hd (by norm_num),
    walk₄_zero hd hd' hd' hd' (by norm_num), walk₄_zero hd' hd hd hd (by norm_num),
    walk₄_zero hd' hd hd' hd' (by norm_num), walk₄_zero hd' hd' hd hd' (by norm_num),
    walk₄_zero hd' hd' hd' hd (by norm_num), walk₄_zero hd' hd' hd' hd' (by norm_num),
    walk₄_rot d' d d d', walk₄_rot d' d d' d, walk₄_rot d' d' d d, walk₄_rot d' d d d',
    walk₄_rot d d' d' d, walk₄_rot d' d' d d, walk₄_rot d' d d d']
  ring

variable [DecidableEq n]

/-- If two different cells share at most one cell below them, the rest term has no phase. -/
theorem trace_rest (d d' c : n → n → R) (h : ∀ i k, d i k * d' k i = c i k)
    (one : ∀ i j k l, i ≠ j → k ≠ l → d i k * d' k j * (d j l * d' l i) = 0) :
    walk₄ d d' d d'
      = ∑ i, ∑ k, ∑ j, ∑ l, if i = j then c i k * c i l else if k = l then c i k * c j k else 0 := by
  refine sum_congr rfl fun i _ => sum_congr rfl fun k _ => sum_congr rfl fun j _ =>
    sum_congr rfl fun l _ => ?_
  by_cases hij : i = j
  · subst hij; rw [ite_eq_left rfl, ← h, ← h]; ring
  · rw [ite_eq_right hij]
    by_cases hkl : k = l
    · subst hkl; rw [ite_eq_left rfl, ← h i k, ← h j k]; ring
    · rw [ite_eq_right hkl, mul_assoc]; exact one i j k l hij hkl

/-- The faces: two steps of `d` from the first corner `b f` to the face `f` give `H_f - 1`, two steps
of `d'` back give the same with the inverse turn. -/
theorem trace_faces (d d' : n → n → R) (F : Finset n) (b : n → n) (H H' : n → R)
    (hH : ∀ f ∈ F, H f * H' f = 1)
    (h : ∀ i k, ∑ j, d i j * d j k = if i ∈ F ∧ k = b i then H i - 1 else 0)
    (h' : ∀ i k, ∑ l, d' k l * d' l i = if i ∈ F ∧ k = b i then H' i - 1 else 0) :
    walk₄ d d d' d' = ∑ f ∈ F, (2 - H f - H' f) := by
  have e : walk₄ d d d' d' = ∑ i, ∑ k, (∑ j, d i j * d j k) * ∑ l, d' k l * d' l i := by
    refine sum_congr rfl fun i _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun k _ => ?_
    rw [sum_mul_sum]
    exact sum_congr rfl fun j _ => sum_congr rfl fun l _ => by ring
  rw [e]
  simp only [h, h']
  rw [← sum_subset (subset_univ F)]
  · refine sum_congr rfl fun f hf => ?_
    rw [sum_eq_single (b f)]
    · simp only [hf, true_and, ite_true]; linear_combination hH f hf
    · intro k _ hk; simp [hk]
    · intro hk; exact absurd (mem_univ _) hk
  · intro i _ hi; simp [hi]

/-- **One closed turn per face.** `tr D⁴` is `4 ∑ (2 - H - H⁻¹)` plus a number without phases. -/
theorem trace_dirac_four (d d' c : n → n → R) (F : Finset n) (b : n → n) (H H' : n → R)
    (deg : n → ℤ) (hd : Raises deg 1 d) (hd' : Raises deg (-1) d')
    (h : ∀ i k, d i k * d' k i = c i k)
    (one : ∀ i j k l, i ≠ j → k ≠ l → d i k * d' k j * (d j l * d' l i) = 0)
    (hH : ∀ f ∈ F, H f * H' f = 1)
    (hF : ∀ i k, ∑ j, d i j * d j k = if i ∈ F ∧ k = b i then H i - 1 else 0)
    (hF' : ∀ i k, ∑ l, d' k l * d' l i = if i ∈ F ∧ k = b i then H' i - 1 else 0) :
    walk₄ (d + d') (d + d') (d + d') (d + d')
      = 4 * ∑ f ∈ F, (2 - H f - H' f)
        + 2 * ∑ i, ∑ k, ∑ j, ∑ l,
            if i = j then c i k * c i l else if k = l then c i k * c j k else 0 := by
  rw [trace_four_split d d' deg hd hd', trace_faces d d' F b H H' hH hF hF',
    trace_rest d d' c h one]

/-- With the sign of the degree all powers cancel. For a cyclic trace `t` on any ring, let `a` go from
the odd to the even cells and `a'` back: `D²` is `a a'` on the even cells and `a' a` on the odd cells. -/
theorem signed_trace_zero {E A : Type*} [Ring E] [AddCommGroup A] (t : E →+ A)
    (ht : ∀ x y, t (x * y) = t (y * x)) (a a' : E) (m : ℕ) :
    t ((a * a') ^ (m + 1)) - t ((a' * a) ^ (m + 1)) = 0 := by
  have key : ∀ k : ℕ, (a * a') ^ k * a = a * (a' * a) ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ', mul_assoc, ih, pow_succ']; simp only [mul_assoc]
  rw [pow_succ, ← mul_assoc, key, mul_assoc, ht, mul_assoc, ← pow_succ, sub_self]

/-- `r` letters of charge `1/r` and one of charge `-1`, turned both ways. With `t²` the turn of charge
`1/r` the sum of `H^Q + H^(-Q) - 2` is `(t - t⁻¹)² (r + [r]²)`, `[r] = ∑ t^i t⁻^(r-1-i)`. -/
theorem charge_pairs (t t' : R) (ht : t * t' = 1) (r : ℕ) :
    (r : R) * (t ^ 2 + t' ^ 2 - 2) + ((t ^ r) ^ 2 + (t' ^ r) ^ 2 - 2)
      = (t - t') ^ 2 * (r + (∑ i ∈ range r, t ^ i * t' ^ (r - 1 - i)) ^ 2) := by
  have g := (Commute.all t t').geom_sum₂_mul r
  have hr : t ^ r * t' ^ r = 1 := by rw [← mul_pow, ht, one_pow]
  have g2 : (t ^ r - t' ^ r) ^ 2
      = (∑ i ∈ range r, t ^ i * t' ^ (r - 1 - i)) ^ 2 * (t - t') ^ 2 := by rw [← g]; ring
  linear_combination g2 + 2 * hr + 2 * (r : R) * ht

/-- Pure gauge is not seen by any power: for a cyclic trace, `g x g'` with `g' g = 1` has the same
traces as `x`. -/
theorem pure_gauge_not_seen {E A : Type*} [Ring E] [AddCommGroup A] (t : E →+ A)
    (ht : ∀ x y, t (x * y) = t (y * x)) (g g' x : E) (hg : g' * g = 1) (m : ℕ) :
    t ((g * x * g') ^ (m + 1)) = t (x ^ (m + 1)) := by
  have key : ∀ k : ℕ, (g * x * g') ^ (k + 1) = g * x ^ (k + 1) * g' := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      calc (g * x * g') ^ (k + 1 + 1) = g * x ^ (k + 1) * (g' * g) * x * g' := by
            rw [pow_succ, ih]; simp only [mul_assoc]
        _ = g * x ^ (k + 1 + 1) * g' := by rw [hg, mul_one, pow_succ x (k + 1)]; simp only [mul_assoc]
  rw [key, ht, ← mul_assoc, hg, one_mul]

/-- One step `n/q + (1 - 1/q) l`, with `qi = 1/q`: `n` is the value of the connection and `l` the touch
of light. At rest (`n = 0`) a touch keeps the full weight `1 - 1/q`. For `n = 1` this weight comes out
in front, and the touch is free of it. -/
theorem touch_weight (qi l : R) :
    1 - (qi * 0 + (1 - qi) * l) = 1 - (1 - qi) * l
      ∧ 1 - (qi * 1 + (1 - qi) * l) = (1 - qi) * (1 - l) := ⟨by ring, by ring⟩

omit [Fintype n] [DecidableEq n] in
/-- A flat turn is not seen: `H = 1` at every face gives zero. -/
theorem flat_not_seen (F : Finset n) (H H' : n → R) (h : ∀ f ∈ F, H f = 1) (h' : ∀ f ∈ F, H' f = 1) :
    ∑ f ∈ F, (2 - H f - H' f) = 0 :=
  sum_eq_zero fun f hf => by rw [h f hf, h' f hf]; ring

end QOU.Electromagnetism.OneTurnPerFace
