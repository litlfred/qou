import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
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
and its compact-quantum-group form (Banica 1999, Thm 6.1 and Prop 6.1) compare two numbers:
the `ℓ²` norm of the fusion operator `N` and the dimension `d X`. The first never exceeds the
second, and amenability is equality.

Everything is over a commutative ring, ordered where an inequality is stated; no field and
no limit is used. This file proves the inequality half for every such category, the norm of the half-line
`A_∞` (the fusion graph of `V₁` in `Rep U_q(sl₂)`), and the size of the gap there:

* `schur_rayleigh` (any category, any finite set of simples): every Rayleigh quotient of `N`
  is at most `d X`. This is the Schur test with the positive eigenvector `d`.
* `path_rayleigh_le_two`, `path_rayleigh_const`: on the half-line every finitely supported
  Rayleigh quotient is at most `2`, and the constant vector on `n + 1` vertices falls short of
  `2` by exactly `2/(n+1)`, so the `ℓ²` norm of `A_∞` is `2`.
* `kesten_gap_mul`: generic ring, `q * qi = 1`: `q * ((q + qi) - 2) = (q - 1)^2`.
  So the gap `[2]_q - 2` between the quantum dimension of `V₁` and the norm `2` is the
  quantum pressure `-Q = [2]_q - 2` of `prop:discrete-quantum-pressure` (f).
* `kesten_gap_pos`: ordered ring, `0 < q`, `q * qi = 1`, `q ≠ 1`: `2 < q + qi`.
* `kesten_ratio_sq_add`: generic ring, `q * qi = 1`:
  `2^2 + (q - qi)^2 = (q + qi)^2`. With `ρ = 2/[2]_q` (Kesten's ratio) and
  `o = (q - qi)/(q + qi)` this is `ρ^2 + o^2 = 1`.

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

/-- Sharpness, without a limit: the constant vector on `0, …, n` has `⟨x, A x⟩ = 2n` and
`‖x‖² = n + 1`, so its deficit from `2` times `‖x‖²` is the constant `2`:
`2 ‖x‖² - ⟨x, A x⟩ = 2`. The quotient is `2 - 2/(n+1)`, so the norm of the half-line is `2`. -/
theorem path_rayleigh_const {R : Type*} [CommRing R] (n : ℕ) :
    2 * (∑ _i ∈ range (n + 1), (1 : R) ^ 2) - ∑ _i ∈ range n, 2 * ((1 : R) * 1) = 2 := by
  simp [Finset.sum_const, Finset.card_range]; ring

end PathSharp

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

/-- Ring-first: `2^2 + (q - qi)^2 = (q + qi)^2`, i.e. `ρ^2 + o^2 = 1` for the Kesten ratio
`ρ = 2/[2]_q` and `o = (q - qi)/(q + qi)`. -/
theorem kesten_ratio_sq_add {R : Type*} [CommRing R] (q qi : R) (h : q * qi = 1) :
    (2 : R) ^ 2 + (q - qi) ^ 2 = (q + qi) ^ 2 := by
  linear_combination (-4 : R) * h

/-- The Kesten gap equals minus the bulk quantum pressure `Q_n = 2 - [2]_q`
(`prop:discrete-quantum-pressure` (f)). -/
theorem kesten_gap_eq_neg_pressure {R : Type*} [CommRing R] (q qi : R) :
    (q + qi) - 2 = -(2 - (q + qi)) := by ring

end Gap

section Bundle

/-- **`prop:kesten-fusion-gap`, parts (a)-(d) bundled.** Over an ordered commutative ring:
(a) the Schur test: a symmetric non-negative `N` with a non-negative supersolution `d` has every
Rayleigh quotient (on vectors `y * d`) at most `dX`; (b) the sharp half-line bound
`⟨x, A x⟩ + x₀² + xₙ² ≤ 2 ‖x‖²` and the exact deficit `2` of the constant vector (the limit
`2/(n+1) → 0` is left to the prose); (c) `q ([2]_q - 2) = (q - 1)^2`, positive for `0 < q ≠ 1`
(that this gap is `-Q_n` is part (f) of `prop:discrete-quantum-pressure`, cited); (d) `2^2 + (q - qi)^2 = (q + qi)^2`. -/
theorem kesten_fusion_gap {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (h : q * qi = 1) :
    (∀ {ι : Type} (s : Finset ι) (N : ι → ι → R) (d y : ι → R) (dX : R),
        (∀ a b, 0 ≤ N a b) → (∀ a b, N a b = N b a) → (∀ a, 0 ≤ d a) →
        (∀ a ∈ s, ∑ b ∈ s, N a b * d b ≤ dX * d a) →
        ∑ a ∈ s, ∑ b ∈ s, N a b * ((y a * d a) * (y b * d b))
          ≤ dX * ∑ a ∈ s, (y a * d a) ^ 2) ∧
    (∀ (x : ℕ → R) (n : ℕ),
        ∑ i ∈ range n, 2 * (x i * x (i + 1)) + x 0 ^ 2 + x n ^ 2
          ≤ 2 * ∑ i ∈ range (n + 1), x i ^ 2) ∧
    (∀ n : ℕ,
        2 * (∑ _i ∈ range (n + 1), (1 : R) ^ 2) - ∑ _i ∈ range n, 2 * ((1 : R) * 1) = 2) ∧
    q * ((q + qi) - 2) = (q - 1) ^ 2 ∧
    (0 < q → q ≠ 1 → 2 < q + qi) ∧
    (2 : R) ^ 2 + (q - qi) ^ 2 = (q + qi) ^ 2 :=
  ⟨fun s N d y dX hN hsym hd hsup => schur_rayleigh s N d y dX hN hsym hd hsup,
    path_rayleigh_sharp, path_rayleigh_const, kesten_gap_mul q qi h,
    fun hq h1 => kesten_gap_pos q qi hq h h1, kesten_ratio_sq_add q qi h⟩

end Bundle

end QOU.FluidDynamics.KestenFusionGap
