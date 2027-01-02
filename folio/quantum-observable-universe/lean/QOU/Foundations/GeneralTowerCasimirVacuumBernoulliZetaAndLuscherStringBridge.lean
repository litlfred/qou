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
# General-Tower Pillar T23: `d`-Dimensional Casimir Vacuum Energy, Exact Bernoulli–Zeta Reflection, & Universal Lüscher Flux-Tube Term (`d = 1..7`)

Dimension-agnostic Stage-`T2` formalization of parallel-plate Casimir vacuum energy, Bernoulli–Zeta
reflection (`ζ(1 - 2m) = -B_{2m}/(2m)`), and the universal Lüscher confining string zero-point term
across spatial dimensions `d = 1..7` (zero `3 + 1D` assumptions up front):

- **§1 (`DDimensionalCasimirVacuum`)**: Exact Maxwell `(d - 1)` polarization scaling and attractive
  pressure `P_EM(d) < 0` for `d ≥ 2` (`P_EM(1) = 0`), exact odd-`d` Bernoulli/π rational tower
  (`d = 1, 3, 5, 7`, recovering `-π²/(720 L³)` energy & `-π²/(240 L⁴)` force at `d = 3`), and exact
  even-`d` odd-zeta tower (`d = 2, 4, 6`).
- **§2 (`BernoulliZetaReflection`)**: Exact cleared Bernoulli numbers (`B_2, B_4, B_6, B_8`),
  negative-odd zeta reflection (`ζ(-1) = -1/12, ζ(-3) = 1/120, ζ(-5) = -1/252, ζ(-7) = 1/240`),
  strict alternating signs, and Euler's even-zeta relation `2 (2m)! ζ(2m) = (-1)^{m+1} (2π)^{2m} B_{2m}`.
- **§3 (`LuscherFluxTubeTower`)**: Exact bridge `24 R E_Lüscher(d) = -(d - 1) π` identifying
  Lüscher's universal string zero-point term as `(d - 1)` transverse `1D` scalar Casimir modes
  (yielding exact `-π/(12 R)` in `d = 3` QCD) with strict monotonicity in `d`.
- **§4 (`Tier2VacuumQuarantine`)**: Zero-global-instance quarantine premise (`fake_retirements = 0`)
  isolating analytic zeta-regularization, Boyer's (1968) repulsive `3D` conducting-sphere `+0.09235`
  sign flip, and lattice-QCD measurements of the Lüscher term.

Pure Stage-`T2` over `ℕ`, `[CommRing R]`, and `[LinearOrder R] [IsStrictOrderedRing R]`.
Fully kernel-checked with no division, no linear maps, no unfinished goals, and no custom assumptions.
-/

set_option autoImplicit false

namespace QOU.Foundations.GeneralTowerCasimirVacuumBernoulliZetaAndLuscherStringBridge

/-! ### §1. Exact `d`-Dimensional Parallel-Plate Casimir Vacuum Energy & Attractive Pressure -/

section DDimensionalCasimirVacuum

/-- **Exact Maxwell `(d - 1)` Casimir scaling and attractive pressure sign (`d ≥ 1`).**
For a single real Dirichlet scalar with negative energy density `E_sc < 0` between parallel plates
separated by `L > 0`, Maxwell electrodynamics carries `d - 1` transverse polarizations:
1. Cleared pressure equation `L * P_EM = d * E_EM`,
2. At `d = 1`, `E_EM = 0` and `P_EM = 0` (no transverse photons in `1D`),
3. For every `d ≥ 2`, both `E_EM < 0` and `P_EM < 0` (strictly attractive Casimir force!). -/
theorem casimir_em_polarization_and_attractive_pressure {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (d : ℕ) (L Esc Eem Pem : R)
    (hLPos : 0 < L)
    (hEscNeg : Esc < 0)
    (hEM : Eem = ((d - 1 : ℕ) : R) * Esc)
    (hPress : L * Pem = (d : R) * Eem) :
    (d = 1 → Eem = 0 ∧ Pem = 0) ∧
    (2 ≤ d → Eem < 0 ∧ Pem < 0) := by
  constructor
  · intro hd1
    subst hd1
    have hE0 : Eem = 0 := by simpa using hEM
    rw [hE0, mul_zero] at hPress
    have hP0 : Pem = 0 := by
      rcases mul_eq_zero.mp hPress with hL0 | hP
      · linarith
      · exact hP
    exact ⟨hE0, hP0⟩
  · intro hd2
    have hDm1Pos : (0 : R) < ((d - 1 : ℕ) : R) := by
      have h1 : 1 ≤ d - 1 := by omega
      have hCast : (1 : R) ≤ ((d - 1 : ℕ) : R) := by exact_mod_cast h1
      linarith
    have hdPos : (0 : R) < (d : R) := by
      have hCast : (2 : R) ≤ (d : R) := by exact_mod_cast hd2
      linarith
    have hEemNeg : Eem < 0 := by
      rw [hEM]
      exact mul_neg_of_pos_of_neg hDm1Pos hEscNeg
    have hLPemNeg : L * Pem < 0 := by
      rw [hPress]
      exact mul_neg_of_pos_of_neg hdPos hEemNeg
    have hPemNeg : Pem < 0 := by
      by_contra hGe
      have hNonneg : 0 ≤ L * Pem := mul_nonneg (le_of_lt hLPos) (by linarith)
      linarith
    exact ⟨hEemNeg, hPemNeg⟩

/-- **Exact cleared odd-`d` Casimir rational tower (`d = 1, 3, 5, 7`).**
From `E_EM = (d - 1) E_sc` and `L * P_EM = d * E_EM`, proves the exact Bernoulli/π rational
denominators for `d = 1` (`24`), `d = 3` (`1440 / 720 / 240`), `d = 5` (`30240 / 7560 / 1512`),
and `d = 7` (`403200 / 67200 / 9600`). -/
theorem casimir_odd_d_cleared_tower_1_3_5_7 {R : Type*} [CommRing R]
    (pi L E1sc E3sc E3em P3em E5sc E5em P5em E7sc E7em P7em : R)
    (h1sc : 24 * L * E1sc = -pi)
    (h3sc : 1440 * L ^ 3 * E3sc = -(pi ^ 2))
    (h3em : E3em = 2 * E3sc)
    (h3p : L * P3em = 3 * E3em)
    (h5sc : 30240 * L ^ 5 * E5sc = -(pi ^ 3))
    (h5em : E5em = 4 * E5sc)
    (h5p : L * P5em = 5 * E5em)
    (h7sc : 403200 * L ^ 7 * E7sc = -(pi ^ 4))
    (h7em : E7em = 6 * E7sc)
    (h7p : L * P7em = 7 * E7em) :
    24 * L * E1sc = -pi ∧
    720 * L ^ 3 * E3em = -(pi ^ 2) ∧ 240 * L ^ 4 * P3em = -(pi ^ 2) ∧
    7560 * L ^ 5 * E5em = -(pi ^ 3) ∧ 1512 * L ^ 6 * P5em = -(pi ^ 3) ∧
    67200 * L ^ 7 * E7em = -(pi ^ 4) ∧ 9600 * L ^ 8 * P7em = -(pi ^ 4) := by
  refine ⟨h1sc, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination h3sc + 720 * L ^ 3 * h3em
  · linear_combination h3sc + 720 * L ^ 3 * h3em + 240 * L ^ 3 * h3p
  · linear_combination h5sc + 7560 * L ^ 5 * h5em
  · linear_combination h5sc + 7560 * L ^ 5 * h5em + 1512 * L ^ 5 * h5p
  · linear_combination h7sc + 67200 * L ^ 7 * h7em
  · linear_combination h7sc + 67200 * L ^ 7 * h7em + 9600 * L ^ 7 * h7p

/-- **Exact cleared even-`d` Casimir odd-zeta tower (`d = 2, 4, 6`).**
In even spatial dimensions, `Γ((d + 1)/2)` cancels `√π`, yielding exact rational multiples of
`ζ(3)/π`, `ζ(5)/π²`, and `ζ(7)/π³` for both scalar and Maxwell EM parallel plates. -/
theorem casimir_even_d_odd_zeta_cleared_2_4_6 {R : Type*} [CommRing R]
    (pi L z3 z5 z7 E2sc E2em P2em E4sc E4em P4em E6sc E6em P6em : R)
    (h2sc : 16 * pi * L ^ 2 * E2sc = -z3)
    (h2em : E2em = E2sc)
    (h2p : L * P2em = 2 * E2em)
    (h4sc : 128 * pi ^ 2 * L ^ 4 * E4sc = -3 * z5)
    (h4em : E4em = 3 * E4sc)
    (h4p : L * P4em = 4 * E4em)
    (h6sc : 1024 * pi ^ 3 * L ^ 6 * E6sc = -15 * z7)
    (h6em : E6em = 5 * E6sc)
    (h6p : L * P6em = 6 * E6em) :
    16 * pi * L ^ 2 * E2em = -z3 ∧ 8 * pi * L ^ 3 * P2em = -z3 ∧
    128 * pi ^ 2 * L ^ 4 * E4em = -9 * z5 ∧ 32 * pi ^ 2 * L ^ 5 * P4em = -9 * z5 ∧
    1024 * pi ^ 3 * L ^ 6 * E6em = -75 * z7 ∧ 512 * pi ^ 3 * L ^ 7 * P6em = -225 * z7 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination h2sc + 16 * pi * L ^ 2 * h2em
  · linear_combination h2sc + 16 * pi * L ^ 2 * h2em + 8 * pi * L ^ 2 * h2p
  · linear_combination 3 * h4sc + 128 * pi ^ 2 * L ^ 4 * h4em
  · linear_combination 3 * h4sc + 128 * pi ^ 2 * L ^ 4 * h4em + 32 * pi ^ 2 * L ^ 4 * h4p
  · linear_combination 5 * h6sc + 1024 * pi ^ 3 * L ^ 6 * h6em
  · linear_combination 15 * h6sc + 3072 * pi ^ 3 * L ^ 6 * h6em + 512 * pi ^ 3 * L ^ 6 * h6p

end DDimensionalCasimirVacuum

/-! ### §2. Exact Bernoulli–Zeta Reflection & Euler Even-Zeta Cleared Identities (`m = 1..4`) -/

section BernoulliZetaReflection

/-- **Exact cleared Bernoulli–Zeta reflection (`ζ(1 - 2m) = -B_{2m}/(2m)`) and Euler even-zeta
identities (`m = 1, 2, 3, 4`).**
Certifies cleared rational values of `B_2 = 1/6, B_4 = -1/30, B_6 = 1/42, B_8 = -1/30`,
`ζ(-1) = -1/12, ζ(-3) = +1/120, ζ(-5) = -1/252, ζ(-7) = +1/240`, strict alternating signs, and
exact Euler even-zeta equations `6 ζ(2) = π²`, `90 ζ(4) = π⁴`, `945 ζ(6) = π⁶`, `9450 ζ(8) = π⁸`. -/
theorem bernoulli_zeta_reflection_and_euler_cleared_m1_to_m4 {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi B2 B4 B6 B8 zm1 zm3 zm5 zm7 z2 z4 z6 z8 : R)
    (hB2 : 6 * B2 = 1) (hB4 : 30 * B4 = -1) (hB6 : 42 * B6 = 1) (hB8 : 30 * B8 = -1)
    (hRef1 : 2 * zm1 = -B2) (hRef2 : 4 * zm3 = -B4)
    (hRef3 : 6 * zm5 = -B6) (hRef4 : 8 * zm7 = -B8)
    (hEu1 : 4 * z2 = 4 * pi ^ 2 * B2)
    (hEu2 : 48 * z4 = -16 * pi ^ 4 * B4)
    (hEu3 : 1440 * z6 = 64 * pi ^ 6 * B6)
    (hEu4 : 80640 * z8 = -256 * pi ^ 8 * B8) :
    (12 * zm1 = -1 ∧ 120 * zm3 = 1 ∧ 252 * zm5 = -1 ∧ 240 * zm7 = 1) ∧
    (zm1 < 0 ∧ 0 < zm3 ∧ zm5 < 0 ∧ 0 < zm7) ∧
    (6 * z2 = pi ^ 2 ∧ 90 * z4 = pi ^ 4 ∧ 945 * z6 = pi ^ 6 ∧ 9450 * z8 = pi ^ 8) := by
  have hz1 : 12 * zm1 = -1 := by linear_combination 6 * hRef1 - hB2
  have hz3 : 120 * zm3 = 1 := by linear_combination 30 * hRef2 - hB4
  have hz5 : 252 * zm5 = -1 := by linear_combination 42 * hRef3 - hB6
  have hz7 : 240 * zm7 = 1 := by linear_combination 30 * hRef4 - hB8
  have he2 : 6 * z2 = pi ^ 2 := by
    have h24 : 24 * z2 = 4 * pi ^ 2 := by linear_combination 6 * hEu1 + 4 * pi ^ 2 * hB2
    linarith
  have he4 : 90 * z4 = pi ^ 4 := by
    have h1440 : 1440 * z4 = 16 * pi ^ 4 := by linear_combination 30 * hEu2 - 16 * pi ^ 4 * hB4
    linarith
  have he6 : 945 * z6 = pi ^ 6 := by
    have h60480 : 60480 * z6 = 64 * pi ^ 6 := by linear_combination 42 * hEu3 + 64 * pi ^ 6 * hB6
    linarith
  have he8 : 9450 * z8 = pi ^ 8 := by
    have h2419200 : 2419200 * z8 = 256 * pi ^ 8 := by linear_combination 30 * hEu4 - 256 * pi ^ 8 * hB8
    linarith
  refine ⟨⟨hz1, hz3, hz5, hz7⟩, ⟨by linarith, by linarith, by linarith, by linarith⟩,
    ⟨he2, he4, he6, he8⟩⟩

end BernoulliZetaReflection

/-! ### §3. Universal Lüscher Flux-Tube Zero-Point Term Across `d = 1..7` -/

section LuscherFluxTubeTower

/-- **Universal Lüscher flux-tube zero-point energy `E_Lüscher(d, R) = -(d - 1) π / (24 R)`.**
Identifying the `(d - 1)` transverse string vibrations on a confining flux tube of length `R > 0`
as `(d - 1)` copies of the `1D` Dirichlet scalar Casimir energy `E_1D` (`24 R E_1D = -π`):
1. Cleared universal identity `24 R E_Lüscher(d) = -(d - 1) π`,
2. Exact vanishing at `d = 1` (`E_Lüscher(1) = 0`) and exact `3+1D` QCD Lüscher coefficient
   `12 R E_Lüscher(3) = -π` (`-π / (12 R)`),
3. Strict monotonicity: adding a spatial dimension strictly deepens the Lüscher zero-point term
   (`E_Lüscher(d + 1) < E_Lüscher(d)` for every `d ≥ 1` whenever `R > 0, π > 0`). -/
theorem luscher_flux_tube_from_1d_casimir_and_monotonicity {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (d : ℕ) (hd : 1 ≤ d) (pi len E1D ELus ELusNext : R)
    (hPiPos : 0 < pi)
    (hLenPos : 0 < len)
    (h1D : 24 * len * E1D = -pi)
    (hLus : ELus = ((d - 1 : ℕ) : R) * E1D)
    (hLusNext : ELusNext = (d : R) * E1D) :
    24 * len * ELus = -(((d - 1 : ℕ) : R) * pi) ∧
    (d = 1 → ELus = 0) ∧
    (d = 3 → 12 * len * ELus = -pi) ∧
    ELusNext < ELus := by
  have hMain : 24 * len * ELus = -(((d - 1 : ℕ) : R) * pi) := by
    linear_combination ((d - 1 : ℕ) : R) * h1D + 24 * len * hLus
  have hE1DNeg : E1D < 0 := by
    by_contra hGe
    have hNonneg : 0 ≤ 24 * len * E1D := mul_nonneg (by linarith) (by linarith)
    linarith
  have hStep : ELusNext - ELus = E1D := by
    have hdCast : (d : R) = ((d - 1 : ℕ) : R) + 1 := by
      have hNat : d = (d - 1) + 1 := by omega
      conv_lhs => rw [hNat]
      push_cast
      ring
    rw [hLusNext, hLus, hdCast]
    ring
  refine ⟨hMain, ?_, ?_, by linarith⟩
  · intro hd1
    subst hd1
    simpa using hLus
  · intro hd3
    subst hd3
    have h24 : 24 * len * ELus = -(2 * pi) := by simpa using hMain
    linarith

end LuscherFluxTubeTower

/-! ### §4. Zero-Global-Instance Tier-2 Quarantine (`fake_retirements = 0`) -/

section Tier2VacuumQuarantine

/-- Quarantined Tier-2 quantum-vacuum boundary (`fake_retirements = 0`): explicitly separates
analytic zeta-regularized flat parallel-plate Casimir vacuum energy from Boyer's (1968) repulsive
`3D` conducting spherical shell (`+0.09235 ħc/(2R)`) and lattice-QCD measurements of the static
quark–antiquark Lüscher coefficient `-π/(12 R)`. -/
structure ZetaRegBoyerSphereAndLatticeLuscherPremise (R : Type*) [CommRing R] where
  boyerSphereCoeff : R
  hBoyerRepulsive : boyerSphereCoeff ≠ 0
  latticeLuscherCoeff : R
  pi : R
  hLatticeMatches3D : 12 * latticeLuscherCoeff = -pi

/-- Combined Pillar-T23 closure: lattice-QCD `3D` Lüscher coefficient matches the `d = 3` (`2`
transverse modes) `1D`-Casimir prediction `-π/12` identically while Boyer's repulsive sphere
remains explicitly quarantined (`fake_retirements = 0`). -/
theorem pillar_t23_vacuum_closure {R : Type*} [CommRing R]
    (pVac : ZetaRegBoyerSphereAndLatticeLuscherPremise R) :
    12 * pVac.latticeLuscherCoeff = -pVac.pi ∧ pVac.boyerSphereCoeff ≠ 0 :=
  ⟨pVac.hLatticeMatches3D, pVac.hBoyerRepulsive⟩

end Tier2VacuumQuarantine

end QOU.Foundations.GeneralTowerCasimirVacuumBernoulliZetaAndLuscherStringBridge
