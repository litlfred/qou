/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-!
# Isospin-symmetric pairing costs `T(T+1)`

On one shell with `Ω` pair slots per species, let `P†₁, P†₂, P†₃` create the three isovector pairs (Cartesian
components), `P₁, P₂, P₃` remove them, let `K` count pairs and let `L₁, L₂, L₃` generate isospin rotations
(`T_a = i L_a`, so `T² = -(L₁² + L₂² + L₃²)` and no imaginary unit is needed). They satisfy

* `[P†_a, P†_b] = 0`, `[L_a, P†_b] = ε_{abc} P†_c`, `[K, P†_b] = P†_b`,
* `[P_a, P†_b] = δ_{ab} (Ω - K) - ε_{abc} L_c`.

From these relations alone, over any commutative ring:

* `invariant_comm`: `C = 2 Σ P†_a P_a + T² + K² - (2Ω + 3) K` commutes with every
  polynomial in the `P†_b`;
* `pairing_energy`: on every state made of pairs, with `m` pairs and `T² = τ`,
  `2 Σ P†_a P_a = m (2Ω + 3 - m) - τ`.

So the pairing energy `-G Σ P†_a P_a` contains `+ (G/2) T(T+1)`: at fixed particle number the dependence on isospin
is `T(T+1)`, and its linear part is not a free number (`isospin_shape`, with `|N - Z| = 2T`). This is the
one-shell result quoted from Talmi in Neergård, nucl-th/0201009.

The relations are hypotheses here. That fermion pairs satisfy them is not proved in this file.
-/

set_option autoImplicit false

namespace QOU.Nuclear.IsovectorPairing

variable {R : Type*} [CommRing R] {E : Type*} [Ring E] [Algebra R E]

/-- The pair operators of one shell and their relations. `c a` is `P†_a`, `p a` is `P_a`. -/
structure PairAlgebra (Ω : R) (c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K : E) : Prop where
  cc₁₂ : c₁ * c₂ = c₂ * c₁
  cc₁₃ : c₁ * c₃ = c₃ * c₁
  cc₂₃ : c₂ * c₃ = c₃ * c₂
  k₁ : K * c₁ = c₁ * K + c₁
  k₂ : K * c₂ = c₂ * K + c₂
  k₃ : K * c₃ = c₃ * K + c₃
  l₁₁ : L₁ * c₁ = c₁ * L₁
  l₁₂ : L₁ * c₂ = c₂ * L₁ + c₃
  l₁₃ : L₁ * c₃ = c₃ * L₁ - c₂
  l₂₁ : L₂ * c₁ = c₁ * L₂ - c₃
  l₂₂ : L₂ * c₂ = c₂ * L₂
  l₂₃ : L₂ * c₃ = c₃ * L₂ + c₁
  l₃₁ : L₃ * c₁ = c₁ * L₃ + c₂
  l₃₂ : L₃ * c₂ = c₂ * L₃ - c₁
  l₃₃ : L₃ * c₃ = c₃ * L₃
  p₁₁ : p₁ * c₁ = c₁ * p₁ + (algebraMap R E Ω - K)
  p₁₂ : p₁ * c₂ = c₂ * p₁ - L₃
  p₁₃ : p₁ * c₃ = c₃ * p₁ + L₂
  p₂₁ : p₂ * c₁ = c₁ * p₂ + L₃
  p₂₂ : p₂ * c₂ = c₂ * p₂ + (algebraMap R E Ω - K)
  p₂₃ : p₂ * c₃ = c₃ * p₂ - L₁
  p₃₁ : p₃ * c₁ = c₁ * p₃ - L₂
  p₃₂ : p₃ * c₂ = c₂ * p₃ + L₁
  p₃₃ : p₃ * c₃ = c₃ * p₃ + (algebraMap R E Ω - K)

/-- The pair counting operator of the force, `Σ P†_a P_a`. -/
def pairSum (c₁ c₂ c₃ p₁ p₂ p₃ : E) : E := c₁ * p₁ + c₂ * p₂ + c₃ * p₃

/-- Total isospin squared, `T² = -(L₁² + L₂² + L₃²)`. -/
def isoSq (L₁ L₂ L₃ : E) : E := -(L₁ * L₁ + L₂ * L₂ + L₃ * L₃)

/-- The invariant `2 Σ P†P + T² + K² - (2Ω + 3) K`. -/
def invariant (Ω : R) (c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K : E) : E :=
  2 * pairSum c₁ c₂ c₃ p₁ p₂ p₃ + isoSq L₁ L₂ L₃ + K * K
    - (2 * algebraMap R E Ω + 3) * K

section

variable {Ω : R} {c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K : E}

/-- The relations are unchanged by the cyclic relabelling `1 → 2 → 3 → 1`. -/
theorem PairAlgebra.cycle (h : PairAlgebra Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K) :
    PairAlgebra Ω c₂ c₃ c₁ p₂ p₃ p₁ L₂ L₃ L₁ K where
  cc₁₂ := h.cc₂₃
  cc₁₃ := h.cc₁₂.symm
  cc₂₃ := h.cc₁₃.symm
  k₁ := h.k₂
  k₂ := h.k₃
  k₃ := h.k₁
  l₁₁ := h.l₂₂
  l₁₂ := h.l₂₃
  l₁₃ := h.l₂₁
  l₂₁ := h.l₃₂
  l₂₂ := h.l₃₃
  l₂₃ := h.l₃₁
  l₃₁ := h.l₁₂
  l₃₂ := h.l₁₃
  l₃₃ := h.l₁₁
  p₁₁ := h.p₂₂
  p₁₂ := h.p₂₃
  p₁₃ := h.p₂₁
  p₂₁ := h.p₃₂
  p₂₂ := h.p₃₃
  p₂₃ := h.p₃₁
  p₃₁ := h.p₁₂
  p₃₂ := h.p₁₃
  p₃₃ := h.p₁₁

theorem invariant_cycle :
    invariant Ω c₂ c₃ c₁ p₂ p₃ p₁ L₂ L₃ L₁ K = invariant Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K := by
  simp only [invariant, pairSum, isoSq]
  noncomm_ring

/-- The invariant commutes with `P†₁`. -/
theorem invariant_comm₁ (h : PairAlgebra Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K) :
    invariant Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K * c₁
      = c₁ * invariant Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K := by
  have hΩ : algebraMap R E Ω * c₁ = c₁ * algebraMap R E Ω := Algebra.commutes Ω c₁
  have hK : algebraMap R E Ω * K = K * algebraMap R E Ω := Algebra.commutes Ω K
  have e₁ : c₁ * p₁ * c₁ = c₁ * (c₁ * p₁) + c₁ * (algebraMap R E Ω - K) := by
    rw [mul_assoc, h.p₁₁, mul_add]
  have e₂ : c₂ * p₂ * c₁ = c₁ * (c₂ * p₂) + c₂ * L₃ := by
    rw [mul_assoc, h.p₂₁, mul_add, ← mul_assoc, ← h.cc₁₂, mul_assoc]
  have e₃ : c₃ * p₃ * c₁ = c₁ * (c₃ * p₃) - c₃ * L₂ := by
    rw [mul_assoc, h.p₃₁, mul_sub, ← mul_assoc, ← h.cc₁₃, mul_assoc]
  have f₁ : L₁ * L₁ * c₁ = c₁ * (L₁ * L₁) := by
    rw [mul_assoc, h.l₁₁, ← mul_assoc, h.l₁₁, mul_assoc]
  have f₂ : L₂ * L₂ * c₁ = c₁ * (L₂ * L₂) - 2 * (c₃ * L₂) - c₁ := by
    rw [mul_assoc, h.l₂₁, mul_sub, ← mul_assoc, h.l₂₁, h.l₂₃]
    noncomm_ring
  have f₃ : L₃ * L₃ * c₁ = c₁ * (L₃ * L₃) + 2 * (c₂ * L₃) - c₁ := by
    rw [mul_assoc, h.l₃₁, mul_add, ← mul_assoc, h.l₃₁, h.l₃₂]
    noncomm_ring
  have g₁ : K * K * c₁ = c₁ * (K * K) + 2 * (c₁ * K) + c₁ := by
    rw [mul_assoc, h.k₁, mul_add, ← mul_assoc, h.k₁]
    noncomm_ring
  have g₂ : algebraMap R E Ω * K * c₁
      = c₁ * (algebraMap R E Ω * K) + c₁ * algebraMap R E Ω := by
    rw [mul_assoc, h.k₁, mul_add, ← mul_assoc, hΩ, mul_assoc]
  calc invariant Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K * c₁
      = 2 * (c₁ * p₁ * c₁ + c₂ * p₂ * c₁ + c₃ * p₃ * c₁)
        - (L₁ * L₁ * c₁ + L₂ * L₂ * c₁ + L₃ * L₃ * c₁) + K * K * c₁
        - (2 * (algebraMap R E Ω * K * c₁) + 3 * (K * c₁)) := by
        simp only [invariant, pairSum, isoSq]; noncomm_ring
    _ = c₁ * invariant Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K := by
        rw [e₁, e₂, e₃, f₁, f₂, f₃, g₁, g₂, h.k₁]
        simp only [invariant, pairSum, isoSq]; noncomm_ring

/-- The invariant commutes with everything built from the three pair creators. -/
theorem invariant_comm (h : PairAlgebra Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K) {Φ : E}
    (hΦ : Φ ∈ Algebra.adjoin R ({c₁, c₂, c₃} : Set E)) :
    Commute (invariant Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K) Φ := by
  have h₂ := invariant_comm₁ h.cycle
  have h₃ := invariant_comm₁ h.cycle.cycle
  rw [invariant_cycle] at h₂
  rw [invariant_cycle, invariant_cycle] at h₃
  induction hΦ using Algebra.adjoin_induction with
  | mem x hx =>
    rcases hx with rfl | rfl | rfl
    · exact invariant_comm₁ h
    · exact h₂
    · exact h₃
  | algebraMap r => exact (Algebra.commutes r _).symm
  | add x y _ _ hx hy => exact hx.add_right hy
  | mul x y _ _ hx hy => exact hx.mul_right hy

/-- **Pairing energy.** On a state `Φ v` made of pairs over an empty state `v`, with `m` pairs and
`T² = τ`, the pairing sum has the value `m (2Ω + 3 - m) - τ` (twice it, to avoid halves). States are
elements of `E` acted on from the left, as in `QuasiSpinSeniorityStaggering`. -/
theorem pairing_energy (h : PairAlgebra Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K) {Φ : E}
    (hΦ : Φ ∈ Algebra.adjoin R ({c₁, c₂, c₃} : Set E)) {v : E}
    (hp₁ : p₁ * v = 0) (hp₂ : p₂ * v = 0) (hp₃ : p₃ * v = 0)
    (hL₁ : L₁ * v = 0) (hL₂ : L₂ * v = 0) (hL₃ : L₃ * v = 0) (hK : K * v = 0) {m τ : R}
    (hm : K * (Φ * v) = algebraMap R E m * (Φ * v))
    (hτ : isoSq L₁ L₂ L₃ * (Φ * v) = algebraMap R E τ * (Φ * v)) :
    2 * pairSum c₁ c₂ c₃ p₁ p₂ p₃ * (Φ * v)
      = algebraMap R E (m * (2 * Ω + 3 - m) - τ) * (Φ * v) := by
  have h0 : invariant Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K * (Φ * v) = 0 := by
    rw [← mul_assoc, (invariant_comm h hΦ).eq, mul_assoc]
    simp [invariant, pairSum, isoSq, sub_mul, add_mul, mul_assoc, hp₁, hp₂, hp₃, hL₁, hL₂, hL₃, hK]
  have hKK : K * K * (Φ * v) = algebraMap R E (m * m) * (Φ * v) := by
    rw [mul_assoc, hm, ← mul_assoc, ← Algebra.commutes, mul_assoc, hm, ← mul_assoc, ← map_mul]
  have hΩK : (2 * algebraMap R E Ω + 3) * K * (Φ * v)
      = algebraMap R E ((2 * Ω + 3) * m) * (Φ * v) := by
    rw [mul_assoc, hm, ← mul_assoc]
    simp only [map_mul, map_add, map_ofNat]
  have hs : invariant Ω c₁ c₂ c₃ p₁ p₂ p₃ L₁ L₂ L₃ K * (Φ * v)
      = 2 * pairSum c₁ c₂ c₃ p₁ p₂ p₃ * (Φ * v)
        + algebraMap R E (τ + m * m - (2 * Ω + 3) * m) * (Φ * v) := by
    rw [invariant, sub_mul, add_mul, add_mul, hτ, hKK, hΩK, map_sub, map_add, sub_mul, add_mul,
      add_mul]
    abel
  rw [h0] at hs
  rw [eq_neg_of_add_eq_zero_left hs.symm, ← neg_mul, ← map_neg]
  congr 2
  ring

end

/-- With `D = |N - Z| = 2T`, four times `T(T+1)` is `D² + 2D`: the linear coefficient is twice the
quadratic one. -/
theorem isospin_shape (T D : R) (hD : D = 2 * T) : 4 * (T * (T + 1)) = D ^ 2 + 2 * D := by
  subst hD; ring

end QOU.Nuclear.IsovectorPairing
