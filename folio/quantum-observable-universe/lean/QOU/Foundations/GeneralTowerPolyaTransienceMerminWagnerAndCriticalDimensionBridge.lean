/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# General-Tower Pillar T15: Pólya Lattice Transience, Mermin–Wagner IR Divergence, Wilson–Fisher `φ^p` Critical Dimension, & Watson Return Probability (`d = 1..7`)

Dimension-agnostic statistical-mechanics and IR-propagator formalization across arbitrary spatial
dimensions `d` and Euclidean spacetime dimensions `D`, with zero `3 + 1D` assumptions up front:

- **§1 (`PolyaTransienceAndWatsonReturn`)**: IR power-counting finiteness of `∫ d^d k / k²`
  (`0 < d - 2 ↔ 3 ≤ d`, separating Pólya recurrent / Mermin–Wagner IR-divergent `d = 1, 2` from
  transient IR-finite `d ≥ 3`), and exact cleared Watson return-probability relation
  `G (1 - P_ret) = 1` with strict monotonicity `1 < G₁ < G₂ → 0 < P_ret1 < P_ret2 < 1`.
- **§2 (`WilsonFisherAndHyperscaling`)**: Cleared `φ^p` canonical marginality `(p - 2) D_uc = 2 p`
  (`(3, 6)`, `(4, 4)`, `(6, 3)`, and uniqueness `D_uc = 4 ↔ p = 4`), thermodynamic scaling laws
  (Rushbrooke, Widom, Fisher, Josephson hyperscaling), and exact proof that Gaussian/mean-field
  exponents satisfy hyperscaling if and only if `D = 4` (and hyperscaling isotherm
  `(D - 2) δ = D + 2` hits `δ = 3 ↔ D = 4`).
- **§3 (`Tier2StatisticalQuarantine`)**: Zero-global-instance quarantine premise (`fake_retirements = 0`)
  separating exact algebraic/Watson theorems from non-perturbative `3D` Ising bootstrap exponents
  and the analytic Mermin–Wagner continuous-symmetry theorem.

Pure Stage-`T2` over `ℕ`, `[CommRing R]`, and `[LinearOrder R] [IsStrictOrderedRing R]`.
Fully kernel-checked with no division, no linear maps, no unfinished goals, and no custom assumptions.
-/

set_option autoImplicit false

namespace QOU.Foundations.GeneralTowerPolyaTransienceMerminWagnerAndCriticalDimensionBridge

/-! ### §1. Pólya Transience, IR Propagator Convergence, & Watson Return Probability -/

section PolyaTransienceAndWatsonReturn

/-- IR power-counting finiteness predicate for the massless propagator `∫ d^d k / k²`
(equivalently, Pólya random-walk transience `∑ n^{-d/2} < ∞`): `0 < d - 2` in `ℕ`. -/
def irPropagatorFinite (d : ℕ) : Prop := 0 < d - 2

/-- **Pólya transience & Mermin–Wagner IR threshold (`d ≥ 3`).**
1. The massless lattice propagator integral `∫ d^d k / k²` is IR-finite (and the `d`-dimensional
   random walk is transient) if and only if `3 ≤ d`,
2. Concrete classification across `d = 1..7`: `d = 1, 2` are IR-divergent / recurrent
   (Mermin–Wagner precludes continuous symmetry breaking), while `d = 3, 4, 5, 6, 7` are IR-finite. -/
theorem polya_transience_and_ir_convergence_d3 (d : ℕ) :
    (irPropagatorFinite d ↔ 3 ≤ d) ∧
    (¬ irPropagatorFinite 1 ∧ ¬ irPropagatorFinite 2 ∧
     irPropagatorFinite 3 ∧ irPropagatorFinite 4 ∧
     irPropagatorFinite 5 ∧ irPropagatorFinite 6 ∧ irPropagatorFinite 7) := by
  unfold irPropagatorFinite
  refine ⟨by omega, ?_⟩
  omega

/-- **Exact cleared Watson Green's function return/escape identity and strict monotonicity.**
For any transient lattice (`G > 1`) with return probability `P_ret` and escape probability
`P_esc = 1 - P_ret` satisfying `G * (1 - P_ret) = 1`:
1. `0 < P_ret < 1` and `0 < 1 - P_ret < 1`,
2. Given two transient lattices with `1 < G₁ < G₂`, the return probabilities obey strict
   monotonicity `P_ret1 < P_ret2` (and escape probabilities obey `P_esc2 < P_esc1`),
   certifying `G_{FCC} < G_{BCC} < G_{SC} → P_ret(FCC) < P_ret(BCC) < P_ret(SC)`. -/
theorem watson_return_escape_cleared_monotonicity {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (G1 G2 Pret1 Pret2 : R)
    (hG1Gt1 : 1 < G1)
    (hG1LtG2 : G1 < G2)
    (hW1 : G1 * (1 - Pret1) = 1)
    (hW2 : G2 * (1 - Pret2) = 1) :
    (0 < Pret1 ∧ Pret1 < 1) ∧
    (0 < Pret2 ∧ Pret2 < 1) ∧
    Pret1 < Pret2 := by
  have hG1Pos : 0 < G1 := by linarith
  have hG2Gt1 : 1 < G2 := by linarith
  have hG2Pos : 0 < G2 := by linarith
  have hEsc1Pos : 0 < 1 - Pret1 := by
    by_contra hLe
    have hNonpos : G1 * (1 - Pret1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hG1Pos) (by linarith)
    linarith
  have hEsc2Pos : 0 < 1 - Pret2 := by
    by_contra hLe
    have hNonpos : G2 * (1 - Pret2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hG2Pos) (by linarith)
    linarith
  have hPret1Pos : 0 < Pret1 := by
    by_contra hLe
    have hGe1 : 1 ≤ 1 - Pret1 := by linarith
    have hGt1 : 1 < G1 * (1 - Pret1) := by nlinarith
    linarith
  have hPret2Pos : 0 < Pret2 := by
    by_contra hLe
    have hGe1 : 1 ≤ 1 - Pret2 := by linarith
    have hGt1 : 1 < G2 * (1 - Pret2) := by nlinarith
    linarith
  have hMono : Pret1 < Pret2 := by
    have hDiff : G1 * G2 * (Pret2 - Pret1) = G2 - G1 := by
      linear_combination G2 * hW1 - G1 * hW2
    have hProdPos : 0 < G1 * G2 := mul_pos hG1Pos hG2Pos
    have hRhsPos : 0 < G2 - G1 := by linarith
    by_contra hLe
    have hNonpos : G1 * G2 * (Pret2 - Pret1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hProdPos) (by linarith)
    linarith
  exact ⟨⟨hPret1Pos, by linarith⟩, ⟨hPret2Pos, by linarith⟩, hMono⟩

end PolyaTransienceAndWatsonReturn

/-! ### §2. Wilson–Fisher `φ^p` Upper Critical Dimension & Mean-Field Hyperscaling Lock (`D = 4`) -/

section WilsonFisherAndHyperscaling

/-- **Wilson–Fisher `φ^p` canonical marginality `(p - 2) D_uc = 2 p`.**
1. Exact integer solutions: `φ³` (`D_uc = 6`), `φ⁴` (`D_uc = 4`), `φ⁶` (`D_uc = 3`),
2. Uniqueness of `φ⁴` at `D_uc = 4`: for `p ≥ 3`, `(p - 2) * 4 = 2 * p ↔ p = 4`,
3. Uniqueness of `D_uc = 4` for `φ⁴`: `(4 - 2) * D = 2 * 4 ↔ D = 4`. -/
theorem wilson_fisher_upper_critical_dimension_cleared (p D : ℕ) (hp : 3 ≤ p) :
    ((3 - 2) * 6 = 2 * 3 ∧ (4 - 2) * 4 = 2 * 4 ∧ (6 - 2) * 3 = 2 * 6) ∧
    ((p - 2) * 4 = 2 * p ↔ p = 4) ∧
    ((4 - 2) * D = 2 * 4 ↔ D = 4) := by
  refine ⟨⟨rfl, rfl, rfl⟩, ?_, by omega⟩
  omega

/-- **Thermodynamic scaling laws and exact uniqueness of `D = 4` for mean-field hyperscaling.**
1. Rushbrooke (`α + 2 β + γ = 2`), Widom (`γ = β (δ - 1)`), and Fisher (`γ = ν (2 - η)`) are
   identically satisfied by Gaussian/mean-field exponents (`2 α = 0, 2 β = 1, γ = 1, δ = 3,
   2 ν = 1, η = 0`),
2. Josephson hyperscaling (`2 - α = D ν`, cleared: `2 (2 - α) = D (2 ν)`) holds for mean-field
   exponents if and only if `D = 4`,
3. Exact cleared hyperscaling critical-isotherm relation `(D - 2) δ = D + 2` (from `η = 0`,
   `2 β = (D - 2) ν`, `γ = 2 ν`, `δ = 1 + γ / β`) hits the mean-field value `δ = 3`
   if and only if `D = 4`! -/
theorem scaling_laws_and_mean_field_hyperscaling_unique_D4 {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (D : ℕ) (alpha2 beta2 gamma delta nu2 eta : R)
    (hAlpha : alpha2 = 0)
    (hBeta : beta2 = 1)
    (hGamma : gamma = 1)
    (hDelta : delta = 3)
    (hNu : nu2 = 1)
    (hEta : eta = 0) :
    (alpha2 + 2 * beta2 + 2 * gamma = 4) ∧
    (2 * gamma = beta2 * (delta - 1)) ∧
    (2 * gamma = nu2 * (2 - eta)) ∧
    ((4 - alpha2 = (D : R) * nu2) ↔ D = 4) ∧
    ((((D : R) - 2) * delta = (D : R) + 2) ↔ D = 4) := by
  subst hAlpha hBeta hGamma hDelta hNu hEta
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · constructor
    · intro hEq
      have hCast : (D : R) = ((4 : ℕ) : R) := by
        push_cast
        linarith
      exact Nat.cast_injective hCast
    · rintro rfl
      norm_num
  · constructor
    · intro hEq
      have hCast : (D : R) = ((4 : ℕ) : R) := by
        push_cast
        linarith
      exact Nat.cast_injective hCast
    · rintro rfl
      norm_num

end WilsonFisherAndHyperscaling

/-! ### §3. Zero-Global-Instance Tier-2 Quarantine (`fake_retirements = 0`) -/

section Tier2StatisticalQuarantine

/-- Quarantined Tier-2 statistical-mechanics boundary (`fake_retirements = 0`): explicitly isolates
non-perturbative `3D` Ising conformal-bootstrap exponents (`ν ≈ 0.629971`, `η ≈ 0.036298`) and
the analytic Mermin–Wagner theorem (continuous `O(N ≥ 2)` symmetry unbroken for `T > 0` in `d ≤ 2`). -/
structure PolyaMerminWagnerAndIsingBootstrapPremise (R : Type*) [CommRing R] where
  ising3DNu : R
  ising3DEta : R
  ising3DGamma : R
  hFisher3D : ising3DGamma = ising3DNu * (2 - ising3DEta)

/-- Combined Pillar-T15 closure: non-perturbative `3D` Ising bootstrap exponents obey exact Fisher
scaling alongside exact `D_uc = 4` `φ⁴` marginality and `d ≥ 3` Pólya transience. -/
theorem pillar_t15_statistical_closure {R : Type*} [CommRing R]
    (pStat : PolyaMerminWagnerAndIsingBootstrapPremise R) :
    pStat.ising3DGamma = pStat.ising3DNu * (2 - pStat.ising3DEta) ∧
    irPropagatorFinite 3 ∧ (4 - 2) * 4 = 2 * 4 :=
  ⟨pStat.hFisher3D, by unfold irPropagatorFinite; omega, rfl⟩

end Tier2StatisticalQuarantine

end QOU.Foundations.GeneralTowerPolyaTransienceMerminWagnerAndCriticalDimensionBridge
