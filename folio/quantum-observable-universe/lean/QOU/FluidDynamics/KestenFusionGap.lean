import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A Kesten gap for a fusion graph in a braided monoidal category

Owner request 2026-12-13 ("write kesten in braided monoidal ... prove assertions in lean").

Let `X` be a self-dual object of a semisimple rigid (braided) monoidal category, with fusion
multiplicities `N a b` (the multiplicity of the simple `b` in `a ⊗ X`) and a positive dimension
function `d` with `∑ b, N a b * d b = d X * d a`. Self-duality of `X` makes `N` symmetric by
Frobenius reciprocity. Kesten's theorem for groups (Kesten 1959), its subfactor form (Popa 1994)
and its compact-quantum-group form (Banica 1998, Thm 6.1 and Cor 6.2) compare two numbers:
the `ℓ²` norm of the fusion operator `N` and the dimension `d X`. The first never exceeds the
second, and amenability is equality.

Everything is over a commutative ring, ordered where an inequality is stated; no field and
no limit is used. This file proves the finite-support inequalities behind the inequality half,
the matching inequalities on the half-line `A_∞` (the fusion graph of `V₁` in
`Rep U_q(sl₂)`), and the size of the gap there. The norms themselves, as a located cut with
the rate `2/(n+1)` and then its real point, are in
`QOU.Transcendental.Realisation.KestenNormRealisation` (`halfLineCut_located`,
`halfLineNorm_eq_two`, `fusionCut_upper_dX`, `fusionNorm_le`):

* `schur_rayleigh` (any category, any finite set of simples): for every vector of the form
  `x = y · d`, `⟨x, N x⟩ ≤ d X · ‖x‖²`. This is the Schur test with the eigenvector `d`.
* `schur_abs_rayleigh`: when each `d a` has an inverse, every vector has
  `|⟨x, N x⟩| ≤ d X · ‖x‖²`.
* `path_rayleigh_le_two`, `path_rayleigh_const`: on the half-line every finitely supported
  Rayleigh quotient is at most `2`, and the all-ones vector on `n + 1` vertices falls short of
  `2` by a deficit of exactly `2` in `2‖x‖² - ⟨x, A x⟩`.
* `path_rayleigh_ge_neg_two`, `path_abs_rayleigh_le_two`: the half-line is bipartite, so
  `|⟨x, A x⟩| ≤ 2 ‖x‖²`.
* `kesten_gap_mul`: generic ring, `q * qi = 1`: `q * ((q + qi) - 2) = (q - 1)^2`.
  The identification of the gap `[2]_q - 2` with the quantum pressure `-Q_n` is cited from
  `prop:discrete-quantum-pressure` (f), not proved here.
* `kesten_gap_pos`: ordered ring, `0 < q`, `q * qi = 1`, `q ≠ 1`: `2 < q + qi`.
* `kesten_ratio_sq_add`: vacuum ring, `δ = [2]` and `h² = δ² - 4`: `2^2 + h^2 = δ^2`; at
  `δ = q + qi`, `h = q - qi` this is `2^2 + (q - qi)^2 = (q + qi)^2`. With `ρ = 2/[2]_q` (Kesten's ratio) and
  `o = (q - qi)/(q + qi)` this is `ρ^2 + o^2 = 1`; `kesten_ratio_unit` divides by an inverse
  `u` of `[2]_q`.

Scope (a). The equivalence "amenable iff equality" is cited, not proved here.
No measured value enters.
-/

set_option autoImplicit false

open Finset

namespace QOU.FluidDynamics.KestenFusionGap

section Schur

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Schur test (Kesten inequality half), division-free.** Let `N` be symmetric and
non-negative and `d` a non-negative supersolution on `s`: `∑ b, N a b * d b ≤ dX * d a`.
Write a vector on `s` as `x a = y a * d a` (every vector has this form when `d > 0`, with
`y = x / d`). Then its Rayleigh quotient is at most `dX`:
`∑ a b, N a b * x a * x b ≤ dX * ∑ a, x a ^ 2`. -/
theorem schur_rayleigh {ι : Type*} (s : Finset ι) (N : ι → ι → R) (d y : ι → R) (dX : R)
    (hN : ∀ a b, 0 ≤ N a b) (hsym : ∀ a b, N a b = N b a) (hd : ∀ a, 0 ≤ d a)
    (hsup : ∀ a ∈ s, ∑ b ∈ s, N a b * d b ≤ dX * d a) :
    ∑ a ∈ s, ∑ b ∈ s, N a b * ((y a * d a) * (y b * d b))
      ≤ dX * ∑ a ∈ s, (y a * d a) ^ 2 := by
  set S1 := ∑ a ∈ s, ∑ b ∈ s, N a b * (y a ^ 2 * (d a * d b)) with hS1
  have hS2 : ∑ a ∈ s, ∑ b ∈ s, N a b * (y b ^ 2 * (d a * d b)) = S1 := by
    rw [hS1, Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [hsym]; ring
  have step1 : 2 * ∑ a ∈ s, ∑ b ∈ s, N a b * ((y a * d a) * (y b * d b))
      ≤ ∑ a ∈ s, ∑ b ∈ s,
          (N a b * (y a ^ 2 * (d a * d b)) + N a b * (y b ^ 2 * (d a * d b))) := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun a _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun b _ => ?_
    have hdd : 0 ≤ N a b * (d a * d b) := mul_nonneg (hN a b) (mul_nonneg (hd a) (hd b))
    have := mul_le_mul_of_nonneg_left (two_mul_le_add_sq (y a) (y b)) hdd
    nlinarith [this]
  have step2 : ∑ a ∈ s, ∑ b ∈ s,
      (N a b * (y a ^ 2 * (d a * d b)) + N a b * (y b ^ 2 * (d a * d b))) = S1 + S1 := by
    simp only [Finset.sum_add_distrib]
    rw [← hS1, hS2]
  have step3 : S1 ≤ dX * ∑ a ∈ s, (y a * d a) ^ 2 := by
    rw [hS1, Finset.mul_sum]
    refine Finset.sum_le_sum fun a ha => ?_
    have hrw : ∑ b ∈ s, N a b * (y a ^ 2 * (d a * d b))
        = (y a ^ 2 * d a) * ∑ b ∈ s, N a b * d b := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun b _ => by ring
    rw [hrw]
    have hc : 0 ≤ y a ^ 2 * d a := mul_nonneg (sq_nonneg _) (hd a)
    calc (y a ^ 2 * d a) * ∑ b ∈ s, N a b * d b
        ≤ (y a ^ 2 * d a) * (dX * d a) := mul_le_mul_of_nonneg_left (hsup a ha) hc
      _ = dX * (y a * d a) ^ 2 := by ring
  linarith

end Schur

section Path

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- On the half-line `0 - 1 - 2 - ⋯` (unit weights), for a vector supported on `0, …, n`:
`⟨x, A x⟩ + x₀² + xₙ² ≤ 2 ‖x‖²`. -/
theorem path_rayleigh_sharp (x : ℕ → R) (n : ℕ) :
    ∑ i ∈ range n, 2 * (x i * x (i + 1)) + x 0 ^ 2 + x n ^ 2
      ≤ 2 * ∑ i ∈ range (n + 1), x i ^ 2 := by
  induction n with
  | zero => simp; linarith
  | succ n ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ (fun i => x i ^ 2) (n + 1)]
    nlinarith [sq_nonneg (x n - x (n + 1))]

/-- The half-line Rayleigh quotient is at most `2`. -/
theorem path_rayleigh_le_two (x : ℕ → R) (n : ℕ) :
    ∑ i ∈ range n, 2 * (x i * x (i + 1)) ≤ 2 * ∑ i ∈ range (n + 1), x i ^ 2 := by
  have := path_rayleigh_sharp x n
  nlinarith [sq_nonneg (x 0), sq_nonneg (x n)]

end Path

section PathSharp

/-- Sharpness, without a limit: the all-ones vector on `0, …, n` has `⟨x, A x⟩ = 2n` and
`‖x‖² = n + 1`, so its deficit from `2` times `‖x‖²` is the constant `2`:
`2 ‖x‖² - ⟨x, A x⟩ = 2`. The quotient `2 - 2/(n+1)`, the located cut and the norm `2` are
in `QOU.Transcendental.Realisation.KestenNormRealisation`. -/
theorem path_rayleigh_const {R : Type*} [CommRing R] (n : ℕ) :
    2 * (∑ _i ∈ range (n + 1), (1 : R) ^ 2) - ∑ _i ∈ range n, 2 * ((1 : R) * 1) = 2 := by
  simp [Finset.sum_const, Finset.card_range]; ring

end PathSharp

section Forms

/-- The half-line form `⟨x, A x⟩` on the vertices `0, …, n` (unit edge weights). -/
def pathForm {R : Type*} [CommRing R] (x : ℕ → R) (n : ℕ) : R :=
  ∑ i ∈ range n, 2 * (x i * x (i + 1))

/-- The squared norm `‖x‖²` on the vertices `0, …, n`. -/
def normSq {R : Type*} [CommRing R] (x : ℕ → R) (n : ℕ) : R :=
  ∑ i ∈ range (n + 1), x i ^ 2

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem normSq_nonneg (x : ℕ → R) (n : ℕ) : 0 ≤ normSq x n :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

/-- Flipping every other sign negates the half-line form and keeps the norm:
`⟨x, A x⟩ ≥ -2 ‖x‖²` (the half-line is bipartite). -/
theorem path_rayleigh_ge_neg_two (x : ℕ → R) (n : ℕ) :
    -(2 * normSq x n) ≤ pathForm x n := by
  have h := path_rayleigh_le_two (fun i => (-1 : R) ^ i * x i) n
  have hs : ∀ i : ℕ, ((-1 : R) ^ i) ^ 2 = 1 := fun i => by
    rw [← pow_mul, mul_comm, pow_mul]; norm_num
  have h1 : ∑ i ∈ range n, 2 * (((-1 : R) ^ i * x i) * ((-1 : R) ^ (i + 1) * x (i + 1)))
      = -pathForm x n := by
    unfold pathForm
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    have := hs i
    rw [pow_succ]
    linear_combination (-2 * (x i * x (i + 1))) * this
  have h2 : ∑ i ∈ range (n + 1), ((-1 : R) ^ i * x i) ^ 2 = normSq x n := by
    unfold normSq
    refine Finset.sum_congr rfl fun i _ => ?_
    have := hs i
    linear_combination (x i ^ 2) * this
  rw [h1, h2] at h
  linarith

/-- **Numerical radius of the half-line at most `2`**: `|⟨x, A x⟩| ≤ 2 ‖x‖²`. -/
theorem path_abs_rayleigh_le_two (x : ℕ → R) (n : ℕ) :
    |pathForm x n| ≤ 2 * normSq x n :=
  abs_le.mpr ⟨path_rayleigh_ge_neg_two x n, path_rayleigh_le_two x n⟩

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The all-ones vector: `⟨x, A x⟩ = 2n` and `‖x‖² = n + 1`. -/
theorem pathForm_one (n : ℕ) : pathForm (fun _ => (1 : R)) n = 2 * (n : R) := by
  simp [pathForm, Finset.sum_const, Finset.card_range]; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem normSq_one (n : ℕ) : normSq (fun _ => (1 : R)) n = (n : R) + 1 := by
  simp [normSq, Finset.sum_const, Finset.card_range]

/-- **Schur test for every vector, division-free.** If each `d a` is positive with an
inverse `e a` (`d a * e a = 1`), then every vector `x` on `s` (not only one of the form
`y * d`) satisfies `|⟨x, N x⟩| ≤ dX ‖x‖²`: apply `schur_rayleigh` to `y = |x| * e`. -/
theorem schur_abs_rayleigh {ι : Type*} (s : Finset ι) (N : ι → ι → R) (d e x : ι → R) (dX : R)
    (hN : ∀ a b, 0 ≤ N a b) (hsym : ∀ a b, N a b = N b a) (hd : ∀ a, 0 ≤ d a)
    (he : ∀ a, d a * e a = 1)
    (hsup : ∀ a ∈ s, ∑ b ∈ s, N a b * d b ≤ dX * d a) :
    |∑ a ∈ s, ∑ b ∈ s, N a b * (x a * x b)| ≤ dX * ∑ a ∈ s, x a ^ 2 := by
  have hy : ∀ a, (|x a| * e a) * d a = |x a| := fun a => by
    rw [mul_assoc, mul_comm (e a), he, mul_one]
  have hS := schur_rayleigh s N d (fun a => |x a| * e a) dX hN hsym hd hsup
  simp only [hy, sq_abs] at hS
  calc |∑ a ∈ s, ∑ b ∈ s, N a b * (x a * x b)|
      ≤ ∑ a ∈ s, |∑ b ∈ s, N a b * (x a * x b)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ a ∈ s, ∑ b ∈ s, |N a b * (x a * x b)| :=
        Finset.sum_le_sum fun a _ => Finset.abs_sum_le_sum_abs _ _
    _ = ∑ a ∈ s, ∑ b ∈ s, N a b * (|x a| * |x b|) := by
        refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
        rw [abs_mul, abs_mul, abs_of_nonneg (hN a b)]
    _ ≤ dX * ∑ a ∈ s, x a ^ 2 := hS

end Forms

section Gap

/-- Ring-first: the Kesten gap `[2]_q - 2` times `q` is `(q - 1)^2`. -/
theorem kesten_gap_mul {R : Type*} [CommRing R] (q qi : R) (h : q * qi = 1) :
    q * ((q + qi) - 2) = (q - 1) ^ 2 := by
  linear_combination h

/-- Ordered ring: for `0 < q`, `q * qi = 1`, `q ≠ 1`, the quantum dimension `[2]_q = q + qi`
exceeds the norm `2`. -/
theorem kesten_gap_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 0 < q) (h : q * qi = 1) (h1 : q ≠ 1) : 2 < q + qi := by
  have hg := kesten_gap_mul q qi h
  have hsq : 0 < (q - 1) ^ 2 := by
    have : q - 1 ≠ 0 := sub_ne_zero.mpr h1
    positivity
  by_contra hle
  push_neg at hle
  have : q * ((q + qi) - 2) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos hq.le (by linarith)
  linarith

/-- Ring-first, on the vacuum ring: for `δ = [2]` and any `h` with `h² = δ² - 4`,
`2^2 + h^2 = δ^2`, i.e. `ρ^2 + o^2 = 1` for the Kesten ratio `ρ = 2/δ` and `o = h/δ`. No chiral
root is needed; `δ = q + qi`, `h = q - qi` is the case `q * qi = 1`. -/
theorem kesten_ratio_sq_add {R : Type*} [CommRing R] (δ h : R) (hh : h ^ 2 = δ ^ 2 - 4) :
    (2 : R) ^ 2 + h ^ 2 = δ ^ 2 := by
  linear_combination hh

/-- **`ρ² + o² = 1` with the division done by a unit.** If `u` inverts `[2]_q`
(`u * (q + qi) = 1`), then Kesten's ratio `ρ = 2u` and `o = (q - qi) u` satisfy
`ρ^2 + o^2 = 1`. -/
theorem kesten_ratio_unit {R : Type*} [CommRing R] (q qi u : R) (h : q * qi = 1)
    (hu : u * (q + qi) = 1) : (2 * u) ^ 2 + ((q - qi) * u) ^ 2 = 1 := by
  have := kesten_ratio_sq_add (q + qi) (q - qi) (by linear_combination (-4 : R) * h)
  linear_combination u ^ 2 * this + (u * (q + qi) + 1) * hu

end Gap

section Bundle

/-- **`prop:kesten-fusion-gap`, parts (a)-(d) bundled.** Over an ordered commutative ring:
(a) the Schur test: a symmetric non-negative `N` with a non-negative supersolution `d` with
inverses has `|⟨x, N x⟩| ≤ dX ‖x‖²` for every vector; (b) the sharp half-line bound
`⟨x, A x⟩ + x₀² + xₙ² ≤ 2 ‖x‖²`, the numerical-radius bound `|⟨x, A x⟩| ≤ 2 ‖x‖²` and the
exact deficit `2` of the all-ones vector (the located cut with rate `2/(n+1)` and the norm `2`
are in `QOU.Transcendental.Realisation.KestenNormRealisation`); (c) `q ([2]_q - 2) = (q - 1)^2`, positive for `0 < q ≠ 1`
(that this gap is `-Q_n` is part (f) of `prop:discrete-quantum-pressure`, cited); (d) `2^2 + (q - qi)^2 = (q + qi)^2`, and `ρ² + o² = 1` for an inverse `u` of `[2]_q`. -/
theorem kesten_fusion_gap {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (h : q * qi = 1) :
    (∀ {ι : Type} (s : Finset ι) (N : ι → ι → R) (d y : ι → R) (dX : R),
        (∀ a b, 0 ≤ N a b) → (∀ a b, N a b = N b a) → (∀ a, 0 ≤ d a) →
        (∀ a ∈ s, ∑ b ∈ s, N a b * d b ≤ dX * d a) →
        ∑ a ∈ s, ∑ b ∈ s, N a b * ((y a * d a) * (y b * d b))
          ≤ dX * ∑ a ∈ s, (y a * d a) ^ 2) ∧
    (∀ {ι : Type} (s : Finset ι) (N : ι → ι → R) (d e x : ι → R) (dX : R),
        (∀ a b, 0 ≤ N a b) → (∀ a b, N a b = N b a) → (∀ a, 0 ≤ d a) →
        (∀ a, d a * e a = 1) → (∀ a ∈ s, ∑ b ∈ s, N a b * d b ≤ dX * d a) →
        |∑ a ∈ s, ∑ b ∈ s, N a b * (x a * x b)| ≤ dX * ∑ a ∈ s, x a ^ 2) ∧
    (∀ (x : ℕ → R) (n : ℕ), |pathForm x n| ≤ 2 * normSq x n) ∧
    (∀ (x : ℕ → R) (n : ℕ),
        ∑ i ∈ range n, 2 * (x i * x (i + 1)) + x 0 ^ 2 + x n ^ 2
          ≤ 2 * ∑ i ∈ range (n + 1), x i ^ 2) ∧
    (∀ n : ℕ,
        2 * (∑ _i ∈ range (n + 1), (1 : R) ^ 2) - ∑ _i ∈ range n, 2 * ((1 : R) * 1) = 2) ∧
    q * ((q + qi) - 2) = (q - 1) ^ 2 ∧
    (0 < q → q ≠ 1 → 2 < q + qi) ∧
    (2 : R) ^ 2 + (q - qi) ^ 2 = (q + qi) ^ 2 ∧
    (∀ u : R, u * (q + qi) = 1 → (2 * u) ^ 2 + ((q - qi) * u) ^ 2 = 1) :=
  ⟨fun s N d y dX hN hsym hd hsup => schur_rayleigh s N d y dX hN hsym hd hsup,
    fun s N d e x dX hN hsym hd he hsup => schur_abs_rayleigh s N d e x dX hN hsym hd he hsup,
    path_abs_rayleigh_le_two, path_rayleigh_sharp, path_rayleigh_const, kesten_gap_mul q qi h,
    fun hq h1 => kesten_gap_pos q qi hq h h1, kesten_ratio_sq_add (q + qi) (q - qi) (by linear_combination (-4 : R) * h),
    fun u hu => kesten_ratio_unit q qi u h hu⟩

end Bundle

end QOU.FluidDynamics.KestenFusionGap
