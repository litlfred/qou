/-
Two-colour ring trace of the torus links T(2,2k): cumulants of the exponent multiset.

Colour the two components of T(2,2k) by U_q(sl2) irreps V_a, V_b (a = b + d). By the
Clebsch–Gordan decomposition V_a ⊗ V_b = ⊕_c V_c, c = d + 2j (0 ≤ j ≤ b), and the full twist
acting on V_c by θ_c/(θ_a θ_b), θ_n = q^{n(n+2)/2}, the framed two-colour trace is

  J = Σ_{j ≤ b} Σ_{i ≤ c} q^{E(j,i)},  E(j,i) = c − 2i + k·(C_c − C_a − C_b)/2,  C_n = n(n+2).

The unlink value [a+1][b+1] is the multiset {a − 2i + b − 2j}. The identification of J with the
R-matrix trace of the braid σ₀^{2k} is the Rosso–Jones formula for torus links, a cited
published theorem and not proved here
(Ref: [rosso-jones1993] https://doi.org/10.1142/S0218216593000064). It is also checked in sympy
against an explicit R-matrix (computations/probes/lepton_two_colour).

Lepton reading (owner card 2026-12-04, τ = σ₀⁶σ₁⁻¹): e, μ, τ close to T(2,2), T(2,4), T(2,6),
so k = lk = 1, 2, 3. The Markov destabilisation from the 3-braid word to T(2,2k) is checked
in sympy (agreement through h⁴), not in Lean. This file proves, for all
b, d, k, the first four power sums of both multisets. Hence the cumulant differences

  K₂(J) − K₂(U) = k²·C_a·C_b/3,   K₃(J) − K₃(U) = −2(k³ − k)·C_a·C_b/3.

Reading q = e^h formally, the hʳ coefficient of log(J/[a+1][b+1]) is (K_r(J) − K_r(U))/r!,
so κ₂ = lk²/6 and κ₃ = −(lk³ − lk)/9 with lk = k. Everything here is over ℚ; no exp is used.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

open Finset

namespace QOU.Observations.LeptonTwoColourTorus

/-- The sl₂ Casimir `n(n+2)`. -/
def cas (t : ℚ) : ℚ := t * (t + 2)

/-- Power sums of the arithmetic progression `x, x − 2, …, x − 2n`, shifted by `K`. -/
def P (r : ℕ) (x K n : ℚ) : ℚ :=
  match r with
  | 0 => n + 1
  | 1 => K*n + K - n^2 + n*x - n + x
  | 2 => K^2*n + K^2 - 2*K*n^2 + 2*K*n*x - 2*K*n + 2*K*x + 4*n^3/3 - 2*n^2*x + 2*n^2 + n*x^2 - 2*n*x + 2*n/3 + x^2
  | 3 => K^3*n + K^3 - 3*K^2*n^2 + 3*K^2*n*x - 3*K^2*n + 3*K^2*x + 4*K*n^3 - 6*K*n^2*x + 6*K*n^2 + 3*K*n*x^2 - 6*K*n*x + 2*K*n + 3*K*x^2 - 2*n^4 + 4*n^3*x - 4*n^3 - 3*n^2*x^2 + 6*n^2*x - 2*n^2 + n*x^3 - 3*n*x^2 + 2*n*x + x^3
  | _ => 0

theorem inner_sum_0 (x K : ℚ) (n : ℕ) :
    ∑ i ∈ range (n + 1), (x - 2 * (i : ℚ) + K) ^ 0 = P 0 x K n := by
  induction n with
  | zero => rw [sum_range_one]; simp only [P]; push_cast; ring
  | succ n ih =>
    rw [sum_range_succ, ih]; simp only [P]; push_cast; ring

theorem inner_sum_1 (x K : ℚ) (n : ℕ) :
    ∑ i ∈ range (n + 1), (x - 2 * (i : ℚ) + K) ^ 1 = P 1 x K n := by
  induction n with
  | zero => rw [sum_range_one]; simp only [P]; push_cast; ring
  | succ n ih =>
    rw [sum_range_succ, ih]; simp only [P]; push_cast; ring

theorem inner_sum_2 (x K : ℚ) (n : ℕ) :
    ∑ i ∈ range (n + 1), (x - 2 * (i : ℚ) + K) ^ 2 = P 2 x K n := by
  induction n with
  | zero => rw [sum_range_one]; simp only [P]; push_cast; ring
  | succ n ih =>
    rw [sum_range_succ, ih]; simp only [P]; push_cast; ring

theorem inner_sum_3 (x K : ℚ) (n : ℕ) :
    ∑ i ∈ range (n + 1), (x - 2 * (i : ℚ) + K) ^ 3 = P 3 x K n := by
  induction n with
  | zero => rw [sum_range_one]; simp only [P]; push_cast; ring
  | succ n ih =>
    rw [sum_range_succ, ih]; simp only [P]; push_cast; ring

/-- Exponent of the two-colour trace of `T(2,2k)` at Clebsch–Gordan summand `c = d + 2j`. -/
def expo (b d k j i : ℕ) : ℚ :=
  ((d : ℚ) + 2 * j) - 2 * (i : ℚ) +
    (k : ℚ) * (cas ((d : ℚ) + 2 * j) - cas ((b : ℚ) + d) - cas b) / 2

/-- Inner sum over the weights of `V_c`. -/
def inner (r b d k j : ℕ) : ℚ := ∑ i ∈ range (d + 2 * j + 1), expo b d k j i ^ r

/-- `r`-th power sum of the exponent multiset of the two-colour trace (outer range `n + 1`). -/
def Sgen (r b d k n : ℕ) : ℚ := ∑ j ∈ range (n + 1), inner r b d k j

/-- Power sum of the two-colour trace of `T(2,2k)`, colours `a = b + d` and `b`. -/
def S (r b d k : ℕ) : ℚ := Sgen r b d k b

/-- Inner sum for the unlink multiset `{b − 2i + (a − 2j)}`. -/
def innerU (r b d j : ℕ) : ℚ :=
  ∑ i ∈ range (b + 1), ((b : ℚ) - 2 * (i : ℚ) + (((b + d : ℕ) : ℚ) - 2 * j)) ^ r

def Ugen (r b d n : ℕ) : ℚ := ∑ j ∈ range (n + 1), innerU r b d j

/-- Power sum of the unlink multiset (`[a+1][b+1]`). -/
def U (r b d : ℕ) : ℚ := Ugen r b d (b + d)

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
theorem Sgen_0 (b d k n : ℕ) :
    Sgen 0 b d k n = ((n:ℚ) + 1)*((d:ℚ) + (n:ℚ) + 1) := by
  induction n with
  | zero =>
    rw [Sgen, sum_range_one]; unfold inner expo; rw [inner_sum_0]
    simp only [P]; push_cast; ring
  | succ n ih =>
    rw [Sgen, sum_range_succ, ← Sgen, ih]; unfold inner expo; rw [inner_sum_0]
    simp only [P]; push_cast; ring

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
theorem Sgen_1 (b d k n : ℕ) :
    Sgen 1 b d k n = -(k:ℚ)*((b:ℚ) - (n:ℚ))*((n:ℚ) + 1)*((d:ℚ) + (n:ℚ) + 1)*((b:ℚ) + (d:ℚ) + (n:ℚ) + 2) := by
  induction n with
  | zero =>
    rw [Sgen, sum_range_one]; unfold inner expo; rw [inner_sum_1]
    simp only [P, cas]; push_cast; ring
  | succ n ih =>
    rw [Sgen, sum_range_succ, ← Sgen, ih]; unfold inner expo; rw [inner_sum_1]
    simp only [P, cas]; push_cast; ring

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
theorem Sgen_2 (b d k n : ℕ) :
    Sgen 2 b d k n = ((n:ℚ) + 1)*((d:ℚ) + (n:ℚ) + 1)*(3*(b:ℚ)^4*(k:ℚ)^2 + 6*(b:ℚ)^3*(d:ℚ)*(k:ℚ)^2 + 12*(b:ℚ)^3*(k:ℚ)^2 + 3*(b:ℚ)^2*(d:ℚ)^2*(k:ℚ)^2 - 6*(b:ℚ)^2*(d:ℚ)*(k:ℚ)^2*(n:ℚ) + 12*(b:ℚ)^2*(d:ℚ)*(k:ℚ)^2 - 6*(b:ℚ)^2*(k:ℚ)^2*(n:ℚ)^2 - 12*(b:ℚ)^2*(k:ℚ)^2*(n:ℚ) + 12*(b:ℚ)^2*(k:ℚ)^2 - 6*(b:ℚ)*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ) - 6*(b:ℚ)*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^2 - 24*(b:ℚ)*(d:ℚ)*(k:ℚ)^2*(n:ℚ) - 12*(b:ℚ)*(k:ℚ)^2*(n:ℚ)^2 - 24*(b:ℚ)*(k:ℚ)^2*(n:ℚ) + 4*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ)^2 + 2*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ) + (d:ℚ)^2 + 8*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^3 + 18*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^2 + 4*(d:ℚ)*(k:ℚ)^2*(n:ℚ) + 2*(d:ℚ)*(n:ℚ) + 2*(d:ℚ) + 4*(k:ℚ)^2*(n:ℚ)^4 + 16*(k:ℚ)^2*(n:ℚ)^3 + 16*(k:ℚ)^2*(n:ℚ)^2 + 2*(n:ℚ)^2 + 4*(n:ℚ))/3 := by
  induction n with
  | zero =>
    rw [Sgen, sum_range_one]; unfold inner expo; rw [inner_sum_2]
    simp only [P, cas]; push_cast; ring
  | succ n ih =>
    rw [Sgen, sum_range_succ, ← Sgen, ih]; unfold inner expo; rw [inner_sum_2]
    simp only [P, cas]; push_cast; ring

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
theorem Sgen_3 (b d k n : ℕ) :
    Sgen 3 b d k n = -(k:ℚ)*((n:ℚ) + 1)*((d:ℚ) + (n:ℚ) + 1)*(3*(b:ℚ)^6*(k:ℚ)^2 + 9*(b:ℚ)^5*(d:ℚ)*(k:ℚ)^2 + 18*(b:ℚ)^5*(k:ℚ)^2 + 9*(b:ℚ)^4*(d:ℚ)^2*(k:ℚ)^2 - 9*(b:ℚ)^4*(d:ℚ)*(k:ℚ)^2*(n:ℚ) + 36*(b:ℚ)^4*(d:ℚ)*(k:ℚ)^2 - 9*(b:ℚ)^4*(k:ℚ)^2*(n:ℚ)^2 - 18*(b:ℚ)^4*(k:ℚ)^2*(n:ℚ) + 36*(b:ℚ)^4*(k:ℚ)^2 + 3*(b:ℚ)^3*(d:ℚ)^3*(k:ℚ)^2 - 18*(b:ℚ)^3*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ) + 18*(b:ℚ)^3*(d:ℚ)^2*(k:ℚ)^2 - 18*(b:ℚ)^3*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^2 - 72*(b:ℚ)^3*(d:ℚ)*(k:ℚ)^2*(n:ℚ) + 36*(b:ℚ)^3*(d:ℚ)*(k:ℚ)^2 - 36*(b:ℚ)^3*(k:ℚ)^2*(n:ℚ)^2 - 72*(b:ℚ)^3*(k:ℚ)^2*(n:ℚ) + 24*(b:ℚ)^3*(k:ℚ)^2 - 9*(b:ℚ)^2*(d:ℚ)^3*(k:ℚ)^2*(n:ℚ) + 3*(b:ℚ)^2*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ)^2 - 48*(b:ℚ)^2*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ) + 3*(b:ℚ)^2*(d:ℚ)^2 + 24*(b:ℚ)^2*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^3 + 18*(b:ℚ)^2*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^2 - 96*(b:ℚ)^2*(d:ℚ)*(k:ℚ)^2*(n:ℚ) + 6*(b:ℚ)^2*(d:ℚ)*(n:ℚ) + 6*(b:ℚ)^2*(d:ℚ) + 12*(b:ℚ)^2*(k:ℚ)^2*(n:ℚ)^4 + 48*(b:ℚ)^2*(k:ℚ)^2*(n:ℚ)^3 + 12*(b:ℚ)^2*(k:ℚ)^2*(n:ℚ)^2 - 72*(b:ℚ)^2*(k:ℚ)^2*(n:ℚ) + 6*(b:ℚ)^2*(n:ℚ)^2 + 12*(b:ℚ)^2*(n:ℚ) + 12*(b:ℚ)*(d:ℚ)^3*(k:ℚ)^2*(n:ℚ)^2 + 6*(b:ℚ)*(d:ℚ)^3*(k:ℚ)^2*(n:ℚ) + 3*(b:ℚ)*(d:ℚ)^3 + 24*(b:ℚ)*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ)^3 + 78*(b:ℚ)*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ)^2 + 24*(b:ℚ)*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ) + 6*(b:ℚ)*(d:ℚ)^2*(n:ℚ) + 12*(b:ℚ)*(d:ℚ)^2 + 12*(b:ℚ)*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^4 + 96*(b:ℚ)*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^3 + 156*(b:ℚ)*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^2 + 24*(b:ℚ)*(d:ℚ)*(k:ℚ)^2*(n:ℚ) + 6*(b:ℚ)*(d:ℚ)*(n:ℚ)^2 + 24*(b:ℚ)*(d:ℚ)*(n:ℚ) + 12*(b:ℚ)*(d:ℚ) + 24*(b:ℚ)*(k:ℚ)^2*(n:ℚ)^4 + 96*(b:ℚ)*(k:ℚ)^2*(n:ℚ)^3 + 96*(b:ℚ)*(k:ℚ)^2*(n:ℚ)^2 + 12*(b:ℚ)*(n:ℚ)^2 + 24*(b:ℚ)*(n:ℚ) - 6*(d:ℚ)^3*(k:ℚ)^2*(n:ℚ)^3 - 6*(d:ℚ)^3*(k:ℚ)^2*(n:ℚ)^2 - 3*(d:ℚ)^3*(n:ℚ) - 18*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ)^4 - 48*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ)^3 - 22*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ)^2 + 4*(d:ℚ)^2*(k:ℚ)^2*(n:ℚ) - 11*(d:ℚ)^2*(n:ℚ)^2 - 16*(d:ℚ)^2*(n:ℚ) - 18*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^5 - 78*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^4 - 92*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^3 - 12*(d:ℚ)*(k:ℚ)^2*(n:ℚ)^2 + 8*(d:ℚ)*(k:ℚ)^2*(n:ℚ) - 16*(d:ℚ)*(n:ℚ)^3 - 42*(d:ℚ)*(n:ℚ)^2 - 20*(d:ℚ)*(n:ℚ) - 6*(k:ℚ)^2*(n:ℚ)^6 - 36*(k:ℚ)^2*(n:ℚ)^5 - 70*(k:ℚ)^2*(n:ℚ)^4 - 40*(k:ℚ)^2*(n:ℚ)^3 + 8*(k:ℚ)^2*(n:ℚ)^2 - 8*(n:ℚ)^4 - 32*(n:ℚ)^3 - 32*(n:ℚ)^2)/3 := by
  induction n with
  | zero =>
    rw [Sgen, sum_range_one]; unfold inner expo; rw [inner_sum_3]
    simp only [P, cas]; push_cast; ring
  | succ n ih =>
    rw [Sgen, sum_range_succ, ← Sgen, ih]; unfold inner expo; rw [inner_sum_3]
    simp only [P, cas]; push_cast; ring

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
theorem Ugen_0 (b d n : ℕ) :
    Ugen 0 b d n = ((b:ℚ) + 1)*((n:ℚ) + 1) := by
  induction n with
  | zero =>
    rw [Ugen, sum_range_one]; unfold innerU; rw [inner_sum_0]
    simp only [P]; push_cast; ring
  | succ n ih =>
    rw [Ugen, sum_range_succ, ← Ugen, ih]; unfold innerU; rw [inner_sum_0]
    simp only [P]; push_cast; ring

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
theorem Ugen_1 (b d n : ℕ) :
    Ugen 1 b d n = ((b:ℚ) + 1)*((n:ℚ) + 1)*((b:ℚ) + (d:ℚ) - (n:ℚ)) := by
  induction n with
  | zero =>
    rw [Ugen, sum_range_one]; unfold innerU; rw [inner_sum_1]
    simp only [P]; push_cast; ring
  | succ n ih =>
    rw [Ugen, sum_range_succ, ← Ugen, ih]; unfold innerU; rw [inner_sum_1]
    simp only [P]; push_cast; ring

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
theorem Ugen_2 (b d n : ℕ) :
    Ugen 2 b d n = ((b:ℚ) + 1)*((n:ℚ) + 1)*(4*(b:ℚ)^2 + 6*(b:ℚ)*(d:ℚ) - 6*(b:ℚ)*(n:ℚ) + 2*(b:ℚ) + 3*(d:ℚ)^2 - 6*(d:ℚ)*(n:ℚ) + 4*(n:ℚ)^2 + 2*(n:ℚ))/3 := by
  induction n with
  | zero =>
    rw [Ugen, sum_range_one]; unfold innerU; rw [inner_sum_2]
    simp only [P]; push_cast; ring
  | succ n ih =>
    rw [Ugen, sum_range_succ, ← Ugen, ih]; unfold innerU; rw [inner_sum_2]
    simp only [P]; push_cast; ring

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
theorem Ugen_3 (b d n : ℕ) :
    Ugen 3 b d n = ((b:ℚ) + 1)*((n:ℚ) + 1)*((b:ℚ) + (d:ℚ) - (n:ℚ))*(2*(b:ℚ)^2 + 2*(b:ℚ)*(d:ℚ) - 2*(b:ℚ)*(n:ℚ) + 2*(b:ℚ) + (d:ℚ)^2 - 2*(d:ℚ)*(n:ℚ) + 2*(n:ℚ)^2 + 2*(n:ℚ)) := by
  induction n with
  | zero =>
    rw [Ugen, sum_range_one]; unfold innerU; rw [inner_sum_3]
    simp only [P]; push_cast; ring
  | succ n ih =>
    rw [Ugen, sum_range_succ, ← Ugen, ih]; unfold innerU; rw [inner_sum_3]
    simp only [P]; push_cast; ring

theorem S_zero (b d k : ℕ) : S 0 b d k = ((b : ℚ) + 1) * ((b : ℚ) + d + 1) := by
  rw [S, Sgen_0]; ring

theorem U_zero (b d : ℕ) : U 0 b d = S 0 b d 0 := by
  rw [U, Ugen_0, S_zero]; push_cast; ring

theorem S_one (b d k : ℕ) : S 1 b d k = 0 := by rw [S, Sgen_1]; ring

theorem U_one (b d : ℕ) : U 1 b d = 0 := by rw [U, Ugen_1]; push_cast; ring

theorem U_three (b d : ℕ) : U 3 b d = 0 := by rw [U, Ugen_3]; push_cast; ring

theorem S_three (b d k : ℕ) :
    S 3 b d k = -2 * (b : ℚ) * k * (b + 1) * (b + 2) * (b + d) * (k - 1) * (k + 1)
      * (b + d + 1) * (b + d + 2) / 3 := by
  rw [S, Sgen_3]; ring

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
/-- Second cumulant: the `h²` term of `log C` is `lk²·C_a·C_b/6` with `lk = k`. -/
theorem kappa_two (b d k : ℕ) :
    (S 2 b d k - U 2 b d) / S 0 b d k / 2 = (k : ℚ) ^ 2 * cas ((b : ℚ) + d) * cas b / 6 := by
  have h0 : S 0 b d k ≠ 0 := by rw [S_zero]; positivity
  rw [div_div, div_eq_iff (mul_ne_zero h0 two_ne_zero), S_zero, S, U, Sgen_2, Ugen_2]
  simp only [cas]; push_cast; ring

/-- Third cumulant: the `h³` term of `log C` is `−(lk³ − lk)·C_a·C_b/9` with `lk = k`. -/
theorem kappa_three (b d k : ℕ) :
    (S 3 b d k - U 3 b d) / S 0 b d k / 6
      = -((k : ℚ) ^ 3 - k) * cas ((b : ℚ) + d) * cas b / 9 := by
  have h0 : S 0 b d k ≠ 0 := by rw [S_zero]; positivity
  rw [div_div, div_eq_iff (mul_ne_zero h0 (by norm_num)), S_three, U_three, S_zero]
  simp only [cas]; ring

/-- The first cumulant vanishes for both multisets (no `h¹` term after framing correction). -/
theorem kappa_one (b d k : ℕ) : S 1 b d k = U 1 b d := by rw [S_one, U_one]

end QOU.Observations.LeptonTwoColourTorus
