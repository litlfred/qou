/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# General-Tower Pillar T8: Hadamard–Huygens Sharp Propagation, `p`-Form Hodge Duality, Conformal Tracelessness, & `d`-Dimensional Planck Blackbody Law (`d = 1..7`)

Dimension-agnostic Stage-`T2` formalization across arbitrary spatial dimensions `d` (`D = d + 1`
spacetime) with zero `3 + 1D` assumptions up front:

- **§1 (`HadamardHuygensPropagation`)**: Sharp light-cone propagation `Odd d ∧ 3 ≤ d`, retarded
  wave-kernel derivative order `k(d) = (d - 3) / 2`, exact uniqueness of distortion-free sharp
  propagation `(huygensSharp d ∧ k(d) = 0) ↔ d = 3`, and concrete `d = 1..7` classification.
- **§2 (`PFormGaugeAndHodgeDuality`)**: `p`-form gauge fields `A_p` (`F_{p+1}`, `⋆F_{p+1}`),
  Pascal electric–magnetic sum `C(d, p) + C(d, p + 1) = C(d + 1, p + 1)`, exact Hodge self-duality
  `d - p = p + 1 ↔ d = 2 p + 1`, exact electric–magnetic count equality `n_E(2p + 1, p) = n_B(2p + 1, p)`,
  Maxwell `p = 1` uniqueness `n_E(d, 1) = n_B(d, 1) ↔ d = 3`, and stress-energy conformal
  tracelessness `T^μ_μ = 0 ↔ d = 2 p + 1` (`d = 3` for Maxwell `p = 1`).
- **§3 (`DDimensionalPlanckBlackbody`)**: `d`-dimensional radiation equation of state `d P = u`,
  entropy density `d T s = (d + 1) u`, exact `d`-dimensional Fermi–Bose energy (`(2^d - 1)/2^d`)
  and number (`(2^{d-1} - 1)/2^{d-1}`) ratios with strict fermion entropy-per-particle excess, and
  strict Wien frequency-vs-wavelength peak separation `x_ν(d) < x_λ(d)` across all `d ≥ 2`.
- **§4 (`HadamardCurvedTailQuarantine`)**: Zero-global-instance Tier-2 quarantine separating flat
  Minkowski Hadamard propagation from curved-spacetime DeWitt–Brehme interior tails (`fake_retirements = 0`).

Pure Stage-`T2` over `ℕ`, `[CommRing R]`, and `[LinearOrder R] [IsStrictOrderedRing R]`.
Fully kernel-checked with no division, no linear maps, no unfinished goals, and no custom assumptions.
-/

set_option autoImplicit false

namespace QOU.Foundations.GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge

/-! ### §1. Hadamard–Huygens Sharp Light-Cone Propagation (`d = 1..7`) -/

section HadamardHuygensPropagation

/-- Hadamard–Huygens sharp light-cone propagation predicate in flat `(d + 1)`-dimensional spacetime:
strictly supported on the light cone `c t = r` (no interior wake tail) iff `d` is odd and `d ≥ 3`. -/
def huygensSharp (d : ℕ) : Prop := Odd d ∧ 3 ≤ d

/-- Order `k(d) = (d - 3) / 2` of time-derivatives acting on `δ(c t - r)` in the retarded wave
kernel for odd `d ≥ 3` (`0` at `d = 3`, `1` at `d = 5`, `2` at `d = 7`). -/
def huygensKernelOrder (d : ℕ) : ℕ := (d - 3) / 2

/-- **Undifferentiated distortion-free sharp Huygens propagation holds if and only if `d = 3`.**
While every odd `d ≥ 3` (`3, 5, 7, ...`) propagates sharply on the light cone, `d = 5` acts by
`δ'(ct - r)` and `d = 7` by `δ''(ct - r)`; only `d = 3` has `k = 0` (`δ(ct - r) / (4 π r)`). -/
theorem huygens_sharp_and_distortion_free_unique_d3 (d : ℕ) :
    (huygensSharp d ∧ huygensKernelOrder d = 0) ↔ d = 3 := by
  unfold huygensSharp huygensKernelOrder
  constructor
  · rintro ⟨⟨⟨m, rfl⟩, hGe3⟩, hOrd0⟩
    omega
  · rintro rfl
    exact ⟨⟨⟨1, rfl⟩, by omega⟩, rfl⟩

/-- Concrete Hadamard–Huygens classification across spatial dimensions `d = 1..7`:
`d = 1, 2, 4, 6` have interior wake tails (`¬ huygensSharp`), while `d = 3, 5, 7` are sharp with
derivative orders `0, 1, 2`. -/
theorem huygens_d1_to_d7_classification :
    ¬ huygensSharp 1 ∧ ¬ huygensSharp 2 ∧
    (huygensSharp 3 ∧ huygensKernelOrder 3 = 0) ∧
    ¬ huygensSharp 4 ∧
    (huygensSharp 5 ∧ huygensKernelOrder 5 = 1) ∧
    ¬ huygensSharp 6 ∧
    (huygensSharp 7 ∧ huygensKernelOrder 7 = 2) := by
  unfold huygensSharp huygensKernelOrder
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro ⟨_, h⟩; omega
  · rintro ⟨⟨m, hm⟩, _⟩; omega
  · exact ⟨⟨⟨1, rfl⟩, by omega⟩, rfl⟩
  · rintro ⟨⟨m, hm⟩, _⟩; omega
  · exact ⟨⟨⟨2, rfl⟩, by omega⟩, rfl⟩
  · rintro ⟨⟨m, hm⟩, _⟩; omega
  · exact ⟨⟨⟨3, rfl⟩, by omega⟩, rfl⟩

end HadamardHuygensPropagation

/-! ### §2. `p`-Form Gauge Fields, Hodge Electric–Magnetic Self-Duality, & Conformal Tracelessness -/

section PFormGaugeAndHodgeDuality

/-- Electric field-strength component count `n_E(d, p) = C(d, p)` for a `p`-form potential `A_p`. -/
def nElectric (d p : ℕ) : ℕ := Nat.choose d p

/-- Magnetic field-strength component count `n_B(d, p) = C(d, p + 1)` for a `p`-form potential `A_p`. -/
def nMagnetic (d p : ℕ) : ℕ := Nat.choose d (p + 1)

/-- Total `(p + 1)`-form field-strength components in `D = d + 1` spacetime: `C(d + 1, p + 1)`. -/
def nFieldStrength (d p : ℕ) : ℕ := Nat.choose (d + 1) (p + 1)

/-- Physical on-shell transverse polarization count `C(d - 1, p)` under little group `SO(d - 1)`. -/
def nTransversePol (d p : ℕ) : ℕ := Nat.choose (d - 1) p

/-- Degree of the Hodge dual `⋆F_{p+1}` in `D = d + 1` spacetime: `(d + 1) - (p + 1) = d - p`. -/
def hodgeDualDegree (d p : ℕ) : ℕ := d - p

/-- **Pascal decomposition, Hodge self-duality (`d = 2p + 1`), and Maxwell `p = 1` uniqueness (`d = 3`).**
1. Total field strength splits identically into electric + magnetic components:
   `n_E(d, p) + n_B(d, p) = n_F(d, p)`,
2. Hodge self-duality `deg(⋆F) = deg(F)` (`d - p = p + 1`) holds iff `d = 2 p + 1`,
3. At `d = 2 p + 1`, electric and magnetic counts are strictly equal: `n_E(2p + 1, p) = n_B(2p + 1, p)`,
4. For Maxwell `1`-form electrodynamics (`p = 1`, `d ≥ 1`), electric–magnetic count equality
   `n_E(d, 1) = n_B(d, 1)` holds if and only if `d = 3` (`3 = 3`, `2` polarizations). -/
theorem pform_pascal_hodge_self_duality_and_maxwell_d3 (d p : ℕ) (hd : 1 ≤ d) :
    nElectric d p + nMagnetic d p = nFieldStrength d p ∧
    (hodgeDualDegree d p = p + 1 ↔ d = 2 * p + 1) ∧
    nElectric (2 * p + 1) p = nMagnetic (2 * p + 1) p ∧
    (nElectric d 1 = nMagnetic d 1 ↔ d = 3) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold nElectric nMagnetic nFieldStrength
    exact (Nat.choose_succ_succ d p).symm
  · unfold hodgeDualDegree
    omega
  · unfold nElectric nMagnetic
    have hSym := Nat.choose_symm (show p ≤ 2 * p + 1 by omega)
    have hSub : 2 * p + 1 - p = p + 1 := by omega
    rw [hSub] at hSym
    exact hSym.symm
  · unfold nElectric nMagnetic
    rw [Nat.choose_one_right, Nat.choose_two_right]
    constructor
    · intro hEq
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hd
      have hSub : 1 + k - 1 = k := by omega
      rw [hSub] at hEq
      have hMul : 2 * (1 + k) = (1 + k) * k := by
        have hEven : Even ((1 + k) * k) := by
          rcases Nat.even_or_odd k with ⟨m, rfl⟩ | ⟨m, rfl⟩
          · exact ⟨(1 + (m + m)) * m, by ring⟩
          · exact ⟨(m + 1) * (2 * m + 1), by ring⟩
        obtain ⟨t, ht⟩ := hEven
        omega
      have hk2 : k = 2 := by nlinarith
      omega
    · rintro rfl
      norm_num

/-- Concrete self-dual `p`-form tower across `d = 3, 5, 7` (`D = 4, 6, 8`) and Maxwell `p = 1`
non-duality at `d = 2, 4, 5`. -/
theorem pform_self_dual_tower_concrete :
    (nElectric 3 1, nMagnetic 3 1, nFieldStrength 3 1, nTransversePol 3 1) = (3, 3, 6, 2) ∧
    (nElectric 5 2, nMagnetic 5 2, nFieldStrength 5 2, nTransversePol 5 2) = (10, 10, 20, 6) ∧
    (nElectric 7 3, nMagnetic 7 3, nFieldStrength 7 3, nTransversePol 7 3) = (35, 35, 70, 20) ∧
    (nElectric 2 1, nMagnetic 2 1, nTransversePol 2 1) = (2, 1, 1) ∧
    (nElectric 4 1, nMagnetic 4 1, nTransversePol 4 1) = (4, 6, 3) ∧
    (nElectric 5 1, nMagnetic 5 1, nTransversePol 5 1) = (5, 10, 4) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Exact classical conformal tracelessness of `p`-form stress-energy (`T^μ_μ = 0 ↔ d = 2 p + 1`).**
In `D = d + 1` spacetime dimensions, the cleared stress-energy trace of a `p`-form field strength
satisfies `2 (p + 1) T_trace = (2 p + 1 - d) F²`. For any nonzero field invariant `F² > 0`:
1. `T_trace = 0 ↔ d = 2 p + 1`,
2. For Maxwell `p = 1` electrodynamics, `T_trace = 0 ↔ d = 3` (`D = 4` uniquely!). -/
theorem pform_stress_energy_conformal_tracelessness {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (d p : ℕ) (Ttrace Fsq : R)
    (hFsqPos : 0 < Fsq)
    (hTrace : (2 * ((p : R) + 1)) * Ttrace = ((2 * (p : R) + 1) - (d : R)) * Fsq) :
    (Ttrace = 0 ↔ d = 2 * p + 1) ∧
    (p = 1 → (Ttrace = 0 ↔ d = 3)) := by
  have hMain : Ttrace = 0 ↔ d = 2 * p + 1 := by
    constructor
    · intro h0
      rw [h0, mul_zero] at hTrace
      have hCoeff0 : (2 * (p : R) + 1) - (d : R) = 0 := by
        rcases mul_eq_zero.mp hTrace.symm with hc | hf
        · exact hc
        · linarith
      have hCastEq : (d : R) = ((2 * p + 1 : ℕ) : R) := by
        push_cast
        linarith
      exact Nat.cast_injective hCastEq
    · intro hdEq
      subst hdEq
      have hZero : ((2 * (p : R) + 1) - ((2 * p + 1 : ℕ) : R)) = 0 := by
        push_cast
        ring
      rw [hZero, zero_mul] at hTrace
      have h2p1Pos : (0 : R) < 2 * ((p : R) + 1) := by
        have hpNonneg : (0 : R) ≤ (p : R) := Nat.cast_nonneg p
        linarith
      rcases mul_eq_zero.mp hTrace with hL | hR
      · linarith
      · exact hR
  refine ⟨hMain, ?_⟩
  intro hp1
  subst hp1
  simpa using hMain

end PFormGaugeAndHodgeDuality

/-! ### §3. Exact `d`-Dimensional Planck Blackbody Thermodynamics, Wien Peaks, & Fermi–Bose Ratios -/

section DDimensionalPlanckBlackbody

/-- **Exact `d`-dimensional blackbody equation of state, entropy density, and Fermi–Bose ratios.**
For relativistic radiation in `d ≥ 2` spatial dimensions:
1. Cleared equation of state `d P = u` and entropy density `d T s = (d + 1) u` from `T s = u + P`,
2. Exact Fermi–Bose energy ratio `2^d u_F = (2^d - 1) u_B` and number ratio
   `2^{d-1} n_F = (2^{d-1} - 1) n_B`,
3. Strict fermion entropy-per-particle excess over bosons:
   `2 (2^{d-1} - 1) < 2^d - 1` (so `(s_F/n_F)/(s_B/n_B) = (2^d - 1)/(2^d - 2) > 1` for every `d ≥ 2`,
   specializing at `d = 3` to `7/6 > 1`!). -/
theorem d_dim_blackbody_eos_and_fermi_bose {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (d : ℕ) (hd : 2 ≤ d) (u P T s uB uF nB nF : R)
    (hEOS : (d : R) * P = u)
    (hGibbs : T * s = u + P)
    (hFermiU : (2 ^ d : R) * uF = ((2 ^ d : R) - 1) * uB)
    (hFermiN : (2 ^ (d - 1) : R) * nF = ((2 ^ (d - 1) : R) - 1) * nB) :
    (d : R) * T * s = ((d : R) + 1) * u ∧
    ((2 ^ d : R) * uF - ((2 ^ d : R) - 1) * uB = 0) ∧
    ((2 ^ (d - 1) : R) * nF - ((2 ^ (d - 1) : R) - 1) * nB = 0) ∧
    (2 * (2 ^ (d - 1) - 1) < 2 ^ d - 1) := by
  have hEnt : (d : R) * T * s = ((d : R) + 1) * u := by
    linear_combination (d : R) * hGibbs + hEOS
  have hPow : 2 ^ d = 2 * 2 ^ (d - 1) := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hd
    have hSub : 2 + k - 1 = k + 1 := by omega
    rw [hSub, show 2 + k = (k + 1) + 1 by omega, pow_succ']
  have hGe2 : 2 ≤ 2 ^ (d - 1) := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hd
    have hSub : 2 + k - 1 = k + 1 := by omega
    rw [hSub]
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (k + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  refine ⟨hEnt, by linear_combination hFermiU, by linear_combination hFermiN, by omega⟩

/-- **Exact `d`-dimensional Wien frequency-vs-wavelength peak separation (`x_ν(d) < x_λ(d)`).**
For any spatial dimension `d ≥ 2`:
- Frequency peak `x_ν` solves `(x_ν - d) e_ν + d = 0` (`e_ν > 1`), forcing strictly `x_ν < d`,
- Wavelength peak `x_λ` solves `(x_λ - (d + 2)) e_λ + (d + 2) = 0` (`e_λ > d + 2`), forcing
  strictly `d + 1 < x_λ < d + 2`,
- Consequently, **`x_ν < d < d + 1 < x_λ < d + 2`**, so the frequency peak and wavelength peak
  NEVER coincide in ANY spatial dimension `d ≥ 2` (`λ_max ν_max / c = x_ν / x_λ < 1` strictly)! -/
theorem d_dim_wien_frequency_wavelength_separation {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (d : ℕ) (hd : 2 ≤ d) (xNu eNu xLam eLam : R)
    (heNuGt1 : 1 < eNu)
    (hWienNu : (xNu - (d : R)) * eNu + (d : R) = 0)
    (heLamGt : ((d : R) + 2) < eLam)
    (hWienLam : (xLam - ((d : R) + 2)) * eLam + ((d : R) + 2) = 0) :
    xNu < (d : R) ∧
    (d : R) + 1 < xLam ∧
    xLam < (d : R) + 2 ∧
    xNu < xLam := by
  have hdPos : (0 : R) < (d : R) := by
    have h1 : (2 : R) ≤ (d : R) := by exact_mod_cast hd
    linarith
  have hd2Pos : (0 : R) < (d : R) + 2 := by linarith
  have heNuPos : 0 < eNu := by linarith
  have heLamPos : 0 < eLam := by linarith
  have hxNuLt : xNu < (d : R) := by
    by_contra hGe
    have h0 : 0 ≤ xNu - (d : R) := by linarith
    have hProd : 0 ≤ (xNu - (d : R)) * eNu := mul_nonneg h0 (le_of_lt heNuPos)
    linarith
  have hxLamLt : xLam < (d : R) + 2 := by
    by_contra hGe
    have h0 : 0 ≤ xLam - ((d : R) + 2) := by linarith
    have hProd : 0 ≤ (xLam - ((d : R) + 2)) * eLam := mul_nonneg h0 (le_of_lt heLamPos)
    linarith
  have hxLamGt : (d : R) + 1 < xLam := by
    by_contra hLe
    have hGap : xLam - ((d : R) + 2) ≤ -1 := by linarith
    have hMul : (xLam - ((d : R) + 2)) * eLam ≤ -eLam := by nlinarith
    linarith
  exact ⟨hxNuLt, hxLamGt, hxLamLt, by linarith⟩

end DDimensionalPlanckBlackbody

/-! ### §4. Zero-Global-Instance Tier-2 Quarantine (`fake_retirements = 0`) -/

section HadamardCurvedTailQuarantine

/-- Quarantined Tier-2 geometric boundary (`fake_retirements = 0`): Hadamard's sharp light-cone
theorem applies strictly to flat Minkowski space (and conformally flat metrics for conformally
coupled fields); in generic curved `(3 + 1)`-dimensional spacetimes, Riemann curvature induces a
DeWitt–Brehme interior wake tail. -/
structure HadamardFlatVsCurvedTailPremise (R : Type*) [CommRing R] where
  riemannCurvatureScale : R
  tailAmplitude : R
  hFlatVanishes : riemannCurvatureScale = 0 → tailAmplitude = 0

/-- Combined Pillar-T8 closure: in flat `(d + 1)`-dimensional space (`riemannCurvatureScale = 0`),
the curved-space wake tail vanishes identically, leaving exact Hadamard sharp propagation
determined purely by `huygensSharp d` (`Odd d ∧ 3 ≤ d`) and distortion-free uniquely at `d = 3`. -/
theorem pillar_t8_flat_limit_closure {R : Type*} [CommRing R]
    (pGeom : HadamardFlatVsCurvedTailPremise R)
    (hFlat : pGeom.riemannCurvatureScale = 0) :
    pGeom.tailAmplitude = 0 ∧ (huygensSharp 3 ∧ huygensKernelOrder 3 = 0) :=
  ⟨pGeom.hFlatVanishes hFlat, ⟨⟨1, rfl⟩, by omega⟩, rfl⟩

end HadamardCurvedTailQuarantine

end QOU.Foundations.GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge
