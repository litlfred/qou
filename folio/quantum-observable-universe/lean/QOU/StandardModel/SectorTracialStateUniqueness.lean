import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Basis

/-!
# The per-state normalisation of a sector mass is forced: uniqueness of the tracial state

Named choice N33 (the β-decay functional is the per-state sector mass of `udd` minus that of
`uud`, each normalised by its own number of states), milestone `qou-nt00`.
Audit: `docs/audits/2026-12-07-n-table-colour-flavour.md`.

`def:sector-labelled-mass` defines the per-state sector mass
`m̂_s(β) = F · Tr_s(K^{⊗3} β) / dim W_s` (owner ruling 2026-12-05: "a particle's mass is an
expectation in its own states"). On a sector `K^{⊗3}` is a scalar `k_s`, so
`m̂_s(β) = F · τ_s(k_s β)` with `τ_s = Tr_s / dim W_s`.

This file proves, over any commutative ring `R` and any finite index type `n`:

* `eq_smul_trace`: a linear functional `τ` on `Matrix n n R` that is tracial
  (`τ (A B) = τ (B A)`) is `c · trace` with `c = τ (E_{ii})` for any `i`;
* `tracial_state_eq`: if moreover `τ 1 = 1` and `card n` is a unit of `R` (a field-only step, kept
  as a named hypothesis), then `τ = (card n)⁻¹ · trace`;
* `perState_difference`: hence for two sectors of the same size `d` (`d` a unit), the difference of
  the tracial states evaluated on the pivotally weighted words is
  `d⁻¹ (k_n tr β_n - k_p tr β_p)`: the N33 functional with `d = 3`.

So once "the mass of a particle whose states are a sector is a tracial state of that sector"
is granted, the per-state normalisation `1 / dim W_s` is not a further choice. What remains of N33
is that principle (a state, normalised at the identity), the pivotal weight inside the trace (the
convention-D weight of the mass), and the sign (2026-12-05 label ruling).
No numerical value of `q` enters. Ref: the uniqueness of the trace on a full matrix algebra
(e.g. Lam, *A First Course in Noncommutative Rings*, or any text on central simple algebras).
-/

set_option autoImplicit false

namespace QOU.StandardModel.SectorTracialStateUniqueness

open Matrix

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]

/-- Tracial linear functionals take the same value on every diagonal unit `E_{ii}`. -/
theorem diag_const (τ : Matrix n n R →ₗ[R] R) (hτ : ∀ A B, τ (A * B) = τ (B * A)) (i j : n) :
    τ (single i i 1) = τ (single j j 1) := by
  have h1 : single i j (1 : R) * single j i 1 = single i i 1 := by
    rw [single_mul_single_same, mul_one]
  have h2 : single j i (1 : R) * single i j 1 = single j j 1 := by
    rw [single_mul_single_same, mul_one]
  rw [← h1, hτ, h2]

/-- Tracial linear functionals vanish on off-diagonal units. -/
theorem offdiag_zero (τ : Matrix n n R →ₗ[R] R) (hτ : ∀ A B, τ (A * B) = τ (B * A)) (i j : n)
    (hij : i ≠ j) : τ (single i j 1) = 0 := by
  have h1 : single i j (1 : R) * single j j 1 = single i j 1 := by
    rw [single_mul_single_same, mul_one]
  have h2 : single j j (1 : R) * single i j 1 = 0 := by
    exact single_mul_single_of_ne (1 : R) j j i (Ne.symm hij) 1
  rw [← h1, hτ, h2, map_zero]

/-- **A tracial functional is a multiple of the trace.** -/
theorem eq_smul_trace (τ : Matrix n n R →ₗ[R] R) (hτ : ∀ A B, τ (A * B) = τ (B * A)) (i₀ : n)
    (A : Matrix n n R) : τ A = τ (single i₀ i₀ 1) * trace A := by
  conv_lhs => rw [matrix_eq_sum_single A]
  rw [map_sum]
  simp_rw [map_sum]
  have hterm : ∀ i j : n, τ (single i j (A i j)) =
      if i = j then A i i * τ (single i₀ i₀ 1) else 0 := by
    intro i j
    have : single i j (A i j) = A i j • single i j (1 : R) := by
      rw [smul_single, smul_eq_mul, mul_one]
    rw [this, map_smul, smul_eq_mul]
    split_ifs with h
    · subst h; rw [diag_const τ hτ i i₀]
    · rw [offdiag_zero τ hτ i j h, mul_zero]
  simp_rw [hterm]
  simp [Finset.sum_ite_eq, trace, Finset.sum_mul, mul_comm]

/-- **Uniqueness of the tracial state.** If `τ 1 = 1` and `card n` is a unit, then
`τ = (card n)⁻¹ · trace`. -/
theorem tracial_state_eq (τ : Matrix n n R →ₗ[R] R) (hτ : ∀ A B, τ (A * B) = τ (B * A))
    (h1 : τ 1 = 1) (u : Rˣ) (hu : (u : R) = (Fintype.card n : R)) [Nonempty n]
    (A : Matrix n n R) : τ A = ((u⁻¹ : Rˣ) : R) * trace A := by
  obtain ⟨i₀⟩ := (inferInstance : Nonempty n)
  have hc := eq_smul_trace τ hτ i₀ (1 : Matrix n n R)
  rw [h1, trace_one, ← hu] at hc
  have hcu : τ (single i₀ i₀ 1) = ((u⁻¹ : Rˣ) : R) := by
    calc τ (single i₀ i₀ 1) = τ (single i₀ i₀ 1) * ((u : R) * ((u⁻¹ : Rˣ) : R)) := by
          rw [Units.mul_inv, mul_one]
      _ = (τ (single i₀ i₀ 1) * (u : R)) * ((u⁻¹ : Rˣ) : R) := by ring
      _ = ((u⁻¹ : Rˣ) : R) := by rw [← hc, one_mul]
  rw [eq_smul_trace τ hτ i₀ A, hcu]

/-- **The N33 functional.** For two sectors of the same size `card n` (a unit `u`), with tracial
states `τn`, `τp` and pivotal scalars `kn`, `kp`, the difference of per-state masses is
`u⁻¹ (kn tr βn - kp tr βp)`. At `card n = 3` this is the register's `([2]³/3)` times the share
difference. -/
theorem perState_difference [Nonempty n] (τn τp : Matrix n n R →ₗ[R] R)
    (hn : ∀ A B, τn (A * B) = τn (B * A)) (hp : ∀ A B, τp (A * B) = τp (B * A))
    (hn1 : τn 1 = 1) (hp1 : τp 1 = 1) (u : Rˣ) (hu : (u : R) = (Fintype.card n : R))
    (F kn kp : R) (βn βp : Matrix n n R) :
    F * τn (kn • βn) - F * τp (kp • βp) =
      F * ((u⁻¹ : Rˣ) : R) * (kn * trace βn - kp * trace βp) := by
  rw [tracial_state_eq τn hn hn1 u hu, tracial_state_eq τp hp hp1 u hu, trace_smul, trace_smul]
  simp only [smul_eq_mul]; ring

end QOU.StandardModel.SectorTracialStateUniqueness
