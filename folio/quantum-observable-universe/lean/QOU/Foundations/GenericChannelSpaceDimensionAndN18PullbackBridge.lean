/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.IntervalCases

/-!
# Incremental Spatial-Channel Construction (`d = 1 → 5`) & Generic-QOU `N18` Pullback

Answers directly whether non-SM Quantum Observable Universes use Bring's curve or construct space
incrementally channel by channel (`d = 1, 2, 3, 4, 5, ...` spatial coordinates + `1` Reeb clock =
`D = d + 1` spacetime dimensions, embedded in `N = d + 2` zero-sum `A_{d+1}^*` permutohedral
coordinates), and pulls back top-2 open DAG root `N18` (extensivity and normalised invariant trace)
onto arbitrary `d`-channel QOUs.

## Structure
- **§1 (`IncrementalChannelLadder`)**: Exact channel-addition invariants (`D = d + 1`,
  `N = d + 2`, `A_{d+1}^*` coordination number `2(d + 2)`, permutohedral facets `2^{d+2} - 2`),
  step recursions, and exact lock `N = 5 ↔ d = 3` (Bring's curve `Σ_4` is specifically the `d = 3`
  slice of the `N = d + 2` tower).
- **§2 (`PhysicalDimensionSelection`)**: Five algebraic obstructions selecting `d = 3`:
  photon-graviton helicity equality `2(d - 1) = (d + 1)(d - 2) ↔ d = 3`, propagating graviton
  threshold `d ≥ 3`, ambient 1-loop knotting `1 + 2 = d ↔ d = 3`, non-abelian `SO(d)` threshold
  `dim SO(d) ≥ 3 ↔ d ≥ 3`, and Ehrenfest–Kepler circular-orbit stability `(2 < d ∧ d < 4) ↔ d = 3`.
- **§3 (`GenericDChannelN18Pullback`)**: Pullback of root `N18` across arbitrary `d : ℕ`:
  incremental `Fin.snoc` exclusion-Fock factorization & additive extensivity, exact classical-vs-quantum
  normalised trace gap `2(q² + q⁻²) - [2]_q² = (q - q⁻¹)² > 0`, dimension-independent lift of the
  `(2,1)` mixed-cable recoupling defect, isotropic `d`-channel causal-cone dispersion with exact
  `O(a² k⁴)` lattice defect, and `d`-channel Helmholtz–Yukawa bulk quantum-pressure exponential
  factorization `∏ qi^{n_i} = qi^{∑ n_i}`.
- **§4 (`MinimalQuarantinePremises`)**: Zero-global-instance quarantine premises (`fake_retirements = 0`)
  isolating the irreducible `N18` classical-trace/log-det choice and the `a → 0` continuum limit.

Pure Stage-`T2` over `ℕ`, `[CommRing R]`, and `[LinearOrder R] [IsStrictOrderedRing R]`.
Fully kernel-checked with no division, no linear maps, no unfinished goals, and no custom assumptions.
-/

set_option autoImplicit false

namespace QOU.Foundations.GenericChannelSpaceDimensionAndN18PullbackBridge

/-! ### §1. Incremental Spatial-Channel Construction (`d = 1 → 2 → 3 → 4 → 5`) -/

section IncrementalChannelLadder

/-- Spacetime dimension `D = d + 1` (`d` spatial channels + `1` Reeb clock). -/
def spacetimeDim (d : ℕ) : ℕ := d + 1

/-- Permutohedral / `A_{d+1}^*` lattice coordinate count `N = d + 2`. -/
def permutohedralCoordCount (d : ℕ) : ℕ := d + 2

/-- Coordination (kissing) number of the `A_{d+1}^*` dual root lattice: `2(d + 2)`. -/
def latticeCoordNum (d : ℕ) : ℕ := 2 * (d + 2)

/-- Facet count of the `(d + 1)`-dimensional Voronoi permutohedron of `A_{d+1}^*`: `2^{d+2} - 2`. -/
def permutohedralFacets (d : ℕ) : ℕ := 2 ^ (d + 2) - 2

/-- Transverse massless vector (photon) polarization degrees of freedom: `d - 1`. -/
def photonPolarizations (d : ℕ) : ℕ := d - 1

/-- Transverse traceless massless tensor (graviton) polarization degrees of freedom:
`(d + 1)(d - 2) / 2` (for `d ≥ 2`, `0` for `d ≤ 2`). -/
def gravitonPolarizations (d : ℕ) : ℕ := (d + 1) * (d - 2) / 2

/-- Dimension of the spatial rotation Lie algebra `so(d)`: `d(d - 1) / 2`. -/
def soRotationDim (d : ℕ) : ℕ := d * (d - 1) / 2

/-- **Incremental channel-addition step invariants.**
Adding one spatial channel `d ↦ d + 1` increments spacetime dimension `D` and `A_{d+1}^*`
coordinate count `N` by `1`, increases lattice coordination number by `2`, doubles-plus-2 the
permutohedral facet count, and pins Bring's `N = 5` surface uniquely to `d = 3`. -/
theorem channel_addition_step_invariants (d : ℕ) :
    spacetimeDim (d + 1) = spacetimeDim d + 1 ∧
    permutohedralCoordCount (d + 1) = permutohedralCoordCount d + 1 ∧
    latticeCoordNum (d + 1) = latticeCoordNum d + 2 ∧
    permutohedralFacets (d + 1) = 2 * permutohedralFacets d + 2 ∧
    (permutohedralCoordCount d = 5 ↔ d = 3) := by
  have hPow : 2 ≤ 2 ^ (d + 2) := by
    have h1 : 1 ≤ d + 2 := by omega
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (d + 2) := Nat.pow_le_pow_right (by norm_num) h1
  refine ⟨by unfold spacetimeDim; omega,
          by unfold permutohedralCoordCount; omega,
          by unfold latticeCoordNum; omega,
          ?_,
          by unfold permutohedralCoordCount; omega⟩
  unfold permutohedralFacets
  have hSucc : 2 ^ (d + 1 + 2) = 2 * 2 ^ (d + 2) := by
    rw [show d + 1 + 2 = (d + 2) + 1 by omega, pow_succ']
  omega

/-- Concrete kernel-verified table of spatial-channel invariants across `d = 1, 2, 3, 4, 5`. -/
theorem channel_ladder_d1_to_d5_concrete :
    (spacetimeDim 1, permutohedralCoordCount 1, latticeCoordNum 1, permutohedralFacets 1,
      photonPolarizations 1, gravitonPolarizations 1, soRotationDim 1) = (2, 3, 6, 6, 0, 0, 0) ∧
    (spacetimeDim 2, permutohedralCoordCount 2, latticeCoordNum 2, permutohedralFacets 2,
      photonPolarizations 2, gravitonPolarizations 2, soRotationDim 2) = (3, 4, 8, 14, 1, 0, 1) ∧
    (spacetimeDim 3, permutohedralCoordCount 3, latticeCoordNum 3, permutohedralFacets 3,
      photonPolarizations 3, gravitonPolarizations 3, soRotationDim 3) = (4, 5, 10, 30, 2, 2, 3) ∧
    (spacetimeDim 4, permutohedralCoordCount 4, latticeCoordNum 4, permutohedralFacets 4,
      photonPolarizations 4, gravitonPolarizations 4, soRotationDim 4) = (5, 6, 12, 62, 3, 5, 6) ∧
    (spacetimeDim 5, permutohedralCoordCount 5, latticeCoordNum 5, permutohedralFacets 5,
      photonPolarizations 5, gravitonPolarizations 5, soRotationDim 5) = (6, 7, 14, 126, 4, 9, 10) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl⟩

end IncrementalChannelLadder

/-! ### §2. Five-Fold Algebraic Selection of `d = 3` (`N = 5` Bring Slice) -/

section PhysicalDimensionSelection

/-- **Photon–graviton polarization uniqueness and propagating thresholds.**
For `d ≥ 2`:
1. Transverse photon and graviton helicity counts coincide (`2(d - 1) = (d + 1)(d - 2)`)
   if and only if `d = 3` (both equal `2`),
2. Propagating gravitons exist (`gravitonPolarizations d ≥ 1`) if and only if `d ≥ 3`,
3. Propagating transverse photons exist (`photonPolarizations d ≥ 1`) if and only if `d ≥ 2`. -/
theorem photon_graviton_polarization_uniqueness_d3 (d : ℕ) (hd : 2 ≤ d) :
    (2 * (d - 1) = (d + 1) * (d - 2) ↔ d = 3) ∧
    (1 ≤ gravitonPolarizations d ↔ 3 ≤ d) ∧
    (1 ≤ photonPolarizations d ↔ 2 ≤ d) := by
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hEq
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hd
      have hk1 : 2 * (1 + k) = (2 + k + 1) * k := by
        simpa [Nat.add_sub_cancel_left] using hEq
      have hkEq : k = 1 := by nlinarith
      omega
    · intro h3
      subst h3
      norm_num
  · unfold gravitonPolarizations
    constructor
    · intro hPos
      by_contra hLt
      have h2 : d = 2 := by omega
      subst h2
      norm_num at hPos
    · intro h3
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h3
      have hProd : 4 ≤ (3 + k + 1) * (3 + k - 2) := by
        have hSub : 3 + k - 2 = k + 1 := by omega
        rw [hSub]
        nlinarith
      omega
  · unfold photonPolarizations
    omega

/-- **Ambient 1-loop knotting and non-abelian rotation/spin selection.**
1. Codimension-2 ambient knotting of 1-dimensional loops (`1 + 2 = d`) holds iff `d = 3`,
2. Non-abelian spatial rotation symmetry `SO(d)` (`dim so(d) ≥ 3`) holds iff `d ≥ 3`
   (`d = 1` has `dim = 0`; `d = 2` has `dim = 1`, abelian `U(1)` anyons). -/
theorem ambient_knotting_and_nonabelian_spin_selection (d : ℕ) :
    (1 + 2 = d ↔ d = 3) ∧
    (3 ≤ soRotationDim d ↔ 3 ≤ d) := by
  refine ⟨by omega, ?_⟩
  unfold soRotationDim
  constructor
  · intro hGe
    by_contra hLt
    interval_cases d <;> norm_num at hGe
  · intro h3
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h3
    have hProd : 6 ≤ (3 + k) * (3 + k - 1) := by
      have hSub : 3 + k - 1 = k + 2 := by omega
      rw [hSub]
      nlinarith
    omega

/-- **Ehrenfest–Kepler circular-orbit radial stability selects `d = 3` uniquely.**
In `d` spatial dimensions with effective potential `V_eff(r) = L²/(2 m r²) - κ / r^{d-2}`,
evaluating the radial second derivative at circular-orbit equilibrium `L² = (d - 2) m κ r_0^{4-d}`
yields the exact cleared stiffness `V_dd_cleared = (4 - d) * L²`:
1. Cleared algebraic identity `V_dd_cleared = (4 - d) * L²`,
2. Strictly positive stiffness (`0 < (4 - d) * L²`) holds iff `d < 4` (for `0 < L²`),
3. Combined with inverse-power attraction `2 < d`, the unique integer spatial dimension is `d = 3`. -/
theorem ehrenfest_kepler_stability_unique_d3 {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (d : ℕ) (Lsq : R) (hLsqPos : 0 < Lsq) :
    (3 * Lsq - ((d : R) - 1) * Lsq = (4 - (d : R)) * Lsq) ∧
    (0 < (4 - (d : R)) * Lsq ↔ d < 4) ∧
    ((2 < d ∧ d < 4) ↔ d = 3) := by
  refine ⟨by ring, ?_, by omega⟩
  constructor
  · intro hPos
    by_contra hGe
    have hd4 : 4 ≤ d := by omega
    have hCast : (4 : R) ≤ (d : R) := by exact_mod_cast hd4
    have hNonpos : (4 - (d : R)) * Lsq ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hLsqPos)
    linarith
  · intro hLt
    have hCast : (d : R) < (4 : R) := by exact_mod_cast hLt
    exact mul_pos (by linarith) hLsqPos

end PhysicalDimensionSelection

/-! ### §3. Generic `d`-Channel Pullback of Root `N18` (`18` Downstream Dependents) -/

section GenericDChannelN18Pullback

/-- Product partition / exclusion-Fock trace across `d` independent spatial channels. -/
def channelFockProd {R : Type*} [CommRing R] {d : ℕ} (Z : Fin d → R) : R :=
  ∏ i : Fin d, Z i

/-- **Incremental `N18` channel factorization and additive extensivity for ALL `d : ℕ`.**
Appending a new spatial channel `z_new` via `Fin.snoc` multiplies the `d`-channel partition trace
identically, so any multiplicative-to-additive cost functional `F` (`F(ab) = F(a) + F(b)`,
`F(1) = 0`) is automatically extensive across channel additions and equals the sum over all `d`
channels. -/
theorem n18_d_channel_fock_factorization_and_extensivity {R : Type*} [CommRing R]
    {A : Type*} [AddCommMonoid A] (F : R → A) (hF1 : F 1 = 0)
    (hFMul : ∀ a b : R, F (a * b) = F a + F b) {d : ℕ} (Z : Fin d → R) (z_new : R) :
    channelFockProd (Fin.snoc Z z_new) = channelFockProd Z * z_new ∧
    F (channelFockProd (Fin.snoc Z z_new)) = F (channelFockProd Z) + F z_new ∧
    F (channelFockProd Z) = ∑ i : Fin d, F (Z i) := by
  have hSnoc : channelFockProd (Fin.snoc Z z_new) = channelFockProd Z * z_new := by
    unfold channelFockProd
    rw [Fin.prod_univ_castSucc]
    simp only [Fin.snoc_castSucc, Fin.snoc_last]
  have hSum : ∀ (n : ℕ) (W : Fin n → R), F (∏ i : Fin n, W i) = ∑ i : Fin n, F (W i) := by
    intro n
    induction n with
    | zero =>
      intro W
      simp [hF1]
    | succ m ih =>
      intro W
      rw [Fin.prod_univ_castSucc, Fin.sum_univ_castSucc, hFMul, ih]
  refine ⟨hSnoc, ?_, hSum d Z⟩
  rw [hSnoc, hFMul]

/-- **Exact `N18` classical-vs-quantum normalised trace gap over `[CommRing R]`.**
For any chiral deformation parameter `q` with inverse `qi` (`q * qi = 1`), `δ = q + qi = [2]_q`,
and `h = q - qi`, the cleared difference between the quantum-invariant normalised trace
`(q² + q⁻²)/[2]_q` and the classical `N18` normalised trace `[2]_q / 2` satisfies:
`2 (q² + qi²) - δ² = h²`, which is strictly positive for every chiral QOU (`q ≠ qi`). -/
theorem n18_classical_vs_quantum_trace_gap_cleared {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hInv : q * qi = 1) (hChiral : q ≠ qi) :
    let δ := q + qi
    let h := q - qi
    2 * (q ^ 2 + qi ^ 2) - δ ^ 2 = h ^ 2 ∧
    0 < 2 * (q ^ 2 + qi ^ 2) - δ ^ 2 := by
  dsimp only
  have hEq : 2 * (q ^ 2 + qi ^ 2) - (q + qi) ^ 2 = (q - qi) ^ 2 := by
    linear_combination 0 * hInv
  have hNe : q - qi ≠ 0 := sub_ne_zero.mpr hChiral
  refine ⟨hEq, ?_⟩
  rw [hEq]
  exact sq_pos_of_ne_zero hNe

/-- **Dimension-independent lift of the `N18` `(2,1)` mixed-cable recoupling defect.**
On a `d`-channel QOU where `d - 1` spectator channels carry scalar/central traces (joint product
`Z_other`) and one channel carries a `(2,1)` mixed-cable hook cut with cleared glued trace
`T_glued = a_0 (b_0 + (δ² - 1) b_1) + a_1 ((δ² - 1) b_0 + b_1)`, the joint recoupling defect
factors cleanly as `-(δ² - 2)(a_0 - a_1)(b_0 - b_1) * Z_other` in EVERY spatial dimension `d`. -/
theorem n18_multichannel_hook_defect_lift {R : Type*} [CommRing R]
    (δ a0 a1 b0 b1 Z_other : R) :
    let u3 := δ ^ 2 - 1
    let T_A := a0 + a1
    let T_B := b0 + b1
    let T_glued := a0 * (b0 + u3 * b1) + a1 * (u3 * b0 + b1)
    (2 * T_glued - δ ^ 2 * T_A * T_B) * Z_other =
      -(δ ^ 2 - 2) * (a0 - a1) * (b0 - b1) * Z_other := by
  dsimp only
  ring

/-- Continuum isotropic squared frequency `ω_cont² = c² ∑_{i=1}^d k_i²` across `d` spatial channels. -/
def continuumFreqSq {R : Type*} [CommRing R] {d : ℕ} (c : R) (k : Fin d → R) : R :=
  c ^ 2 * ∑ i : Fin d, (k i) ^ 2

/-- Quartic-order discrete lattice dispersion squared `12 ω_lat² = 12 c² ∑ k_i² - c² a² ∑ k_i⁴`. -/
def latticeFreqSqCleared12 {R : Type*} [CommRing R] {d : ℕ} (c a : R) (k : Fin d → R) : R :=
  12 * c ^ 2 * (∑ i : Fin d, (k i) ^ 2) - c ^ 2 * a ^ 2 * (∑ i : Fin d, (k i) ^ 4)

/-- **Generic `d`-channel isotropic causal-cone dispersion, `O(a² k⁴)` defect, and bulk
Helmholtz–Yukawa `N18` decay-exponent additivity for ALL `d : ℕ`.**
1. Adding spatial channel `d + 1` adds `c² k_{new}²` preserving isotropic causal speed `c`,
2. Cleared 4th-order lattice dispersion defect equals `c² a² ∑ k_i⁴ ≥ 0`,
3. Each channel's bulk quantum-pressure Helmholtz–Yukawa polynomial (`Q = q + qi - 2`) factors
   identically as `(z - q)(z - qi)`,
4. The `d`-channel product Green's decay factor satisfies `∏ qi^{n_i} = qi^{∑ n_i}`. -/
theorem n18_generic_d_channel_dispersion_and_causal_cone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {d : ℕ} (c a q qi z : R) (hInv : q * qi = 1)
    (k : Fin d → R) (k_new : R) (n : Fin d → ℕ) :
    continuumFreqSq c (Fin.snoc k k_new) = continuumFreqSq c k + c ^ 2 * k_new ^ 2 ∧
    12 * continuumFreqSq c k - latticeFreqSqCleared12 c a k =
      c ^ 2 * a ^ 2 * ∑ i : Fin d, (k i) ^ 4 ∧
    0 ≤ 12 * continuumFreqSq c k - latticeFreqSqCleared12 c a k ∧
    z ^ 2 - (2 + (q + qi - 2)) * z + 1 = (z - q) * (z - qi) ∧
    (∏ i : Fin d, qi ^ (n i)) = qi ^ (∑ i : Fin d, n i) := by
  have hAdd : continuumFreqSq c (Fin.snoc k k_new) = continuumFreqSq c k + c ^ 2 * k_new ^ 2 := by
    unfold continuumFreqSq
    rw [Fin.sum_univ_castSucc]
    simp only [Fin.snoc_castSucc, Fin.snoc_last]
    ring
  have hDef : 12 * continuumFreqSq c k - latticeFreqSqCleared12 c a k =
      c ^ 2 * a ^ 2 * ∑ i : Fin d, (k i) ^ 4 := by
    unfold continuumFreqSq latticeFreqSqCleared12
    ring
  have hNonneg : 0 ≤ c ^ 2 * a ^ 2 * ∑ i : Fin d, (k i) ^ 4 := by
    have hSumNonneg : 0 ≤ ∑ i : Fin d, (k i) ^ 4 := by
      apply Finset.sum_nonneg
      intro i _
      have hSq : 0 ≤ ((k i) ^ 2) ^ 2 := sq_nonneg ((k i) ^ 2)
      have hEq4 : (k i) ^ 4 = ((k i) ^ 2) ^ 2 := by ring
      rw [hEq4]
      exact hSq
    exact mul_nonneg (mul_nonneg (sq_nonneg c) (sq_nonneg a)) hSumNonneg
  have hHY : z ^ 2 - (2 + (q + qi - 2)) * z + 1 = (z - q) * (z - qi) := by
    linear_combination -hInv
  have hExp : (∏ i : Fin d, qi ^ (n i)) = qi ^ (∑ i : Fin d, n i) := by
    rw [Finset.prod_pow_eq_pow_sum]
  refine ⟨hAdd, hDef, ?_, hHY, hExp⟩
  rw [hDef]
  exact hNonneg

end GenericDChannelN18Pullback

/-! ### §4. Zero-Global-Instance Minimal Quarantine Premises (`fake_retirements = 0`) -/

section MinimalQuarantinePremises

/-- Quarantined residual choice of root `N18` (`fake_retirements = 0`): selecting the classical
undeformed adjoint normalised trace `[2]_q / 2` and log-determinant cost over slot levels rather
than the quantum-invariant normalised trace `(q² + q⁻²)/[2]_q`. -/
structure N18SlotLogDetAndClassicalTracePremise (R : Type*) [CommRing R] where
  q : R
  qi : R
  hInv : q * qi = 1
  classicalMeanScaled : R
  hClassical : 2 * classicalMeanScaled = q + qi

/-- Quarantined minimal continuum-refinement limit premise (`fake_retirements = 0`) for generic
`d`-channel QOUs: passing `a → 0` to eliminate the `O(a² k⁴)` lattice dispersion defect while
retaining exact isotropic causal speed `c`. -/
structure GenericDChannelContinuumLimitPremise (R : Type*) [CommRing R] (d : ℕ) where
  causalSpeed : R
  latticeSpacing : R
  hContinuumLimit : latticeSpacing = 0

/-- Combined Mission-28 premise closure: in the continuum limit `a = 0`, the quartic lattice
dispersion defect vanishes identically for every spatial dimension `d : ℕ` and wavevector `k`,
while the residual `N18` classical-trace premise remains explicitly quarantined (`fake_retirements = 0`). -/
theorem mission28_generic_channel_and_n18_closure {R : Type*} [CommRing R] {d : ℕ}
    (pN18 : N18SlotLogDetAndClassicalTracePremise R)
    (pCont : GenericDChannelContinuumLimitPremise R d)
    (k : Fin d → R) :
    2 * pN18.classicalMeanScaled = pN18.q + pN18.qi ∧
    12 * continuumFreqSq pCont.causalSpeed k =
      latticeFreqSqCleared12 pCont.causalSpeed pCont.latticeSpacing k := by
  refine ⟨pN18.hClassical, ?_⟩
  unfold continuumFreqSq latticeFreqSqCleared12
  rw [pCont.hContinuumLimit]
  ring

end MinimalQuarantinePremises

end QOU.Foundations.GenericChannelSpaceDimensionAndN18PullbackBridge
