import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The aether network of the field-sum pressure, and its shunt

Companion to `prop:field-sum-quantum-pressure` (PR #12980), where the network `(V, κ)` and the
shunt `m²` are free. This file derives the shunt from the network, for the one network the
corpus attaches to the aether: a fusion graph, with the quantum dimensions as its amplitude
(`prop:discrete-quantum-pressure` (e)–(f)). Everything is over a commutative ring.

**Defect law (`fieldSum_fusion_defect`).** Let `κ = N` be the multiplicities of `− ⊗ X` and let
`d` satisfy the fusion rule `Σ_B N_AB d_B = d_X d_A`. For every shunt `m²`,
`((L + m²) d)_A = (deg A + m² − d_X) d_A`, where `L = −Δ`. So the quantum-dimension amplitude
is a field-sum pressure whose sources sit exactly where `deg A ≠ d_X − m²`.

**Shunt (`shunt_unique`).** If `d_A` is not a zero divisor, the source at `A` vanishes iff
`m² = d_X − deg A`. One uniform shunt is source-free at every vertex of a given degree `k`, and
only `m² = d_X − k`. On the fusion graph of `V₁` for `U_q(sl₂)` the bulk degree is `2` and
`d_X = q + q⁻¹`, so `m² = [2] − 2` (`sl2_shunt`, `sl2_halfLine_defect`, `sl2_shunt_unique`); this is the colour-ladder shunt of
`prop:colour-ladder-massive-kenyon-chain`, now forced rather than read off.

**The vacuum is the only source (`sl2_quantumDim_source`).** On the half-line `V₀ − V₁ − ⋯`
with `m² = [2] − 2`, the quantum dimensions satisfy `(L + m²) d = −δ_{V₀}`: the vacuum carries
charge `−1`, and every other colour is source-free.

**Vacuum Green function (`sl2_vacuum_green`).** With `t = q⁻¹` (`q t = 1`) and `c (q − 1) = 1`,
`g_n = c tⁿ` solves `(L + m²) g = δ_{V₀}` on the half-line. Its value at the vacuum, the
driving-point resistance from `V₀` to ground, is `c = 1/(q − 1)`, and the decay per colour
step is `q⁻¹`.

No measured value enters. No `sorry`, no axiom.
-/

namespace QOU.FluidDynamics.AetherNetworkShunt

open Finset

section General

variable {V K : Type*} [Fintype V] [CommRing K]

/-- The grounded network operator `L + m²`, `L = −Δ`, with weights `κ`. -/
def shuntedOp (κ : V → V → K) (m2 : K) (a : V → K) (A : V) : K :=
  (∑ B, κ A B * (a A - a B)) + m2 * a A

/-- Weighted degree. -/
def deg (κ : V → V → K) (A : V) : K := ∑ B, κ A B

/-- **Defect law.** For an amplitude obeying the fusion rule `Σ_B κ_AB d_B = d_X d_A`, the
shunted operator acts at `A` by the scalar `deg A + m² − d_X`. -/
theorem fieldSum_fusion_defect (κ : V → V → K) (m2 dX : K) (d : V → K) (A : V)
    (hfus : ∑ B, κ A B * d B = dX * d A) :
    shuntedOp κ m2 d A = (deg κ A + m2 - dX) * d A := by
  have h : ∑ B, κ A B * (d A - d B) = deg κ A * d A - ∑ B, κ A B * d B := by
    simp only [deg, mul_sub, Finset.sum_sub_distrib]
    rw [Finset.sum_mul]
  unfold shuntedOp
  rw [h, hfus]
  ring

/-- **The shunt is forced.** If `d_A` is not a zero divisor, the fusion amplitude is source-free
at `A` iff `m² = d_X − deg A`. -/
theorem shunt_unique (κ : V → V → K) (m2 dX : K) (d : V → K) (A : V)
    (hfus : ∑ B, κ A B * d B = dX * d A)
    (hreg : ∀ x : K, x * d A = 0 → x = 0) :
    shuntedOp κ m2 d A = 0 ↔ m2 = dX - deg κ A := by
  rw [fieldSum_fusion_defect κ m2 dX d A hfus]
  constructor
  · intro h
    have := hreg _ h
    linear_combination this
  · intro h
    rw [h]; ring

/-- One uniform shunt cannot make the fusion amplitude source-free at two vertices of
different degree. -/
theorem shunt_not_uniform (κ : V → V → K) (m2 dX : K) (d : V → K) (A A' : V)
    (hfusA : ∑ B, κ A B * d B = dX * d A) (hfusA' : ∑ B, κ A' B * d B = dX * d A')
    (hregA : ∀ x : K, x * d A = 0 → x = 0) (hregA' : ∀ x : K, x * d A' = 0 → x = 0)
    (h0 : shuntedOp κ m2 d A = 0) (h0' : shuntedOp κ m2 d A' = 0) :
    deg κ A = deg κ A' := by
  have e := (shunt_unique κ m2 dX d A hfusA hregA).1 h0
  have e' := (shunt_unique κ m2 dX d A' hfusA' hregA').1 h0'
  linear_combination e - e'

end General

section HalfLine

/-! ### The `sl₂` fusion graph of `V₁`: the half-line `V₀ − V₁ − V₂ − ⋯`

Ring-first: `q, t` with `q t = 1` (so `t = q⁻¹` and `[2] = q + t`). The operator is written
row by row: `V₀` has the one neighbour `V₁`, and `V_n` (`n ≥ 1`) has `V_{n−1}`, `V_{n+1}`. -/

variable {K : Type*} [CommRing K]

/-- The shunted operator on the half-line, with unit weights. -/
def halfLineOp (m2 : K) (a : ℕ → K) : ℕ → K
  | 0 => (a 0 - a 1) + m2 * a 0
  | n + 1 => (a (n + 1) - a n) + (a (n + 1) - a (n + 2)) + m2 * a (n + 1)

/-- **`sl₂` shunt.** The bulk degree of the half-line is `2`, so the forced shunt is
`d_X − 2 = [2] − 2`; over a ring with `q t = 1` it equals `t (q − 1)²`. -/
theorem sl2_shunt (q t : K) (hqt : q * t = 1) : (q + t) - 2 = t * (q - 1) ^ 2 := by
  linear_combination (-(q) + 2) * hqt

/-- **Half-line defect law.** On the half-line the fusion rule of `V₁` makes the shunted operator
act at `V_{n+1}` (degree `2`) by the scalar `2 + m² − [2]`, for every shunt `m²`. -/
theorem sl2_halfLine_defect (q t m2 : K) (d : ℕ → K)
    (hrec : ∀ n, d (n + 2) = (q + t) * d (n + 1) - d n) (n : ℕ) :
    halfLineOp m2 d (n + 1) = (2 + m2 - (q + t)) * d (n + 1) := by
  simp only [halfLineOp, hrec n]; ring

/-- **The `sl₂` shunt is forced.** If `d_{n+1}` is not a zero divisor, `d` is source-free at
`V_{n+1}` iff `m² = [2] − 2`. -/
theorem sl2_shunt_unique (q t m2 : K) (d : ℕ → K)
    (hrec : ∀ n, d (n + 2) = (q + t) * d (n + 1) - d n) (n : ℕ)
    (hreg : ∀ x : K, x * d (n + 1) = 0 → x = 0) :
    halfLineOp m2 d (n + 1) = 0 ↔ m2 = (q + t) - 2 := by
  rw [sl2_halfLine_defect q t m2 d hrec n]
  constructor
  · intro h
    have := hreg _ h
    linear_combination this
  · intro h
    rw [h]; ring

/-- **The vacuum is the only source.** If `d₀ = 1`, `d₁ = [2]` and `d` obeys the fusion rule
`d_{n+2} = [2] d_{n+1} − d_n` of `V₁`, then with `m² = [2] − 2` the quantum dimensions are the
field-sum pressure of the single charge `−1` at the vacuum. -/
theorem sl2_quantumDim_source (q t : K) (d : ℕ → K)
    (h0 : d 0 = 1) (h1 : d 1 = q + t)
    (hrec : ∀ n, d (n + 2) = (q + t) * d (n + 1) - d n) :
    halfLineOp ((q + t) - 2) d 0 = -1 ∧ ∀ n, halfLineOp ((q + t) - 2) d (n + 1) = 0 := by
  refine ⟨?_, fun n => ?_⟩
  · simp only [halfLineOp, h0, h1]; ring
  · simp only [halfLineOp, hrec n]; ring

/-- **Vacuum Green function.** With `q t = 1` and `c (q − 1) = 1`, the profile `g_n = c tⁿ`
solves `(L + m²) g = δ_{V₀}` for `m² = [2] − 2`. Its value at the vacuum is `c = 1/(q − 1)`. -/
theorem sl2_vacuum_green (q t c : K) (hqt : q * t = 1) (hc : c * (q - 1) = 1) :
    halfLineOp ((q + t) - 2) (fun n => c * t ^ n) 0 = 1 ∧
      ∀ n, halfLineOp ((q + t) - 2) (fun n => c * t ^ n) (n + 1) = 0 := by
  refine ⟨?_, fun n => ?_⟩
  · simp only [halfLineOp, pow_zero, pow_one]
    linear_combination hc
  · simp only [halfLineOp]
    linear_combination (c * t ^ n) * hqt

/-- The decay per colour step of the vacuum Green function is `t = q⁻¹`. -/
theorem sl2_vacuum_green_step (t c : K) (n : ℕ) : c * t ^ (n + 1) = t * (c * t ^ n) := by ring

/-! ### Particle sources: the pairing with the quantum dimensions -/

/-- **Green's identity on the half-line.** For any two profiles, the pairing of each with the
other's image under `L + m²`, summed over `V₀, …, V_N`, is the Casoratian at the cut. -/
theorem halfLine_green_identity (m2 : K) (u v : ℕ → K) (N : ℕ) :
    ∑ n ∈ Finset.range (N + 1), (u n * halfLineOp m2 v n - v n * halfLineOp m2 u n) =
      v N * u (N + 1) - u N * v (N + 1) := by
  induction N with
  | zero => simp [halfLineOp]; ring
  | succ N ih =>
    rw [Finset.sum_range_succ, ih]
    simp only [halfLineOp]
    ring

/-- The quantum dimensions satisfy `d_{n+1} − t d_n = q^{n+1}`. -/
theorem quantumDim_casoratian_step (q t : K) (hqt : q * t = 1) (d : ℕ → K)
    (h0 : d 0 = 1) (h1 : d 1 = q + t)
    (hrec : ∀ n, d (n + 2) = (q + t) * d (n + 1) - d n) (n : ℕ) :
    d (n + 1) - t * d n = q ^ (n + 1) := by
  induction n with
  | zero => rw [h1, h0]; ring
  | succ n ih =>
    rw [hrec n, pow_succ]
    linear_combination q * ih + d n * hqt

/-- **The trace pairing is read from the field outside.** Let `P` be a field-sum pressure on the
half-line with the forced shunt `[2] − 2` and sources `J`, and suppose that from the colour `N`
on it is the decaying profile `C tⁿ`. Then the pairing of the sources with the quantum
dimensions is `q C − P₀`: `Σ_{n ≤ N} d_n J_n + P_0 = q C`. -/
theorem source_pairing_far_field (q t C : K) (hqt : q * t = 1) (d P J : ℕ → K)
    (h0 : d 0 = 1) (h1 : d 1 = q + t)
    (hrec : ∀ n, d (n + 2) = (q + t) * d (n + 1) - d n)
    (hP : ∀ n, halfLineOp ((q + t) - 2) P n = J n) (N : ℕ)
    (hN : P N = C * t ^ N) (hN1 : P (N + 1) = C * t ^ (N + 1)) :
    ∑ n ∈ Finset.range (N + 1), d n * J n + P 0 = q * C := by
  have hg := halfLine_green_identity ((q + t) - 2) d P N
  obtain ⟨hd0, hdn⟩ := sl2_quantumDim_source q t d h0 h1 hrec
  have hsum : ∑ n ∈ Finset.range (N + 1), (d n * halfLineOp ((q + t) - 2) P n -
      P n * halfLineOp ((q + t) - 2) d n) =
      ∑ n ∈ Finset.range (N + 1), d n * J n + P 0 := by
    rw [Finset.sum_sub_distrib, Finset.sum_range_succ' (fun n => P n * _)]
    simp only [hdn, hd0, hP, mul_zero, Finset.sum_const_zero, zero_add]
    ring
  rw [← hsum, hg, hN, hN1]
  have hc := quantumDim_casoratian_step q t hqt d h0 h1 hrec N
  have htq : t ^ N * q ^ N = 1 := by rw [← mul_pow, mul_comm, hqt, one_pow]
  linear_combination (C * t ^ N) * hc + (C * q) * htq

end HalfLine

end QOU.FluidDynamics.AetherNetworkShunt
