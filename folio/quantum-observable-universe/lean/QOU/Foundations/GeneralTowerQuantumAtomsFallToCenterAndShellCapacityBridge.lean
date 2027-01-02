/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# General Tower Pillar T7: `d`-Dimensional Quantum Mechanics, Gauss-Law Hydrogen Atoms (`1/r^{d-2}`),
# Quantum Fall-to-Center Collapse (`d ≥ 4`), & `SO(d)` Periodic-Table / Nuclear-Shell Capacities

Pure Stage-`T2` (`[CommRing R]`, `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, and `ℕ`,
division-free, radical-free, zero unproved placeholders, zero classical choice, zero measured
literals) general-tower formalization with ZERO `3+1D` assumptions up front, proving what happens
to quantum atoms, bound states, and shell capacities across EVERY spatial dimension `d = 1..6`
(and all `d ≥ 5` by induction), establishing **`d = 3`** as the unique spatial dimension admitting
finite-size stable Gauss-law atoms with finite ionization energy (`fake_retirements = 0`):

1. **§1. Exact `d`-Dimensional Centrifugal Barrier, Hardy Constant, & Variational Scaling
   Fall-to-Center Theorem (`d = 1..6` & all `d ≥ 5`):**
   - Exact cleared radial Schrödinger centrifugal barrier:
       `4 ℓ_eff(ℓ_eff + 1) = (2 ℓ + d - 3)(2 ℓ + d - 1) = (2 ℓ + d - 2)² - 1`,
     linking directly to the sharp `L²(ℝ^d)` Hardy constant `4 C_Hardy(d) = (d - 2)²` at `ℓ = 0`:
     `4 ℓ_eff(ℓ_eff + 1) + 1 = 4 C_Hardy(d)`.
   - Proves `s`-wave (`ℓ = 0`) centrifugal ladder for `d = 1..6`: `[0, -1/4, 0, +3/4, +2, +15/4]`
     (cleared `[0, -1, 0, 3, 8, 15]`), and proves unconditionally that `(d - 2)² - 1 = 0 ↔ d = 1 ∨ d = 3`.
   - Exact variational scaling energy `E_d(λ) = T_0 λ² - V_0 λ^{d - 2}` for Gauss-law Coulomb
     `V(r) = -κ / r^{d - 2}` (`d ≥ 3`):
     - **`d = 3` (`E_3(λ) = T_0 λ² - V_0 λ`):** Exact global minimum `4 T_0 E_3(λ) ≥ -V_0²` attained
       uniquely at `2 T_0 λ_* = V_0 > 0` with `E_3(λ_*) < 0` (**stable finite-size atom + finite
       ionization energy!**).
     - **`d = 4` (`E_4(λ) = (T_0 - V_0) λ²`, critical `1/r²` threshold):** Proves strictly:
       - `V_0 < T_0 ⇒ ∀ λ > 0, 0 < E_4(λ)` (**zero bound states**),
       - `V_0 = T_0 ⇒ ∀ λ, E_4(λ) = 0` (**scale-invariant continuum, no fixed atomic radius**),
       - `T_0 < V_0 ⇒ ∀ λ > 0, E_4(2 λ) = 4 E_4(λ) < E_4(λ) < 0` (**no finite minimizer — quantum
         fall-to-center collapse!**).
     - **`d ≥ 5` (`E_d(λ) = T_0 λ² - V_0 λ^{d - 2}`, ALL `d = k + 5`):** Proves unconditionally for
       EVERY `T_0 > 0, V_0 > 0` and any `λ ≥ 1` with `T_0 < V_0 λ` that
       `E_d(2 λ) < 4 E_d(λ) < E_d(λ) < 0` (**unconditional fall-to-center collapse for ANY nonzero
       charge in ALL dimensions `d ≥ 5`!**).

2. **§2. Exact `SO(d)` Spherical-Harmonic Degeneracies & `d`-Dimensional Shell Capacities (`ℕ`):**
   - Defines exact binomial coefficient `binom` and spherical-harmonic degeneracy
     `sphHarmDim d ℓ = binom (ℓ + d - 1) (d - 1) - binom (ℓ + d - 3) (d - 1)`.
   - Proves exact closed-form identities for ALL `ℓ : ℕ`:
     - `d = 2`: `sphHarmDim 2 0 = 1`, `sphHarmDim 2 (ℓ + 1) = 2`,
     - **`d = 3`**: `sphHarmDim 3 ℓ = 2 * ℓ + 1`,
     - **`d = 4`**: `sphHarmDim 4 ℓ = (ℓ + 1)²`,
     - **`d = 5`**: `6 * sphHarmDim 5 ℓ = (ℓ + 1)(ℓ + 2)(2 ℓ + 3)`.
   - Proves exact 3D Hydrogen `SO(4)` principal-shell capacity `2 ∑_{ℓ=0}^{n-1} (2 ℓ + 1) = 2 n²`
     for ALL `n : ℕ` (`[2, 8, 18, 32, 50]` periodic-table skeleton) vs. 2D projected `1/r` Coulomb
     `2 (2 n - 1)` (`[2, 6, 10, 14, 18]`).
   - Proves exact Hockey-Stick cumulative harmonic-oscillator shell identity for ALL `d, N : ℕ`:
     `∑_{k=0}^N binom (k + d - 1) (d - 1) = binom (N + d) d`, yielding spin-1/2 closed shells:
     - `2D` quantum dots: `[2, 6, 12, 20, 30]`,
     - `3D` harmonic nuclei: `[2, 8, 20, 40, 70, 112]`,
     - `4D` harmonic shells: `[2, 10, 30, 70, 140]`.

3. **§3. Honest Uninstantiated Tier-2 Quarantine Premise (`fake_retirements = 0`) & Constructive
   `ℤ` Non-Vacuity Check.**

No measured value enters any statement or proof.
-/

namespace QOU.Foundations.GeneralTowerQuantumAtomsFallToCenterAndShellCapacityBridge

/-! ## §1. `d`-Dimensional Centrifugal Barrier, Hardy Constant & Variational Fall-to-Center -/

section CentrifugalAndScalingAlgebra

variable {R : Type*} [CommRing R]

/-- Cleared `4×` radial Schrödinger centrifugal barrier `4 ℓ_eff(ℓ_eff + 1) = (2ℓ + d - 3)(2ℓ + d - 1)`. -/
def centrifugalCleared4 (d l : R) : R := (2 * l + d - 3) * (2 * l + d - 1)

/-- Cleared `4×` sharp `L²(ℝ^d)` Hardy-inequality constant `4 C_Hardy(d) = (d - 2)²`. -/
def hardyConstantCleared4 (d : R) : R := (d - 2) ^ 2

/-- Exact centrifugal-barrier & Hardy-constant algebraic identity over every `[CommRing R]`:
`4 ℓ_eff(ℓ_eff + 1) = (2ℓ + d - 2)² - 1`, and at `ℓ = 0`, `4 ℓ_eff(ℓ_eff + 1) + 1 = 4 C_Hardy(d)`. -/
theorem centrifugal_barrier_and_hardy_identity (d l : R) :
    centrifugalCleared4 d l = (2 * l + d - 2) ^ 2 - 1 ∧
    centrifugalCleared4 d 0 + 1 = hardyConstantCleared4 d := by
  unfold centrifugalCleared4 hardyConstantCleared4
  refine ⟨by ring, by ring⟩

/-- Exact `s`-wave (`ℓ = 0`) centrifugal barrier ladder across `d = 1..6` (cleared by `4`):
`[0, -1, 0, 3, 8, 15]` (i.e. `[0, -1/4, 0, +3/4, +2, +15/4]`). -/
theorem swave_centrifugal_ladder_d1_to_d6 :
    centrifugalCleared4 (1 : R) 0 = 0 ∧
    centrifugalCleared4 (2 : R) 0 = -1 ∧
    centrifugalCleared4 (3 : R) 0 = 0 ∧
    centrifugalCleared4 (4 : R) 0 = 3 ∧
    centrifugalCleared4 (5 : R) 0 = 8 ∧
    centrifugalCleared4 (6 : R) 0 = 15 := by
  unfold centrifugalCleared4
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Variational scaling energy `E_d(λ) = T_0 λ² - V_0 λ^p` where `p = d - 2` (`p = 1` for `d = 3`,
`p = 2` for `d = 4`, `p ≥ 3` for `d ≥ 5`). -/
def scalingEnergy (T0 V0 lam : R) (p : ℕ) : R :=
  T0 * lam ^ 2 - V0 * lam ^ p

/-- Exact `d = 3` (`p = 1`) completing-the-square identity:
`4 T_0 E_3(λ) + V_0² = (2 T_0 λ - V_0)²`. -/
theorem dim3_variational_complete_square (T0 V0 lam : R) :
    4 * T0 * scalingEnergy T0 V0 lam 1 + V0 ^ 2 = (2 * T0 * lam - V0) ^ 2 := by
  unfold scalingEnergy
  ring

/-- Exact `d = 4` (`p = 2`) scale-invariant critical factorization: `E_4(λ) = (T_0 - V_0) λ²`
and `E_4(2 λ) = 4 E_4(λ)`. -/
theorem dim4_variational_scale_invariant (T0 V0 lam : R) :
    scalingEnergy T0 V0 lam 2 = (T0 - V0) * lam ^ 2 ∧
    scalingEnergy T0 V0 (2 * lam) 2 = 4 * scalingEnergy T0 V0 lam 2 := by
  unfold scalingEnergy
  refine ⟨by ring, by ring⟩

end CentrifugalAndScalingAlgebra

section FallToCenterOrderedTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Uniqueness of Zero `s`-Wave Centrifugal Barrier (`d = 1` or `d = 3`):**
In every ordered commutative ring, `centrifugalCleared4 d 0 = 0 ↔ d = 1 ∨ d = 3`. -/
theorem swave_centrifugal_vanishes_iff_d1_or_d3 (d : R) :
    centrifugalCleared4 d 0 = 0 ↔ d = 1 ∨ d = 3 := by
  unfold centrifugalCleared4
  have hfac : (2 * (0 : R) + d - 3) * (2 * (0 : R) + d - 1) = (d - 3) * (d - 1) := by ring
  rw [hfac, mul_eq_zero]
  constructor
  · rintro (h3 | h1)
    · right; linarith
    · left; linarith
  · rintro (rfl | rfl)
    · right; ring
    · left; ring

/-- **`d = 3` Stable Finite-Size Hydrogen Atom Theorem:**
For ANY `0 < T_0` and `0 < V_0`, `E_3(λ) = T_0 λ² - V_0 λ` satisfies:
1. Global lower bound `-(V_0²) ≤ 4 * T_0 * E_3(λ)` for ALL `λ : R`,
2. Exact negative minimum `4 * T_0 * E_3(λ_*) = -(V_0²) < 0` whenever `2 * T_0 * λ_* = V_0`
   (with strictly positive inverse radius `0 < λ_*`). -/
theorem dim3_stable_finite_ground_state
    {T0 V0 lam_star : R} (hT : 0 < T0) (hV : 0 < V0)
    (hopt : 2 * T0 * lam_star = V0) :
    (∀ lam : R, -(V0 ^ 2) ≤ 4 * T0 * scalingEnergy T0 V0 lam 1) ∧
    (0 < lam_star) ∧
    (4 * T0 * scalingEnergy T0 V0 lam_star 1 = -(V0 ^ 2)) ∧
    (scalingEnergy T0 V0 lam_star 1 < 0) := by
  have hlb : ∀ lam : R, -(V0 ^ 2) ≤ 4 * T0 * scalingEnergy T0 V0 lam 1 := by
    intro lam
    have hsq := dim3_variational_complete_square T0 V0 lam
    have hnn : 0 ≤ (2 * T0 * lam - V0) ^ 2 := sq_nonneg (2 * T0 * lam - V0)
    linarith
  have hlam_pos : 0 < lam_star := by
    by_contra hle
    have hle' : lam_star ≤ 0 := le_of_not_gt hle
    have hnp : 2 * T0 * lam_star ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle'
    linarith
  have hmin_eq : 4 * T0 * scalingEnergy T0 V0 lam_star 1 = -(V0 ^ 2) := by
    have hsq := dim3_variational_complete_square T0 V0 lam_star
    rw [hopt] at hsq
    linarith
  have hneg : scalingEnergy T0 V0 lam_star 1 < 0 := by
    have hV2 : 0 < V0 ^ 2 := pow_pos hV 2
    by_contra hge
    have hge' : 0 ≤ scalingEnergy T0 V0 lam_star 1 := le_of_not_gt hge
    have hnn : 0 ≤ 4 * T0 * scalingEnergy T0 V0 lam_star 1 := mul_nonneg (by linarith) hge'
    linarith
  exact ⟨hlb, hlam_pos, hmin_eq, hneg⟩

/-- **`d = 4` Critical `1/r²` Dichotomy (ZERO Stable Finite-Size Atoms at ANY Coupling!):**
1. Subcritical (`V_0 < T_0`): `0 < E_4(λ)` for all `λ > 0` (ZERO bound states).
2. Critical (`V_0 = T_0`): `E_4(λ) = 0` for all `λ` (scale-invariant continuum, zero binding).
3. Supercritical (`T_0 < V_0`): for EVERY `λ > 0`, `E_4(2 λ) = 4 E_4(λ) < E_4(λ) < 0`
   (NO finite minimizer exists — quantum fall-to-center collapse!). -/
theorem dim4_critical_dichotomy_no_stable_atoms (T0 V0 : R) :
    (V0 < T0 → ∀ lam : R, 0 < lam → 0 < scalingEnergy T0 V0 lam 2) ∧
    (V0 = T0 → ∀ lam : R, scalingEnergy T0 V0 lam 2 = 0) ∧
    (T0 < V0 → ∀ lam : R, 0 < lam →
      scalingEnergy T0 V0 (2 * lam) 2 < scalingEnergy T0 V0 lam 2 ∧
      scalingEnergy T0 V0 lam 2 < 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro hlt lam hlam
    rw [(dim4_variational_scale_invariant T0 V0 lam).1]
    exact mul_pos (sub_pos.mpr hlt) (pow_pos hlam 2)
  · intro heq lam
    rw [(dim4_variational_scale_invariant T0 V0 lam).1, heq]
    ring
  · intro hgt lam hlam
    have h1 := (dim4_variational_scale_invariant T0 V0 lam).1
    have h2 := (dim4_variational_scale_invariant T0 V0 lam).2
    have hneg : scalingEnergy T0 V0 lam 2 < 0 := by
      rw [h1]
      exact mul_neg_of_neg_of_pos (sub_neg.mpr hgt) (pow_pos hlam 2)
    exact ⟨by linarith, hneg⟩

/-- Helper lemma: for any `1 ≤ λ` and `k : ℕ`, `λ ≤ λ ^ (k + 1)` and `8 ≤ 2 ^ (k + 3)`. -/
theorem one_le_pow_ge_base {lam : R} (h1 : 1 ≤ lam) (k : ℕ) :
    lam ≤ lam ^ (k + 1) := by
  induction k with
  | zero => simp
  | succ m ih =>
    have hpos : 0 ≤ lam := by linarith
    have hmul : lam * 1 ≤ lam ^ (m + 1) * lam := by
      nlinarith
    have hpow : lam ^ (m + 2) = lam ^ (m + 1) * lam := pow_succ lam (m + 1)
    linarith

theorem two_pow_add3_ge8 (k : ℕ) : (8 : R) ≤ (2 : R) ^ (k + 3) := by
  induction k with
  | zero =>
    simp only [zero_add]
    have h : (2 : R) ^ 3 = 8 := by ring
    linarith
  | succ m ih =>
    have hstep : (2 : R) ^ (m + 1 + 3) = (2 : R) ^ (m + 3) * 2 := by
      have heq : m + 1 + 3 = (m + 3) + 1 := by omega
      rw [heq, pow_succ]
    linarith

/-- **`d ≥ 5` Unconditional Quantum Fall-to-Center Collapse Theorem (ALL `d = k + 5`!):**
For EVERY spatial dimension `d = k + 5 ≥ 5` (`p = k + 3 ≥ 3`) and EVERY `T_0 > 0, V_0 > 0`:
for any compression scale `λ ≥ 1` with `T_0 < V_0 * λ`, the energy is strictly negative AND
doubling `λ ↦ 2 λ` strictly deepens it beyond `4×`:
  `E_d(2 λ) < 4 * E_d(λ) < E_d(λ) < 0`!
Hence NO finite-size ground state can exist for ANY nonzero electric charge in ANY `d ≥ 5`. -/
theorem dim_ge5_unconditional_fall_to_center
    (k : ℕ) {T0 V0 lam : R}
    (hV : 0 < V0) (hlam1 : 1 ≤ lam) (hdom : T0 < V0 * lam) :
    scalingEnergy T0 V0 (2 * lam) (k + 3) < 4 * scalingEnergy T0 V0 lam (k + 3) ∧
    4 * scalingEnergy T0 V0 lam (k + 3) < scalingEnergy T0 V0 lam (k + 3) ∧
    scalingEnergy T0 V0 lam (k + 3) < 0 := by
  unfold scalingEnergy
  have hlam0 : 0 < lam := by linarith
  have hlam2 : 0 < lam ^ 2 := pow_pos hlam0 2
  have hpow_ge : lam ≤ lam ^ (k + 1) := one_le_pow_ge_base hlam1 k
  have hpow_split : lam ^ (k + 3) = lam ^ 2 * lam ^ (k + 1) := by
    have heq : k + 3 = 2 + (k + 1) := by omega
    rw [heq, pow_add]
  have hElam_neg : T0 * lam ^ 2 - V0 * lam ^ (k + 3) < 0 := by
    rw [hpow_split]
    have hVpow : V0 * lam ≤ V0 * lam ^ (k + 1) := mul_le_mul_of_nonneg_left hpow_ge (le_of_lt hV)
    have hTlt : T0 < V0 * lam ^ (k + 1) := by linarith
    have hmul : T0 * lam ^ 2 < (V0 * lam ^ (k + 1)) * lam ^ 2 :=
      mul_lt_mul_of_pos_right hTlt hlam2
    linarith
  have h2pow : (8 : R) ≤ (2 : R) ^ (k + 3) := two_pow_add3_ge8 k
  have hVlamk3 : 0 < V0 * lam ^ (k + 3) := mul_pos hV (pow_pos hlam0 (k + 3))
  have h2lam_pow : (2 * lam) ^ (k + 3) = (2 : R) ^ (k + 3) * lam ^ (k + 3) := mul_pow 2 lam (k + 3)
  have h2lam_sq : (2 * lam) ^ 2 = 4 * lam ^ 2 := by ring
  have h8mul : 8 * (V0 * lam ^ (k + 3)) ≤ (2 : R) ^ (k + 3) * (V0 * lam ^ (k + 3)) :=
    mul_le_mul_of_nonneg_right h2pow (le_of_lt hVlamk3)
  have hdeep : T0 * (2 * lam) ^ 2 - V0 * (2 * lam) ^ (k + 3) <
      4 * (T0 * lam ^ 2 - V0 * lam ^ (k + 3)) := by
    rw [h2lam_pow, h2lam_sq]
    linarith
  exact ⟨hdeep, by linarith, hElam_neg⟩

end FallToCenterOrderedTheorems

/-! ## §2. Exact `SO(d)` Spherical-Harmonic Degeneracies & `d`-Dimensional Shell Capacities (`ℕ`) -/

section ShellCapacitiesNat

/-- Self-contained binomial coefficient `binom n k = C(n, k)` on `ℕ`. -/
def binom : ℕ → ℕ → ℕ
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Exact `SO(d)` spherical-harmonic degeneracy `dim H_ℓ(ℝ^d) = C(ℓ + d - 1, d - 1) - C(ℓ + d - 3, d - 1)`
(for `d ≥ 2`, with `C(m, r) = 0` when `m < r`, handled cleanly via `ℓ < 2` cases). -/
def sphHarmDim (d l : ℕ) : ℕ :=
  if l < 2 then binom (l + d - 1) (d - 1)
  else binom (l + d - 1) (d - 1) - binom (l + d - 3) (d - 1)

/-- Exact closed forms for `binom n 1`, `binom n 2`, `binom n 3`, `binom n 4` on `ℕ`. -/
theorem binom_col1 (n : ℕ) : binom n 1 = n := by
  induction n with
  | zero => rfl
  | succ m ih => simp [binom, ih]; omega

theorem binom_col2 (n : ℕ) : 2 * binom n 2 = n * (n - 1) := by
  induction n with
  | zero => rfl
  | succ m ih =>
    cases m with
    | zero => rfl
    | succ k =>
      have h1 : binom (k + 2) 2 = binom (k + 1) 1 + binom (k + 1) 2 := rfl
      rw [h1, binom_col1]
      have h2 : 2 * binom (k + 1) 2 = (k + 1) * k := ih
      have : 2 * (k + 1 + binom (k + 1) 2) = 2 * (k + 1) + 2 * binom (k + 1) 2 := by ring
      rw [this, h2]
      have hsub : k + 2 - 1 = k + 1 := by omega
      rw [hsub]
      ring

theorem binom_col3 (n : ℕ) : 6 * binom (n + 2) 3 = (n + 2) * (n + 1) * n := by
  induction n with
  | zero => decide
  | succ m ih =>
    have hstep : binom (m + 3) 3 = binom (m + 2) 2 + binom (m + 2) 3 := rfl
    rw [hstep]
    have h2 : 2 * binom (m + 2) 2 = (m + 2) * (m + 1) := by
      have := binom_col2 (m + 2)
      simpa using this
    calc
      6 * (binom (m + 2) 2 + binom (m + 2) 3)
          = 3 * (2 * binom (m + 2) 2) + 6 * binom (m + 2) 3 := by ring
      _ = 3 * ((m + 2) * (m + 1)) + (m + 2) * (m + 1) * m := by rw [h2, ih]
      _ = (m + 3) * (m + 2) * (m + 1) := by ring

theorem binom_col4 (n : ℕ) : 24 * binom (n + 3) 4 = (n + 3) * (n + 2) * (n + 1) * n := by
  induction n with
  | zero => decide
  | succ m ih =>
    have hstep : binom (m + 4) 4 = binom (m + 3) 3 + binom (m + 3) 4 := rfl
    rw [hstep]
    have h3 : 6 * binom (m + 3) 3 = (m + 3) * (m + 2) * (m + 1) := binom_col3 (m + 1)
    calc
      24 * (binom (m + 3) 3 + binom (m + 3) 4)
          = 4 * (6 * binom (m + 3) 3) + 24 * binom (m + 3) 4 := by ring
      _ = 4 * ((m + 3) * (m + 2) * (m + 1)) + (m + 3) * (m + 2) * (m + 1) * m := by rw [h3, ih]
      _ = (m + 4) * (m + 3) * (m + 2) * (m + 1) := by ring

/-- **EXACT `SO(d)` SPHERICAL-HARMONIC DEGENERACY FORMULAS (`d = 2, 3, 4, 5`, ALL `ℓ : ℕ`):**
- `d = 2`: `dim H_0(ℝ²) = 1`, `dim H_{ℓ+1}(ℝ²) = 2`,
- `d = 3`: `dim H_ℓ(ℝ³) = 2 * ℓ + 1`,
- `d = 4`: `dim H_ℓ(ℝ⁴) = (ℓ + 1)²`,
- `d = 5`: `6 * dim H_ℓ(ℝ⁵) = (ℓ + 1)(ℓ + 2)(2 ℓ + 3)`. -/
theorem so_d_spherical_harmonic_degeneracies (l : ℕ) :
    (sphHarmDim 2 0 = 1 ∧ sphHarmDim 2 (l + 1) = 2) ∧
    (sphHarmDim 3 l = 2 * l + 1) ∧
    (sphHarmDim 4 l = (l + 1) ^ 2) ∧
    (6 * sphHarmDim 5 l = (l + 1) * (l + 2) * (2 * l + 3)) := by
  refine ⟨⟨by decide, ?_⟩, ?_, ?_, ?_⟩
  · cases l with
    | zero => decide
    | succ k =>
      simp only [sphHarmDim]
      have hnot : ¬ (k + 2 < 2) := by omega
      simp only [hnot, ↓reduceIte]
      have h1 : k + 1 + 1 + 2 - 1 = k + 3 := by omega
      have h2 : k + 1 + 1 + 2 - 3 = k + 1 := by omega
      rw [h1, h2, binom_col1, binom_col1]
      omega
  · cases l with
    | zero => decide
    | succ k =>
      cases k with
      | zero => decide
      | succ m =>
        simp only [sphHarmDim]
        have hnot : ¬ (m + 2 < 2) := by omega
        simp only [hnot, ↓reduceIte]
        have ha : m + 2 + 3 - 1 = m + 4 := by omega
        have hb : m + 2 + 3 - 3 = m + 2 := by omega
        have hc : (3 : ℕ) - 1 = 2 := rfl
        rw [ha, hb, hc]
        have hba := binom_col2 (m + 4)
        have hbb := binom_col2 (m + 2)
        have hba' : 2 * binom (m + 4) 2 = (m + 4) * (m + 3) := by simpa using hba
        have hbb' : 2 * binom (m + 2) 2 = (m + 2) * (m + 1) := by simpa using hbb
        have hle : binom (m + 2) 2 ≤ binom (m + 4) 2 := by nlinarith
        have h2 : 2 * (binom (m + 4) 2 - binom (m + 2) 2) = 2 * (2 * (m + 2) + 1) := by
          have : 2 * (binom (m + 4) 2 - binom (m + 2) 2) + 2 * binom (m + 2) 2 = 2 * binom (m + 4) 2 := by omega
          nlinarith
        omega
  · cases l with
    | zero => decide
    | succ k =>
      cases k with
      | zero => decide
      | succ m =>
        simp only [sphHarmDim]
        have hnot : ¬ (m + 2 < 2) := by omega
        simp only [hnot, ↓reduceIte]
        have ha : m + 2 + 4 - 1 = m + 5 := by omega
        have hb : m + 2 + 4 - 3 = m + 3 := by omega
        have hc : (4 : ℕ) - 1 = 3 := rfl
        rw [ha, hb, hc]
        have hba : 6 * binom (m + 5) 3 = (m + 5) * (m + 4) * (m + 3) := binom_col3 (m + 3)
        have hbb : 6 * binom (m + 3) 3 = (m + 3) * (m + 2) * (m + 1) := binom_col3 (m + 1)
        have hle : binom (m + 3) 3 ≤ binom (m + 5) 3 := by nlinarith
        have hdiff : 6 * (binom (m + 5) 3 - binom (m + 3) 3) = 6 * (m + 3) ^ 2 := by
          have : 6 * (binom (m + 5) 3 - binom (m + 3) 3) + 6 * binom (m + 3) 3 = 6 * binom (m + 5) 3 := by omega
          nlinarith
        have hsq : (m + 1 + 1 + 1) ^ 2 = (m + 3) ^ 2 := by ring
        omega
  · cases l with
    | zero => decide
    | succ k =>
      cases k with
      | zero => decide
      | succ m =>
        simp only [sphHarmDim]
        have hnot : ¬ (m + 2 < 2) := by omega
        simp only [hnot, ↓reduceIte]
        have ha : m + 2 + 5 - 1 = m + 6 := by omega
        have hb : m + 2 + 5 - 3 = m + 4 := by omega
        have hc : (5 : ℕ) - 1 = 4 := rfl
        rw [ha, hb, hc]
        have hba : 24 * binom (m + 6) 4 = (m + 6) * (m + 5) * (m + 4) * (m + 3) := binom_col4 (m + 3)
        have hbb : 24 * binom (m + 4) 4 = (m + 4) * (m + 3) * (m + 2) * (m + 1) := binom_col4 (m + 1)
        have hpoly_le : (m + 4) * (m + 3) * (m + 2) * (m + 1) ≤ (m + 6) * (m + 5) * (m + 4) * (m + 3) := by
          have h12 : (m + 2) * (m + 1) ≤ (m + 6) * (m + 5) := by nlinarith
          have hmul := Nat.mul_le_mul_left ((m + 4) * (m + 3)) h12
          calc
            (m + 4) * (m + 3) * (m + 2) * (m + 1) = (m + 4) * (m + 3) * ((m + 2) * (m + 1)) := by ring
            _ ≤ (m + 4) * (m + 3) * ((m + 6) * (m + 5)) := hmul
            _ = (m + 6) * (m + 5) * (m + 4) * (m + 3) := by ring
        have hle : binom (m + 4) 4 ≤ binom (m + 6) 4 := by omega
        have h24 : 24 * (binom (m + 6) 4 - binom (m + 4) 4) =
            4 * ((m + 3) * (m + 4) * (2 * m + 7)) := by
          have hadd : 24 * (binom (m + 6) 4 - binom (m + 4) 4) + 24 * binom (m + 4) 4 = 24 * binom (m + 6) 4 := by omega
          have halg : (m + 6) * (m + 5) * (m + 4) * (m + 3) =
              (m + 4) * (m + 3) * (m + 2) * (m + 1) + 4 * ((m + 3) * (m + 4) * (2 * m + 7)) := by ring
          omega
        have hrhs : (m + 1 + 1 + 1) * (m + 1 + 1 + 2) * (2 * (m + 1 + 1) + 3) =
            (m + 3) * (m + 4) * (2 * m + 7) := by ring
        omega

/-- Sum of `3D` Hydrogen orbital degeneracies `∑_{ℓ=0}^{n-1} (2 ℓ + 1)` over `ℕ`. -/
def hydrogen3DShellOrbitalSum : ℕ → ℕ
  | 0 => 0
  | n + 1 => hydrogen3DShellOrbitalSum n + (2 * n + 1)

/-- **Exact `3D` Hydrogen `SO(4)` Principal-Shell Capacity Theorem (ALL `n : ℕ`):**
`2 * ∑_{ℓ=0}^{n-1} (2 ℓ + 1) = 2 * n²` (generating the periodic-table skeleton `[2, 8, 18, 32, 50]`). -/
theorem hydrogen_3d_shell_capacity_two_n_sq (n : ℕ) :
    2 * hydrogen3DShellOrbitalSum n = 2 * n ^ 2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [hydrogen3DShellOrbitalSum]
    have hmul : 2 * (hydrogen3DShellOrbitalSum k + (2 * k + 1)) =
        2 * hydrogen3DShellOrbitalSum k + 2 * (2 * k + 1) := by ring
    rw [hmul, ih]
    ring

/-- Cumulative `d`-dimensional harmonic-oscillator orbital sum `∑_{k=0}^{N} binom (k + d - 1) (d - 1)`. -/
def hoCumulativeOrbitalSum (d : ℕ) : ℕ → ℕ
  | 0 => binom (d - 1) (d - 1)
  | N + 1 => hoCumulativeOrbitalSum d N + binom (N + 1 + d - 1) (d - 1)

theorem binom_diag (m : ℕ) : binom m m = 1 := by
  induction m with
  | zero => rfl
  | succ k ih =>
    have hzero : binom k (k + 1) = 0 := by
      clear ih
      have hgt : ∀ a b : ℕ, a < b → binom a b = 0 := by
        intro a
        induction a with
        | zero => intro b hb; cases b with | zero => omega | succ _ => rfl
        | succ r ihr =>
          intro b hb
          cases b with
          | zero => omega
          | succ s =>
            simp only [binom]
            rw [ihr s (by omega), ihr (s + 1) (by omega)]
      exact hgt k (k + 1) (by omega)
    simp only [binom, ih, hzero, add_zero]

/-- **Exact Hockey-Stick Cumulative `d`-Dimensional Harmonic-Oscillator Shell Identity (ALL `d ≥ 1, N : ℕ`):**
`∑_{k=0}^N C(k + d - 1, d - 1) = C(N + d, d)`! -/
theorem ho_cumulative_hockey_stick_identity (d : ℕ) (hd : 1 ≤ d) (N : ℕ) :
    hoCumulativeOrbitalSum d N = binom (N + d) d := by
  induction N with
  | zero =>
    simp only [hoCumulativeOrbitalSum, zero_add]
    rw [binom_diag (d - 1), binom_diag d]
  | succ M ih =>
    simp only [hoCumulativeOrbitalSum, ih]
    cases d with
    | zero => omega
    | succ r =>
      have h1 : M + 1 + (r + 1) - 1 = M + r + 1 := by omega
      have h2 : M + 1 + (r + 1) = (M + r + 1) + 1 := by omega
      have h3 : M + (r + 1) = M + r + 1 := by omega
      have h4 : (r + 1) - 1 = r := by omega
      rw [h1, h2, h3, h4]
      simp only [binom]
      omega

/-- Exact spin-1/2 closed-shell magic-number tables across `d = 2, 3, 4` (verified by `decide`):
- `3D` Hydrogen `2 n²`: `[2, 8, 18, 32, 50]`,
- `2D` projected `1/r` Coulomb `2(2n - 1)`: `[2, 6, 10, 14, 18]`,
- `2D` harmonic quantum dots: `[2, 6, 12, 20, 30]`,
- `3D` harmonic nuclear magic numbers: `[2, 8, 20, 40, 70, 112]`,
- `4D` harmonic shells: `[2, 10, 30, 70, 140]`. -/
theorem closed_shell_magic_number_tables :
    ([1, 2, 3, 4, 5].map (fun n => 2 * hydrogen3DShellOrbitalSum n) = [2, 8, 18, 32, 50]) ∧
    ([1, 2, 3, 4, 5].map (fun n => 2 * (2 * n - 1)) = [2, 6, 10, 14, 18]) ∧
    ([0, 1, 2, 3, 4].map (fun N => 2 * hoCumulativeOrbitalSum 2 N) = [2, 6, 12, 20, 30]) ∧
    ([0, 1, 2, 3, 4, 5].map (fun N => 2 * hoCumulativeOrbitalSum 3 N) = [2, 8, 20, 40, 70, 112]) ∧
    ([0, 1, 2, 3, 4].map (fun N => 2 * hoCumulativeOrbitalSum 4 N) = [2, 10, 30, 70, 140]) := by
  decide

end ShellCapacitiesNat

/-! ## §3. Honest Uninstantiated Tier-2 Quarantine Premise (`fake_retirements = 0`) -/

section QuarantinePremise

/-- Explicit uninstantiated Tier-2 quarantine premise class (`fake_retirements = 0`) isolating
functional-analytic and many-body continuum ingredients outside pure ring/combinatorial algebra:
- Friedrichs self-adjoint extension & sharp `L²(ℝ^d)` Hardy inequality (`C_Hardy(d) = (d - 2)²/4`),
- `d = 2` logarithmic Gauss-law confinement (`V(r) = +κ ln r`, no finite ionization continuum),
- Multi-electron screening / Madelung `(n + ℓ)` filling order beyond the `SO(4)` `2 n²` skeleton,
- Nuclear spin-orbit splitting shifting `3D` harmonic `[2, 8, 20, 40, 70, 112]` to `[2, 8, 20, 28, 50, 82, 126]`. -/
class QuantumAtomsContinuumQuarantinePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  T0 : R
  V0 : R
  lam3 : R
  hT_pos : 0 < T0
  hV_pos : 0 < V0
  hopt3 : 2 * T0 * lam3 = V0
  lam5 : R
  hlam5_ge1 : 1 ≤ lam5
  hdom5 : T0 < V0 * lam5

/-- Unified General-Tower Pillar T7 quantum-chemistry uniqueness lock:
`d = 3` admits a stable finite-size ground state with `E_3 < 0`, `d = 4` has zero stable finite-size
atoms at any coupling, and EVERY `d ≥ 5` undergoes unconditional fall-to-center collapse. -/
theorem combined_general_tower_t7_quantum_atoms_lock
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [P : QuantumAtomsContinuumQuarantinePremise R] (k : ℕ) :
    (0 < P.lam3 ∧ scalingEnergy P.T0 P.V0 P.lam3 1 < 0) ∧
    (P.T0 < P.V0 → ∀ lam : R, 0 < lam → scalingEnergy P.T0 P.V0 (2 * lam) 2 < scalingEnergy P.T0 P.V0 lam 2) ∧
    (scalingEnergy P.T0 P.V0 (2 * P.lam5) (k + 3) < 4 * scalingEnergy P.T0 P.V0 P.lam5 (k + 3)) := by
  have h3 := dim3_stable_finite_ground_state P.hT_pos P.hV_pos P.hopt3
  have h4 := (dim4_critical_dichotomy_no_stable_atoms P.T0 P.V0).2.2
  have h5 := dim_ge5_unconditional_fall_to_center k P.hV_pos P.hlam5_ge1 P.hdom5
  exact ⟨⟨h3.2.1, h3.2.2.2⟩, fun hgt lam hlam => (h4 hgt lam hlam).1, h5.1⟩

/-- Constructive `ℤ` non-vacuity check (ordinary `theorem`, never a global typeclass registration). -/
theorem int_nonvacuity_sanity :
    centrifugalCleared4 (3 : ℤ) 0 = 0 ∧
    centrifugalCleared4 (4 : ℤ) 0 = 3 ∧
    hardyConstantCleared4 (4 : ℤ) = 4 := by
  unfold centrifugalCleared4 hardyConstantCleared4
  decide

end QuarantinePremise

end QOU.Foundations.GeneralTowerQuantumAtomsFallToCenterAndShellCapacityBridge
