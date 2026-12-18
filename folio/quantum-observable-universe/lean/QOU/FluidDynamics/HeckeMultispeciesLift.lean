import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# The multi-species lift of the Hecke stochastic tick (route B* item (iv), bean `qou-ff5v`)

Audit: `docs/audits/2026-11-30-qns-nu-q-b-star-iv-multispecies.md`.
Exact companion: `computations/qns_nu_q_b_star_multispecies_probe.py` (checks V1–V9,
for `m = 2, …, 5` local states). This file proves the `m = 3` case (holes `0`,
species `1 < 2`) of the pure algebra.

Two-site basis `a*3 + b` (left `a`, right `b`): `00, 01, 02, 10, 11, 12, 20, 21, 22`.
Column = from-state. For a pair `{hi, lo}`, `(hi, lo) → (lo, hi)` with probability `1`
and `(lo, hi) → (hi, lo)` with probability `q⁻²` (the stochastic normalisation
`T = σ/q` of the corpus crossing `σ² = (q − q⁻¹)σ + 1`).

* `tick3_quadratic`: `σ = q·T₃` satisfies the corpus quadratic relation.
* `tick3_symmetrised`: `T₃ + P T₃ P = (1 − q⁻²)·1 + (1 + q⁻²)·P`, with `P` the site
  swap. The left–right symmetric part of the Hecke tick is species-blind stirring.
* `tick3_lump1`, `tick3_lump2`: the threshold lumpings `a ↦ [a ≥ 1]` and `a ↦ [a ≥ 2]`
  intertwine `T₃` with the one-species tick `T₂`. Each cumulative class therefore
  evolves exactly as the one-dimensional model, under every clock.
* `euler_jacobian_diag`: the Euler Jacobian of the species currents is diagonalised by
  the cumulative densities `R₁ = ρ₁ + ρ₂`, `R₂ = ρ₂` (uncoupled Burgers equations).

Nothing here selects a value of `ν_q`; no number is fitted.

Base ring (§7c): every statement holds over any commutative ring `K`, with `q⁻¹ = Ring.inverse q`
(`tick3_quadratic` needs `q` a unit). No `ℝ`.
-/

namespace QOU.FluidDynamics.HeckeMultispeciesLift

open Matrix

variable {K : Type*} [CommRing K]

/-- One-species stochastic bond tick (basis `00, 01, 10, 11`). -/
noncomputable def tick2 (q : K) : Matrix (Fin 4) (Fin 4) K :=
  !![1, 0, 0, 0;
     0, 1 - Ring.inverse q ^ 2, 1, 0;
     0, Ring.inverse q ^ 2, 0, 0;
     0, 0, 0, 1]

/-- Two-species (three local states) stochastic bond tick. -/
noncomputable def tick3 (q : K) : Matrix (Fin 9) (Fin 9) K :=
  !![1, 0, 0, 0, 0, 0, 0, 0, 0;
     0, 1 - Ring.inverse q ^ 2, 0, 1, 0, 0, 0, 0, 0;
     0, 0, 1 - Ring.inverse q ^ 2, 0, 0, 0, 1, 0, 0;
     0, Ring.inverse q ^ 2, 0, 0, 0, 0, 0, 0, 0;
     0, 0, 0, 0, 1, 0, 0, 0, 0;
     0, 0, 0, 0, 0, 1 - Ring.inverse q ^ 2, 0, 1, 0;
     0, 0, Ring.inverse q ^ 2, 0, 0, 0, 0, 0, 0;
     0, 0, 0, 0, 0, Ring.inverse q ^ 2, 0, 0, 0;
     0, 0, 0, 0, 0, 0, 0, 0, 1]

/-- The site swap `ab ↦ ba` on three local states. -/
def swap3 : Matrix (Fin 9) (Fin 9) K :=
  !![1, 0, 0, 0, 0, 0, 0, 0, 0;
     0, 0, 0, 1, 0, 0, 0, 0, 0;
     0, 0, 0, 0, 0, 0, 1, 0, 0;
     0, 1, 0, 0, 0, 0, 0, 0, 0;
     0, 0, 0, 0, 1, 0, 0, 0, 0;
     0, 0, 0, 0, 0, 0, 0, 1, 0;
     0, 0, 1, 0, 0, 0, 0, 0, 0;
     0, 0, 0, 0, 0, 1, 0, 0, 0;
     0, 0, 0, 0, 0, 0, 0, 0, 1]

/-- Lumping by `a ↦ [a ≥ 1]` on both sites. -/
def lump1 : Matrix (Fin 4) (Fin 9) K :=
  !![1, 0, 0, 0, 0, 0, 0, 0, 0;
     0, 1, 1, 0, 0, 0, 0, 0, 0;
     0, 0, 0, 1, 0, 0, 1, 0, 0;
     0, 0, 0, 0, 1, 1, 0, 1, 1]

/-- Lumping by `a ↦ [a ≥ 2]` on both sites. -/
def lump2 : Matrix (Fin 4) (Fin 9) K :=
  !![1, 1, 0, 1, 1, 0, 0, 0, 0;
     0, 0, 1, 0, 0, 1, 0, 0, 0;
     0, 0, 0, 0, 0, 0, 1, 1, 0;
     0, 0, 0, 0, 0, 0, 0, 0, 1]

set_option maxHeartbeats 4000000 in
theorem tick3_quadratic {q : K} (hq : IsUnit q) :
    (q • tick3 q) * (q • tick3 q) = (q - Ring.inverse q) • (q • tick3 q) + 1 := by
  have h := Ring.mul_inverse_cancel q hq
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [tick3, Matrix.mul_apply, Fin.sum_univ_succ] <;>
    generalize Ring.inverse q = qi at h ⊢ <;>
    first
      | ring1
      | linear_combination (norm := ring1) h
      | linear_combination (norm := ring1) (q * qi ^ 3 + 1) * h
      | linear_combination (norm := ring1) (-(q * qi)) * h
      | linear_combination (norm := ring1) (-(q * qi ^ 3)) * h
      | linear_combination (norm := ring1) (q * qi + 1) * h

set_option maxHeartbeats 4000000 in
theorem tick3_symmetrised (q : K) :
    tick3 q + swap3 * tick3 q * swap3 = (1 - Ring.inverse q ^ 2) • (1 : Matrix (Fin 9) (Fin 9) K)
      + (1 + Ring.inverse q ^ 2) • swap3 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [tick3, swap3] <;> ring

set_option maxHeartbeats 4000000 in
theorem tick3_lump1 (q : K) : lump1 * tick3 q = tick2 q * lump1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [tick3, tick2, lump1]

set_option maxHeartbeats 4000000 in
theorem tick3_lump2 (q : K) : lump2 * tick3 q = tick2 q * lump2 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [tick3, tick2, lump2]

/-- Euler Jacobian of the species currents `j₁ = c(R₁(1−R₁) − R₂(1−R₂))`,
`j₂ = c R₂(1−R₂)` with `R₁ = ρ₁ + ρ₂`, `R₂ = ρ₂`, in `ρ` coordinates. -/
def eulerJac (c ρ₁ ρ₂ : K) : Matrix (Fin 2) (Fin 2) K :=
  !![c * (1 - 2 * (ρ₁ + ρ₂)), c * (1 - 2 * (ρ₁ + ρ₂)) - c * (1 - 2 * ρ₂);
     0, c * (1 - 2 * ρ₂)]

/-- The change of variables `R = M ρ`. -/
def cumul : Matrix (Fin 2) (Fin 2) K := !![1, 1; 0, 1]

theorem euler_jacobian_diag (c ρ₁ ρ₂ : K) :
    cumul * eulerJac c ρ₁ ρ₂
      = !![c * (1 - 2 * (ρ₁ + ρ₂)), 0; 0, c * (1 - 2 * ρ₂)] * cumul := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [cumul, eulerJac, Matrix.mul_apply, Fin.sum_univ_succ] <;> try ring

end QOU.FluidDynamics.HeckeMultispeciesLift
