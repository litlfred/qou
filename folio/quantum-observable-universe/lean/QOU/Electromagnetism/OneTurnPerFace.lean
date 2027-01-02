import QOU.BraidsAndKnots.TwistedDiracPlaquette
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination

/-!
# One closed turn per face in the fourth power of a Hodge–Dirac operator

`D = d + d'` on the cells of a complex; the entries of `d` carry phases, and `d'` carries the inverse
phases, so that `d i k * d' k i = c i k` is the same with and without phases. Commutative ring, no
fractions.

* `face_telescope`, `face_map`: round a face with any number `p` of corners the face map after the
  coboundary is `(H - 1)` times the value at the first corner.
* `trace_square`: no phase in `tr (d d')`, hence none in `tr D²` (`trace_dirac_square`).
* `trace_rest`: if two cells share at most one cell below them, `tr ((d d')²)` has no phase.
* `trace_faces`: `tr (d² d'²) = ∑ (2 - H - H⁻¹)`.
* `trace_dirac_four`: `tr D⁴ = 4 ∑ (2 - H - H⁻¹)` plus a number without phases.
* `signed_trace_zero`: with the sign of the degree every power `D^(2m)`, `m ≥ 1`, has trace zero.
* `charge_pairs`: the exact sum over `r` letters of charge `1/r` and one of charge `-1`.

Note: `docs/audits/2027-01-02-why-exactly-one-vacuum-pair.md`.
-/

namespace QOU.Electromagnetism.OneTurnPerFace

open Finset Matrix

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

variable {n : Type*} [Fintype n] [DecidableEq n]

omit [DecidableEq n] in
/-- No phase in `tr (d d')`. -/
theorem trace_square (d d' : Matrix n n R) (c : n → n → R) (h : ∀ i k, d i k * d' k i = c i k) :
    trace (d * d') = ∑ i, ∑ k, c i k := by
  simp only [trace, diag_apply, mul_apply, h]

/-- `M` raises the degree by `s`. -/
def Raises (deg : n → ℤ) (s : ℤ) (M : Matrix n n R) : Prop := ∀ i k, deg i ≠ deg k + s → M i k = 0

omit [DecidableEq n] in
theorem Raises.mul {deg : n → ℤ} {s t : ℤ} {M N : Matrix n n R} (hM : Raises deg s M)
    (hN : Raises deg t N) : Raises deg (s + t) (M * N) := by
  intro i k hik
  rw [mul_apply]
  refine sum_eq_zero fun j _ => ?_
  by_cases h : deg i = deg j + s
  · rw [hN j k (by omega), mul_zero]
  · rw [hM i j h, zero_mul]

omit [DecidableEq n] in
theorem Raises.trace_zero {deg : n → ℤ} {s : ℤ} {M : Matrix n n R} (hM : Raises deg s M)
    (hs : s ≠ 0) : trace M = 0 :=
  sum_eq_zero fun i _ => hM i i (by omega)

/-- No phase in `tr D²`. -/
theorem trace_dirac_square (d d' : Matrix n n R) (c : n → n → R) (deg : n → ℤ)
    (hd : Raises deg 1 d) (hd' : Raises deg (-1) d') (h : ∀ i k, d i k * d' k i = c i k) :
    trace ((d + d') * (d + d')) = 2 * ∑ i, ∑ k, c i k := by
  rw [add_mul, mul_add, mul_add, trace_add, trace_add, trace_add,
    (hd.mul hd).trace_zero (by norm_num), (hd'.mul hd').trace_zero (by norm_num),
    trace_mul_comm d' d, trace_square d d' c h]
  ring

/-- If two different cells share at most one cell below them, the rest term has no phase. -/
theorem trace_rest (d d' : Matrix n n R) (c : n → n → R) (h : ∀ i k, d i k * d' k i = c i k)
    (one : ∀ i j k l, i ≠ j → k ≠ l → d i k * d' k j * (d j l * d' l i) = 0) :
    trace (d * d' * (d * d'))
      = ∑ i, ∑ j, ∑ k, ∑ l, if i = j then c i k * c i l else if k = l then c i k * c j k else 0 := by
  simp only [trace, diag_apply]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_apply]
  refine sum_congr rfl fun j _ => ?_
  rw [mul_apply, mul_apply, sum_mul_sum]
  refine sum_congr rfl fun k _ => sum_congr rfl fun l _ => ?_
  by_cases hij : i = j
  · subst hij; rw [ite_eq_left rfl, h, h]
  · rw [ite_eq_right hij]
    by_cases hkl : k = l
    · subst hkl; rw [ite_eq_left rfl, ← h i k, ← h j k]; ring
    · rw [ite_eq_right hkl]; exact one i j k l hij hkl

/-- The faces: `d²` is `H_f - 1` from the first corner `b f` to the face `f`, and `d'²` the same with
the inverse turn. -/
theorem trace_faces (dd dd' : Matrix n n R) (F : Finset n) (b : n → n) (H H' : n → R)
    (hH : ∀ f ∈ F, H f * H' f = 1)
    (h : ∀ i k, dd i k = if i ∈ F ∧ k = b i then H i - 1 else 0)
    (h' : ∀ i k, dd' k i = if i ∈ F ∧ k = b i then H' i - 1 else 0) :
    trace (dd * dd') = ∑ f ∈ F, (2 - H f - H' f) := by
  simp only [trace, diag_apply, mul_apply, h, h']
  rw [← sum_subset (subset_univ F)]
  · refine sum_congr rfl fun f hf => ?_
    rw [sum_eq_single (b f)]
    · simp only [hf, true_and, ite_true]; linear_combination hH f hf
    · intro k _ hk; simp [hk]
    · intro hk; exact absurd (mem_univ _) hk
  · intro i _ hi; simp [hi]

/-- **One closed turn per face.** `tr D⁴` is `4 ∑ (2 - H - H⁻¹)` plus a number without phases. -/
theorem trace_dirac_four (d d' : Matrix n n R) (c : n → n → R) (F : Finset n) (b : n → n)
    (H H' : n → R) (h : ∀ i k, d i k * d' k i = c i k)
    (one : ∀ i j k l, i ≠ j → k ≠ l → d i k * d' k j * (d j l * d' l i) = 0)
    (hH : ∀ f ∈ F, H f * H' f = 1)
    (hF : ∀ i k, (d * d) i k = if i ∈ F ∧ k = b i then H i - 1 else 0)
    (hF' : ∀ i k, (d' * d') k i = if i ∈ F ∧ k = b i then H' i - 1 else 0)
    (deg : n → ℤ) (hd : Raises deg 1 d) (hd' : Raises deg (-1) d') :
    trace ((d + d') * (d + d') * (d + d') * (d + d'))
      = 4 * ∑ f ∈ F, (2 - H f - H' f)
        + 2 * ∑ i, ∑ j, ∑ k, ∑ l,
            if i = j then c i k * c i l else if k = l then c i k * c j k else 0 := by
  have e := QOU.BraidsAndKnots.TwistedDiracPlaquette.trace_dirac_fourth
    (traceAddMonoidHom n R) (fun x y => trace_mul_comm x y) d d'
    ((((hd.mul hd).mul hd).mul hd).trace_zero (by norm_num))
    ((((hd'.mul hd').mul hd').mul hd').trace_zero (by norm_num))
    ((((hd.mul hd).mul hd).mul hd').trace_zero (by norm_num))
    ((((hd.mul hd').mul hd').mul hd').trace_zero (by norm_num))
  simp only [traceAddMonoidHom_apply, nsmul_eq_mul, Nat.cast_ofNat] at e
  rw [e, trace_faces _ _ F b H H' hH hF hF', trace_rest d d' c h one]

/-- With the sign of the degree all powers cancel: on the even cells `D²` is `A B`, on the odd cells
`B A`. -/
theorem signed_trace_zero {m' : Type*} [Fintype m'] [DecidableEq m']
    (A : Matrix n m' R) (B : Matrix m' n R) (m : ℕ) :
    trace ((A * B) ^ (m + 1)) - trace ((B * A) ^ (m + 1)) = 0 := by
  have key : ∀ k : ℕ, (A * B) ^ k * A = A * (B * A) ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ', Matrix.mul_assoc, ih, pow_succ']; simp only [Matrix.mul_assoc]
  rw [pow_succ, ← Matrix.mul_assoc, key, Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc,
    ← pow_succ, sub_self]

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

omit [Fintype n] [DecidableEq n] in
/-- A flat turn is not seen: `H = 1` at every face gives zero. -/
theorem flat_not_seen (F : Finset n) (H H' : n → R) (h : ∀ f ∈ F, H f = 1) (h' : ∀ f ∈ F, H' f = 1) :
    ∑ f ∈ F, (2 - H f - H' f) = 0 :=
  sum_eq_zero fun f hf => by rw [h f hf, h' f hf]; ring

end QOU.Electromagnetism.OneTurnPerFace
