/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under CC BY 4.0.

# Strand harmonics on a contact graph

The open Temperley–Lieb chain is the massive Kenyon chain: its one-flip operator has on-site
term `[2]_q` and hopping `-1`, so it is `m² + (path Laplacian)` with the strand mass
`m² = [2]_q - 2 = (q - 1)² / q` (`prop:colour-ladder-massive-kenyon-chain`). Placing the same
operator on a nucleus's contact graph gives the quadratic form

  `E(x) = m² · Σᵢ xᵢ² + Σ_{bonds (a,b)} (x_a - x_b)²`,

whose normal modes are the harmonics of the strand network, with squared frequencies
`m² + μ_k` (`μ_k` the graph Laplacian eigenvalues). This file proves, ring-first:

* `massSq_mul_q` — `q ([2]_q - 2) = (q - 1)²` (with `q q⁻¹ = 1` written as a hypothesis);
* `energy_pos` — the form is positive definite whenever `m² > 0`, on any graph and any number of
  sites, so every harmonic has a positive squared frequency and there is no zero mode.

Pure algebra. The physical size of the frequencies (an energy unit and an inertia) is NOT fixed
here; see `docs/audits/2026-12-29-strand-harmonic-zero-point-energy.md`.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

namespace QOU.Nuclear.StrandHarmonic

open Finset

/-- The strand mass, cleared of `q⁻¹`: `q · ((q + q⁻¹) - 2) = (q - 1)²`. -/
theorem massSq_mul_q {R : Type*} [CommRing R] (q qi : R) (h : q * qi = 1) :
    q * ((q + qi) - 2) = (q - 1) ^ 2 := by
  linear_combination h

/-- The strand-network energy: on-site mass plus one spring per bond. -/
def energy {K : Type*} [CommRing K] {n : ℕ} (bonds : List (Fin n × Fin n)) (m2 : K)
    (x : Fin n → K) : K :=
  m2 * ∑ i, x i ^ 2 + (bonds.map fun e => (x e.1 - x e.2) ^ 2).sum

/-- The bond part of the energy is never negative. -/
theorem bond_sum_nonneg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}
    (bonds : List (Fin n × Fin n)) (x : Fin n → K) :
    0 ≤ (bonds.map fun e => (x e.1 - x e.2) ^ 2).sum := by
  apply List.sum_nonneg
  intro y hy
  obtain ⟨e, -, rfl⟩ := List.mem_map.mp hy
  positivity

/-- Positive mass makes the strand-network form positive definite: every harmonic is massive. -/
theorem energy_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {n : ℕ}
    (bonds : List (Fin n × Fin n)) (m2 : K) (hm : 0 < m2) (x : Fin n → K) (hx : x ≠ 0) :
    0 < energy bonds m2 x := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hx
  have hxi : 0 < x i ^ 2 := by simpa [sq] using mul_self_pos.mpr hi
  have hsum : x i ^ 2 ≤ ∑ j, x j ^ 2 :=
    Finset.single_le_sum (f := fun j => x j ^ 2) (fun j _ => sq_nonneg (x j)) (Finset.mem_univ i)
  have hb := bond_sum_nonneg bonds x
  unfold energy
  have : 0 < m2 * ∑ j, x j ^ 2 := mul_pos hm (lt_of_lt_of_le hxi hsum)
  linarith

end QOU.Nuclear.StrandHarmonic
