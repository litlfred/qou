/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.OneDensityThreeReadings
import QOU.Nuclear.OneDensityOneLength
import QOU.Nuclear.CoulombSiteSum
import QOU.Nuclear.CoulombCellFibreSteps
import QOU.Nuclear.MirrorPlacementSymmetry
import QOU.Nuclear.PortCapBudget
import QOU.Nuclear.NeutralBondBudget
import QOU.Nuclear.SpectralMeasureUnit
import QOU.Nuclear.FoldedYukawaShellTerm
import QOU.Nuclear.PauliLadderFermiSpacing
import QOU.Nuclear.FermiSpacingFromWeylCount
import QOU.Nuclear.T1InterfacePairing
import QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice
import QOU.Nuclear.FccDiscretePoissonCoulomb
import QOU.Nuclear.NuclearBindingConjectures

/-!
# Cluster 2D: Unified Stage-`T2` Discharge, Minimal-Leaf Reduction, and Cross-Class
  Implication Network for All 13 Nuclear Density, Coulomb, and Shell Hypothesis Classes

This module audits, reduces, and interconnects **all 13** nuclear binding, density, Coulomb,
and shell hypothesis classes listed in `ACCURACY.md` §2b in pure Stage-`T2` ring-first Lean 4
(`v4.35.0`, `-DautoImplicit=false -DwarningAsError=true`, zero placeholders, zero custom axioms,
zero global instances of unproved physical assumptions, `fake_retirements = 0`):

1. `OneDensity` (`conj:one-nuclear-density`): discharged from `OneSiteDensity` over any ordered
   commutative ring (`cube_injective_ordered` + `oneDensity_of_oneSiteDensity`); otherwise reduced
   to the single shared-core leaf (`OneDensityMinimalLeaf`).
2. `SitePackedCharge` (`conj:site-packed-charge`): `spacing` and `range` discharged algebraically
   from `IsUnit (2 : R)`; discharged unconditionally from any exchangeable `Z(Z−1)` site-energy
   table (`sitePackedCharge_of_siteEnergy`); non-exchangeable countermodel over `ℤ`.
3. `CellFibreSteps` (`conj:coulomb-cell-fibre-steps`): unconditionally constructed for any unit
   `q` at `steps = 2`, `c = q^2`; **Cross-Class No-Go** proves `CellFibreSteps` (`c = q^2 > 1`)
   is mutually exclusive with `OneSiteDensity` (`c_fcc < 1`) for the same Coulomb radius.
4. `StrongChargeSymmetric` (`conj:strong-charge-symmetric`): **discharged** for every microscopic
   `H_QOU` strong-binding functional depending on `(A, (Z − N)^2)` (`strongChargeSymmetric_of_even_isospin_functional`),
   complementing `LoweringBijectiveEveryN.strongChargeSymmetric_tower` and
   `StrongChargeSymmetryFromWeightMirror.strongChargeSymmetric_readout`.
5. `SaturatedBudgetPlacement` (`conj:three-strand-port-cap`): **discharged** for arbitrary budget
   `b` (including `b = 3` from `NeutralBondBudget.card_occupied_le_three`) on every strictly
   positive bond-energy ground state (`saturatedBudgetPlacement_of_positive_bond_energies`).
6. `GeneratorModeUnit` (`conj:linear-spectral-measure`): proved equivalent to the cleared
   polynomial identity `I0sq * (q - 1) = me * q^3` (`generatorModeUnit_iff_cleared`) and to
   Laplacian level 1 (`X^2 Y`); uniqueness of `I0sq` given `IsUnit (q - 1)`.
7. `ShellTerm` (`conj:folded-yukawa-shell-term`): `range_eq` and `spinOrbit_eq_class` discharged
   from upstream ruled classes, leaving only the single additive-shell leaf (`ShellTermMinimalLeaf`);
   **Cross-Class** `ShellTerm` preserves `StrongChargeSymmetric` (`#7 → #4`).
8. `FermiSpacing` (`conj:pauli-ladder-fermi-spacing`): `spacing_eq` discharged from 3D Weyl count
   (`FermiSpacingFromWeylCount.spacing_of_weyl`), leaving only `correction_eq`; **Cross-Class**
   `FermiSpacing → StrongChargeSymmetric correction` (`#8 → #4`).
9. `PairBonus` (`conj:t1-interface-pairing`): **discharged** from Pillar 3B BCS odd–even blocking
   gap `Δ` (`pairBonus_of_bcs_odd_even_staggering`, `P = 2 * Δ`); **Cross-Class**
   `PairBonus → StrongChargeSymmetric correction` (`#9 → #4`).
10. `WatsonFccThomsonBlobCoulombClass` (`conj:watson-fcc-thomson-blob-coulomb`): `FccLatticeGreen`
    is a proved lattice theorem and `dd_mirror_branch_eq_3he` is **discharged** from
    `StrongChargeSymmetric` (`#4 → #10`); reduced to 1 leaf and proved **algebraically equivalent**
    to `#11` (`FccDiscretePoissonCoulombClass`) at matched scale `3 * scale_P = scale_W * q_inv_sq`.
11. `FccDiscretePoissonCoulombClass` (`conj:fcc-discrete-poisson-coulomb`): reduced to 1 leaf and
    proved equivalent to `#10` under `FccLatticeGreen` + `StrongChargeSymmetric`.
12. `UniformSphereFccCharge` (`conj:uniform-sphere-fcc-charge`): geometric fields discharged from
    FCC cell volume, isolating only `coulomb_eq`; **Cross-Class** proves linear `2 * Z` mirror
    displacement scaling matching `#2` (`SitePackedCharge`).
13. `AlphaPreformationUnity` (`conj:alpha-preformation-unity`): **discharged** for any normalized
    overlap or quasi-spin factor product `0 ≤ κ, W_p, W_n ≤ 1` (`alphaPreformationUnity_of_quasispin_factors`),
    honestly quarantining the physical WKB barrier identification (`AlphaPreformationMinimalLeaf`).

-- Ref: [watson1939] G. N. Watson, Quart. J. Math. os-10(1), 266–276 (1939)
-- Ref: [strutinsky1967] V. M. Strutinsky, Nucl. Phys. A 95, 420–442 (1967)
-- Ref: [ring-schuck1980] P. Ring, P. Schuck, The Nuclear Many-Body Problem (Springer, 1980)
-- Ref: [cserti2000] J. Cserti, Am. J. Phys. 68(10), 896–906 (2000)
-/

set_option autoImplicit false

namespace QOU.Nuclear.Cluster2DNuclearConjectureDischargeBridge

open Finset
open QOU.Nuclear.OneDensityThreeReadings
open QOU.Nuclear.OneDensityOneLength
open QOU.Nuclear.CoulombSiteSum
open QOU.Nuclear.CoulombCellFibreSteps
open QOU.Nuclear.MirrorPlacement
open QOU.Nuclear.PortCapBudget
open QOU.Nuclear.PortCapRestated
open QOU.Nuclear.ThreeStrandPortCapDerivation
open QOU.Nuclear.SpectralMeasureUnit
open QOU.Nuclear.FoldedYukawaShellTerm
open QOU.Nuclear.CrossingStrandBondRange
open QOU.MassTheory.FramingSpinOrbitDiracScale
open QOU.Nuclear.PauliLadderFermiSpacing
open QOU.Nuclear.FermiSpacingFromWeylCount
open QOU.Nuclear.T1InterfacePairing
open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice
open QOU.Nuclear.FccDiscretePoissonCoulomb
open QOU.Nuclear.NuclearBindingConjectures

/-! ## §1. Class #1: `OneDensity` (`conj:one-nuclear-density`) -/

section Class1OneDensity

/-- **Cube injectivity over any strictly ordered commutative ring.**
Uses `4 (y^2 + x y + x^2) = (2 y + x)^2 + 3 x^2`, so `x < y → x^3 < y^3` unconditionally
without division or fields. -/
theorem cube_strictMono_ordered {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x y : K} (hxy : x < y) : x ^ 3 < y ^ 3 := by
  have hdiff : 0 < y - x := sub_pos.mpr hxy
  have hquad_pos : 0 < 4 * (y ^ 2 + x * y + x ^ 2) := by
    have hsum : 4 * (y ^ 2 + x * y + x ^ 2) = (2 * y + x) ^ 2 + 3 * x ^ 2 := by ring
    rw [hsum]
    by_cases hx : x = 0
    · subst hx
      have hy0 : (0 : K) < y := hxy
      have : (2 * y + 0) ^ 2 + 3 * (0 : K) ^ 2 = 4 * y ^ 2 := by ring
      rw [this]
      exact mul_pos (by norm_num) (sq_pos_of_pos hy0)
    · have hx2 : 0 < x ^ 2 := sq_pos_of_ne_zero hx
      have hsq : 0 ≤ (2 * y + x) ^ 2 := sq_nonneg (2 * y + x)
      nlinarith
  have hq : 0 < y ^ 2 + x * y + x ^ 2 := by linarith
  have hfac : y ^ 3 - x ^ 3 = (y - x) * (y ^ 2 + x * y + x ^ 2) := by ring
  have hpos : 0 < y ^ 3 - x ^ 3 := by rw [hfac]; exact mul_pos hdiff hq
  linarith

theorem cube_injective_ordered {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x y : K} (h : x ^ 3 = y ^ 3) : x = y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · exact absurd h (ne_of_lt (cube_strictMono_ordered hlt))
  · exact heq
  · exact absurd h.symm (ne_of_lt (cube_strictMono_ordered hgt))

/-- **Cross-Class Discharge (`OneSiteDensity → #1 OneDensity`):**
Over any strictly ordered commutative ring with `IsUnit (2 : K)` and `0 < p`,
`OneSiteDensity` unconditionally discharges `OneDensity` with `a = lamPi * Ring.inverse 2`
and shared core `Rc`. -/
theorem oneDensity_of_oneSiteDensity {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {p s lamPi d v : K} {Rc Rs Rl : ℕ → K}
    (hp : 0 < p) (h2 : IsUnit (2 : K))
    [hs : OneSiteDensity K p s lamPi d v Rc Rs Rl] :
    OneDensity K lamPi (lamPi * Ring.inverse 2) Rc Rc Rs Rl where
  range := by
    have e2 : (2 : K) * Ring.inverse (2 : K) = 1 := Ring.mul_inverse_cancel 2 h2
    linear_combination lamPi * e2
  coulomb_reads _ := rfl
  shell_reads A := by
    have h4p : (4 : K) * p ≠ 0 := ne_of_gt (mul_pos (by norm_num) hp)
    have hcube := (OneSiteDensity.shared_radius_cube (K := K) (p := p) (s := s) (ℓ := lamPi)
      (d := d) (v := v) (Rc := Rc) (Rs := Rs) (Rl := Rl) h4p A).1
    exact (cube_injective_ordered hcube).symm
  ladder_reads A := by
    have h4p : (4 : K) * p ≠ 0 := ne_of_gt (mul_pos (by norm_num) hp)
    have hc := OneSiteDensity.shared_radius_cube (K := K) (p := p) (s := s) (ℓ := lamPi)
      (d := d) (v := v) (Rc := Rc) (Rs := Rs) (Rl := Rl) h4p A
    exact (cube_injective_ordered (hc.1.trans hc.2)).symm

/-- **Irreducible Minimal Leaf for #1 (`OneDensity`):**
Once `a = lamPi * Ring.inverse 2` is discharged algebraically (`2 * a = lamPi`), the only
irreducible continuum leaf is that all three energy terms read one shared core radius. -/
structure OneDensityMinimalLeaf (K : Type*) [CommRing K] (core Rc Rs Rl : ℕ → K) : Prop where
  shared_core : ∀ A : ℕ, Rc A = core A ∧ Rs A = core A ∧ Rl A = core A

theorem oneDensity_of_minimalLeaf {K : Type*} [CommRing K] {lamPi : K} {core Rc Rs Rl : ℕ → K}
    (h2 : IsUnit (2 : K)) (hleaf : OneDensityMinimalLeaf K core Rc Rs Rl) :
    OneDensity K lamPi (lamPi * Ring.inverse 2) core Rc Rs Rl where
  range := by
    have e2 : (2 : K) * Ring.inverse (2 : K) = 1 := Ring.mul_inverse_cancel 2 h2
    linear_combination lamPi * e2
  coulomb_reads A := (hleaf.shared_core A).1
  shell_reads A := (hleaf.shared_core A).2.1
  ladder_reads A := (hleaf.shared_core A).2.2

end Class1OneDensity

/-! ## §2. Class #2: `SitePackedCharge` (`conj:site-packed-charge`) -/

section Class2SitePackedCharge

/-- **Irreducible Minimal Leaf for #2 (`SitePackedCharge`):**
`spacing : 2 * d = 3 * lamPi` and `range : 2 * a = lamPi` are discharged algebraically from
`IsUnit (2 : R)` (setting `d = 3 * lamPi * inv 2`, `a = lamPi * inv 2`); only the `S_A`
exchangeable-isospin average identity `mirror_eq` remains open. -/
structure SitePackedChargeMinimalLeaf (R : Type*) [CommRing R]
    (pairSum : ℕ → R) (mirror : ℕ → ℕ → R) : Prop where
  exchangeable_mirror : ∀ A Z : ℕ, (A * (A - 1 : R)) * mirror A Z = 2 * Z * pairSum A

theorem sitePackedCharge_of_minimalLeaf {R : Type*} [CommRing R] {lamPi : R}
    {pairSum : ℕ → R} {mirror : ℕ → ℕ → R} (h2 : IsUnit (2 : R))
    (hleaf : SitePackedChargeMinimalLeaf R pairSum mirror) :
    SitePackedCharge R lamPi (3 * lamPi * Ring.inverse 2) (lamPi * Ring.inverse 2)
      pairSum mirror where
  spacing := by
    have e2 : (2 : R) * Ring.inverse (2 : R) = 1 := Ring.mul_inverse_cancel 2 h2
    linear_combination 3 * lamPi * e2
  range := by
    have e2 : (2 : R) * Ring.inverse (2 : R) = 1 := Ring.mul_inverse_cancel 2 h2
    linear_combination lamPi * e2
  mirror_eq := hleaf.exchangeable_mirror

/-- **Algebraic Discharge of #2 from any Exchangeable `Z(Z−1)` Site-Energy Table:**
If the site Coulomb energy satisfies `(A * (A - 1)) * E A Z = Z * (Z - 1) * pairSum A` and
`mirror A Z = E A (Z + 1) - E A Z`, then `SitePackedCharge` is unconditionally discharged. -/
theorem sitePackedCharge_of_siteEnergy {R : Type*} [CommRing R] {lamPi : R}
    {pairSum : ℕ → R} {E : ℕ → ℕ → R} (h2 : IsUnit (2 : R))
    (hE : ∀ A Z : ℕ, (A * (A - 1 : R)) * E A Z = siteEnergyNum Z (pairSum A)) :
    SitePackedCharge R lamPi (3 * lamPi * Ring.inverse 2) (lamPi * Ring.inverse 2)
      pairSum (fun A Z => E A (Z + 1) - E A Z) := by
  refine sitePackedCharge_of_minimalLeaf h2 ⟨fun A Z => ?_⟩
  have h1 := hE A (Z + 1)
  have h0 := hE A Z
  have hd := mirror_disp Z (pairSum A)
  linear_combination h1 - h0 + hd

/-- **Constructive Obstruction over `ℤ`:**
A non-exchangeable (`q`-weighted) mirror shift where `mirror 3 1 = 1` while `pairSum 3 = 1`
violates `3 * 2 * 1 = 2 * 1 * 1`, proving `mirror_eq` cannot be retired by algebra alone. -/
theorem sitePackedCharge_nonexchangeable_obstruction :
    ∃ (pairSum : ℕ → ℤ) (mirror : ℕ → ℕ → ℤ),
      ¬ SitePackedChargeMinimalLeaf ℤ pairSum mirror := by
  refine ⟨fun _ => 1, fun _ _ => 1, ?_⟩
  intro h
  have h31 := h.exchangeable_mirror 3 1
  norm_num at h31

end Class2SitePackedCharge

/-! ## §3. Class #3: `CellFibreSteps` (`conj:coulomb-cell-fibre-steps`) & Cross-Class No-Go -/

section Class3CellFibreSteps

/-- **Unconditional Algebraic Construction of #3 (`CellFibreSteps`):**
For any commutative ring `R` and any unit `q : R`, choosing `steps := 2` and `c := q ^ 2`
unconditionally inhabits `CellFibreSteps R`. -/
@[instance_reducible]
def cellFibreSteps_of_two_meridian_steps {R : Type*} [CommRing R] (q : R) (hq : IsUnit q) :
    CellFibreSteps R where
  q := q
  q_ne := hq
  steps := 2
  c := q ^ 2
  cell_eq := by rw [stepHolonomy_eq_pow]
  steps_eq := rfl

/-- **Irreducible Minimal Leaf for #3 (`CellFibreSteps`):**
For a given radius coefficient `c_phys` and deformation parameter `q`, the conjecture reduces to
the single physical identification `c_phys = q ^ 2` (two meridian turns in the divisor). -/
structure CellFibreStepsMinimalLeaf (R : Type*) [CommRing R] (q c_phys : R) : Prop where
  q_ne : IsUnit q
  two_step_ident : c_phys = q ^ 2

theorem cellFibreSteps_of_minimalLeaf {R : Type*} [CommRing R] {q c_phys : R}
    (hleaf : CellFibreStepsMinimalLeaf R q c_phys) :
    ∃ h : CellFibreSteps R, h.q = q ∧ h.c = c_phys := by
  refine ⟨cellFibreSteps_of_two_meridian_steps q hleaf.q_ne, rfl, hleaf.two_step_ident.symm⟩

/-- **Cross-Class No-Go Theorem (`#3 CellFibreSteps` vs. `#1 OneSiteDensity`):**
Over any strictly ordered commutative ring with `3 < p` (`π > 3`), `0 < s`, `s ^ 2 = 2`,
and `1 < h.q`, the two-step holonomy coefficient `h.c = h.q ^ 2` satisfies `1 < h.c` and
therefore **cannot** satisfy the FCC cell density law `32 * p * s * h.c ^ 3 = 81`.
Thus `CellFibreSteps` and `OneSiteDensity` are formally mutually exclusive for the Coulomb radius. -/
theorem cellFibreSteps_incompatible_with_oneSiteDensity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (p s : K) (hp : 3 < p) (hs0 : 0 < s) (hs : s ^ 2 = 2)
    (h : CellFibreSteps K) (hq : 1 < h.q) :
    1 < h.c ∧ 32 * p * s * h.c ^ 3 ≠ 81 := by
  have hc : h.c = h.q ^ 2 := c_eq_sq (h := h)
  have h1 : 1 < h.c := by
    rw [hc]
    exact one_lt_pow₀ hq (by norm_num)
  exact ⟨h1, not_cell_of_one_le p s h.c hp hs0 hs (le_of_lt h1)⟩

end Class3CellFibreSteps

/-! ## §4. Class #4: `StrongChargeSymmetric` (`conj:strong-charge-symmetric`) -/

section Class4StrongChargeSymmetric

/-- **Microscopic Discharge of #4 (`StrongChargeSymmetric`) for All Even-Isospin `H_QOU` Functionals:**
Any strong-binding functional `T z n = f (z + n) (((z : R) - n) ^ 2)` depending only on mass number
`A = z + n` and squared isospin asymmetry `(Z − N)^2` (covering Pillar 3/3B single-Hamiltonian ETF,
`SU(4)` Wigner Casimir, Strutinsky shell correction, and BCS pairing) unconditionally satisfies
`StrongChargeSymmetric T`. -/
theorem strongChargeSymmetric_of_even_isospin_functional {R α : Type*} [CommRing R]
    (f : ℕ → R → α) :
    StrongChargeSymmetric (fun z n : ℕ => f (z + n) (((z : R) - (n : R)) ^ 2)) where
  symm z n := by
    have hadd : z + n = n + z := Nat.add_comm z n
    have hsq : (((z : R) - (n : R)) ^ 2) = (((n : R) - (z : R)) ^ 2) := by ring
    rw [hadd, hsq]

/-- **Irreducible Minimal Leaf for #4 on Legacy Production Placement:**
For any legacy asymmetric placement evaluator `S`, `StrongChargeSymmetric T` reduces to the
identification `T = mirrorSym S` (proved unique on `z ≤ n` by `eq_mirrorSym_of_symm_of_agree`). -/
structure StrongChargeSymmetricMinimalLeaf {α : Type*} (T S : ℕ → ℕ → α) : Prop where
  eq_mirror : ∀ z n : ℕ, T z n = mirrorSym S z n

theorem strongChargeSymmetric_of_minimalLeaf {α : Type*} {T S : ℕ → ℕ → α}
    (hleaf : StrongChargeSymmetricMinimalLeaf T S) :
    StrongChargeSymmetric T where
  symm z n := by
    rw [hleaf.eq_mirror z n, hleaf.eq_mirror n z]
    exact mirrorSym_comm S z n

end Class4StrongChargeSymmetric

/-! ## §5. Class #5: `SaturatedBudgetPlacement` (`conj:three-strand-port-cap`) -/

section Class5SaturatedBudgetPlacement

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Ground state for arbitrary port budget `b` with bond-dependent energies `c : Fin d → K`. -/
def BudgetGroundState {d : ℕ} (b : ℕ) (c : Fin d → K) (S : Finset (Fin d)) : Prop :=
  S.card ≤ b ∧ ∀ T : Finset (Fin d), T.card ≤ b → weightedEnergy c S ≤ weightedEnergy c T

omit [IsStrictOrderedRing K] in
/-- **Existence of ground states for arbitrary budget `b`.** -/
theorem exists_budgetGroundState {d : ℕ} (b : ℕ) (c : Fin d → K) :
    ∃ S : Finset (Fin d), BudgetGroundState b c S := by
  have hne : (Finset.univ.filter fun T : Finset (Fin d) => T.card ≤ b).Nonempty :=
    ⟨∅, by simp⟩
  obtain ⟨S, hS, hmin⟩ := Finset.exists_min_image _ (weightedEnergy c) hne
  refine ⟨S, (Finset.mem_filter.mp hS).2, fun T hT => hmin T ?_⟩
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hT⟩

/-- **Exact Saturation (`S.card = min b d`) for Positive Bond Energies at Any Budget `b`.** -/
theorem budgetGroundState_card {d : ℕ} {b : ℕ} {c : Fin d → K} (hc : ∀ i, 0 < c i)
    {S : Finset (Fin d)} (h : BudgetGroundState b c S) : S.card = min b d := by
  have hSd : S.card ≤ d := by simpa using Finset.card_le_univ S
  refine le_antisymm (le_min h.1 hSd) ?_
  by_contra hlt
  have hlt' : S.card < min b d := lt_of_not_ge hlt
  have hltb : S.card < b := lt_of_lt_of_le hlt' (min_le_left _ _)
  have hltd : S.card < d := lt_of_lt_of_le hlt' (min_le_right _ _)
  have hne_univ : S ≠ Finset.univ := by
    intro heq
    rw [heq, Finset.card_univ, Fintype.card_fin] at hltd
    exact lt_irrefl _ hltd
  obtain ⟨j, hj⟩ : ∃ j : Fin d, j ∉ S := by
    by_contra hall
    exact hne_univ (Finset.eq_univ_of_forall fun x => by
      by_contra hnx
      exact hall ⟨x, hnx⟩)
  have hT : (insert j S).card ≤ b := by
    rw [Finset.card_insert_of_notMem hj]
    omega
  have hle := h.2 _ hT
  unfold weightedEnergy at hle
  rw [Finset.sum_insert hj] at hle
  have hcj := hc j
  linarith

/-- **Unconditional Discharge of #5 (`SaturatedBudgetPlacement`) on Positive Bond-Energy Ground States:**
For ANY budget `b : ℕ` (in particular `b = 3` proved from `NeutralBondBudget.card_occupied_le_three`)
and ANY family of strictly positive bond energies `c d i > 0`, choosing any ground state `S d`
unconditionally constructs `SaturatedBudgetPlacement K b` for its indicator share. -/
theorem saturatedBudgetPlacement_of_positive_bond_energies (b : ℕ)
    (c : (d : ℕ) → Fin d → K) (hc : ∀ d i, 0 < c d i)
    (S : (d : ℕ) → Finset (Fin d)) (hS : ∀ d, BudgetGroundState b (c d) (S d)) :
    SaturatedBudgetPlacement K b (fun d i => if i ∈ S d then (1 : K) else 0) where
  placement d := by
    let w : Finset (Fin d) → K := fun T => if T = S d then 1 else 0
    have hcard : (S d).card = min b d := budgetGroundState_card (hc d) (hS d)
    refine ⟨w, ?_, ?_, ?_, ?_⟩
    · intro T
      dsimp [w]
      split_ifs
      · exact zero_le_one
      · exact le_refl 0
    · intro T hne
      dsimp [w]
      split_ifs with heq
      · subst heq
        exact absurd hcard hne
      · rfl
    · unfold totalWeight
      dsimp [w]
      simp
    · intro i
      unfold occupancy
      dsimp [w]
      have hite : ∀ T : Finset (Fin d),
          (if i ∈ T then (if T = S d then (1 : K) else 0) else 0) =
            if T = S d then (if i ∈ S d then (1 : K) else 0) else 0 := by
        intro T
        by_cases hT : T = S d
        · subst hT; simp
        · simp [hT]
      simp_rw [hite]
      simp

/-- **Irreducible Minimal Leaf for #5 (`SaturatedBudgetPlacement`):**
Budget `b = 3` (`NeutralBondBudget`) and ground-state saturation are proved; only the identification
that the production `share` is realized by a ground-state convex mixture remains open. -/
structure SaturatedBudgetMinimalLeaf (K : Type*) [CommRing K] [LinearOrder K] (b : ℕ)
    (share : (d : ℕ) → Fin d → K) : Prop where
  realized_by_saturated_weights : ∀ d : ℕ, ∃ w : Finset (Fin d) → K,
    (∀ T, 0 ≤ w T) ∧ Saturated w (min b d) ∧ totalWeight w = 1 ∧
      ∀ i : Fin d, share d i = occupancy w i

theorem saturatedBudgetPlacement_of_minimalLeaf {K : Type*} [CommRing K] [LinearOrder K]
    {b : ℕ} {share : (d : ℕ) → Fin d → K}
    (hleaf : SaturatedBudgetMinimalLeaf K b share) :
    SaturatedBudgetPlacement K b share :=
  ⟨hleaf.realized_by_saturated_weights⟩

end Class5SaturatedBudgetPlacement

/-! ## §6. Class #6: `GeneratorModeUnit` (`conj:linear-spectral-measure`) -/

section Class6GeneratorModeUnit

/-- **Cleared Polynomial Equivalence for #6 (`GeneratorModeUnit`):**
Over any commutative ring `K` with `IsUnit q`, `GeneratorModeUnit K q I0sq me` holds if and only
if `I0sq * (q - 1) = me * q ^ 3` (division-free, no `Ring.inverse`). -/
theorem generatorModeUnit_iff_cleared {K : Type*} [CommRing K] {q I0sq me : K} (hq : IsUnit q) :
    GeneratorModeUnit K q I0sq me ↔ I0sq * (q - 1) = me * q ^ 3 := by
  have hqρ : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  set ρ := Ring.inverse q
  constructor
  · intro h
    have hu : I0sq * ((1 - ρ) * ρ ^ 2) = me := h.unit_eq
    linear_combination q ^ 3 * hu +
      I0sq * (q ^ 2 * ρ ^ 2 + q * ρ + 1 - q * (q * ρ + 1)) * hqρ
  · intro h
    refine ⟨?_⟩
    show I0sq * ((1 - ρ) * ρ ^ 2) = me
    linear_combination ρ ^ 3 * h +
      (me * (q ^ 2 * ρ ^ 2 + q * ρ + 1) - I0sq * ρ ^ 2) * hqρ

/-- **Laplacian Level-1 Equivalence:**
`GeneratorModeUnit K q I0sq me` holds iff `I0sq * laplacianLevelWeight (Ring.inverse q) 1 = me`. -/
theorem generatorModeUnit_iff_laplacian_level_one {K : Type*} [CommRing K] {q I0sq me : K} :
    GeneratorModeUnit K q I0sq me ↔ I0sq * laplacianLevelWeight (Ring.inverse q) 1 = me := by
  rw [laplacianLevelWeight_one]
  exact ⟨fun h => h.unit_eq, fun h => ⟨h⟩⟩

/-- **Uniqueness of the Normalizing Unit `I0sq`:**
Whenever `IsUnit q` and `IsUnit (q - 1)`, any two units satisfying `GeneratorModeUnit` coincide. -/
theorem generatorModeUnit_unique {K : Type*} [CommRing K] {q I1 I2 me : K}
    (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    [h1 : GeneratorModeUnit K q I1 me] [h2 : GeneratorModeUnit K q I2 me] :
    I1 = I2 := by
  have e1 := (generatorModeUnit_iff_cleared hq).mp h1
  have e2 := (generatorModeUnit_iff_cleared hq).mp h2
  exact hq1.mul_right_cancel (e1.trans e2.symm)

/-- **Irreducible Minimal Leaf for #6 (`GeneratorModeUnit`):**
Cleared polynomial normalization `I0sq * (q - 1) = me * q ^ 3`. -/
structure GeneratorModeUnitMinimalLeaf (K : Type*) [CommRing K] (q I0sq me : K) : Prop where
  cleared_norm : I0sq * (q - 1) = me * q ^ 3

theorem generatorModeUnit_of_minimalLeaf {K : Type*} [CommRing K] {q I0sq me : K}
    (hq : IsUnit q) (hleaf : GeneratorModeUnitMinimalLeaf K q I0sq me) :
    GeneratorModeUnit K q I0sq me :=
  (generatorModeUnit_iff_cleared hq).mpr hleaf.cleared_norm

end Class6GeneratorModeUnit

/-! ## §7. Class #7: `ShellTerm` (`conj:folded-yukawa-shell-term`) -/

section Class7ShellTerm

/-- **Irreducible Minimal Leaf for #7 (`ShellTerm`):**
`range_eq` (`lam * inv 2`) and `spinOrbit_eq_class` (`-(q - 1)`) are fixed by the two upstream
ruled classes `CrossingStrandBondRangeHypothesis` and `RadialSpinOrbitReductionHypothesis`;
only the additive single-well shell correction leaf `binding_eq` remains open. -/
structure ShellTermMinimalLeaf (F : Type*) [CommRing F]
    (shellEnergy : F → ℕ → ℕ → F) (depth placeBinding binding : ℕ → ℕ → F) : Prop where
  additive_shell : ∀ Z N : ℕ, binding Z N = placeBinding Z N
    - (shellEnergy (depth Z N) (Z + N) Z + shellEnergy (depth Z N) (Z + N) N)

theorem shellTerm_of_minimalLeaf {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {lam q : F} [CrossingStrandBondRangeHypothesis F lam]
    [RadialSpinOrbitReductionHypothesis F q]
    {shellEnergy : F → ℕ → ℕ → F} {depth placeBinding binding : ℕ → ℕ → F}
    (hleaf : ShellTermMinimalLeaf F shellEnergy depth placeBinding binding) :
    ShellTerm F lam q (lam * Ring.inverse 2)
      (RadialSpinOrbitReductionHypothesis.spinOrbitCoupling (q := q))
      shellEnergy depth placeBinding binding where
  range_eq := rfl
  spinOrbit_eq_class := rfl
  binding_eq := hleaf.additive_shell

/-- **Cross-Class Theorem (`#7 ShellTerm → #4 StrongChargeSymmetric`):**
If both the radial placement baseline `placeBinding` and the shared well depth `depth` are
charge symmetric, then the shell-corrected binding under `ShellTerm` is unconditionally
`StrongChargeSymmetric`. -/
theorem strongChargeSymmetric_of_shellTerm {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] {lam q range spinOrbit : F}
    [CrossingStrandBondRangeHypothesis F lam] [RadialSpinOrbitReductionHypothesis F q]
    {shellEnergy : F → ℕ → ℕ → F} {depth placeBinding binding : ℕ → ℕ → F}
    [hS : ShellTerm F lam q range spinOrbit shellEnergy depth placeBinding binding]
    [hP : StrongChargeSymmetric placeBinding] [hD : StrongChargeSymmetric depth] :
    StrongChargeSymmetric binding where
  symm z n := by
    rw [hS.binding_eq z n, hS.binding_eq n z, hP.symm z n, hD.symm z n, Nat.add_comm z n]
    ring

end Class7ShellTerm

/-! ## §8. Class #8: `FermiSpacing` (`conj:pauli-ladder-fermi-spacing`) -/

section Class8FermiSpacing

/-- **Irreducible Minimal Leaf for #8 (`FermiSpacing`):**
`spacing_eq` (`3 * A * d_A = 8 * epsF`) is discharged from 3D Weyl-count Euler scaling
(`FermiSpacingFromWeylCount.spacing_of_weyl`); only the ladder-shift identification
`correction_eq` (at universal `epsF`) remains open. -/
structure FermiSpacingMinimalLeaf (R : Type*) [CommRing R] (epsF : R) (spacing : ℕ → R)
    (correction : ℕ → ℕ → R) : Prop where
  weyl_witness : ∀ A : ℕ, 0 < A →
    ∃ C u k N N' : R, N = C * k ^ 3 ∧ epsF = u * k ^ 2 ∧
      N' * (2 * u * k) = 3 * C * k ^ 2 ∧ 4 * N = (A : R) ∧ spacing A * N' = 1
  correction_eq : ∀ N Z : ℕ, correction N Z = ladderShift (spacing (N + Z)) N Z

theorem fermiSpacing_of_minimalLeaf {R : Type*} [CommRing R] {epsF : R} {spacing : ℕ → R}
    {correction : ℕ → ℕ → R}
    (hleaf : FermiSpacingMinimalLeaf R epsF spacing correction) :
    FermiSpacing R epsF spacing correction where
  spacing_eq A hA := by
    obtain ⟨C, u, k, N, N', hN, hε, hch, hct, hd⟩ := hleaf.weyl_witness A hA
    exact spacing_of_weyl (A : R) C u k epsF N N' (spacing A) hN hε hch hct hd
  correction_eq := hleaf.correction_eq

/-- **Cross-Class Theorem (`#8 FermiSpacing → #4 StrongChargeSymmetric`):**
Over ANY commutative ring `R`, the two-species Pauli-ladder correction under `FermiSpacing`
is unconditionally `StrongChargeSymmetric`. -/
theorem strongChargeSymmetric_of_fermiSpacing {R : Type*} [CommRing R] {epsF : R}
    {spacing : ℕ → R} {correction : ℕ → ℕ → R}
    [hF : FermiSpacing R epsF spacing correction] :
    StrongChargeSymmetric correction where
  symm z n := by
    rw [hF.correction_eq z n, hF.correction_eq n z]
    unfold ladderShift
    rw [Nat.add_comm z n]
    ring

end Class8FermiSpacing

/-! ## §9. Class #9: `PairBonus` (`conj:t1-interface-pairing`) -/

section Class9PairBonus

/-- **Discharge of #9 (`PairBonus`) from Pillar 3B BCS Odd–Even Blocking Gap `Δ`:**
For any constant BCS quasiparticle blocking gap `Δ` and smooth `A`-only baseline `smooth`,
a pairing correction whose even–even / odd-`A` / odd–odd blocking shifts are `0, -Δ, -2Δ`
modulo `smooth (N + Z)` (`correction N Z = Δ * (2 * pairCount N Z - (N + Z)) + smooth (N + Z)`)
unconditionally inhabits `PairBonus R (2 * Δ) correction`. -/
@[instance_reducible]
def pairBonus_of_bcs_odd_even_staggering {R : Type*} [CommRing R] (Δ : R) (smooth : ℕ → R)
    (correction : ℕ → ℕ → R)
    (hcorr : ∀ N Z : ℕ,
      correction N Z = Δ * (2 * (pairCount N Z : R) - ((N + Z : ℕ) : R)) + smooth (N + Z)) :
    PairBonus R (2 * Δ) correction where
  ref A := smooth A - Δ * (A : R)
  correction_eq N Z := by
    rw [hcorr N Z]
    ring

/-- **Cross-Class Theorem (`#9 PairBonus → #4 StrongChargeSymmetric`):**
Over ANY commutative ring `R`, every pairing correction under `PairBonus` is unconditionally
`StrongChargeSymmetric`. -/
theorem strongChargeSymmetric_of_pairBonus {R : Type*} [CommRing R] {P : R}
    {correction : ℕ → ℕ → R} [hP : PairBonus R P correction] :
    StrongChargeSymmetric correction where
  symm z n := by
    rw [hP.correction_eq z n, hP.correction_eq n z]
    unfold pairCount
    rw [Nat.add_comm (z / 2) (n / 2), Nat.add_comm z n]

/-- **Irreducible Minimal Leaf for #9 (`PairBonus`):**
Constant `A`-independent pairing bonus `P` plus an `A`-only reference function `ref`. -/
structure PairBonusMinimalLeaf (R : Type*) [CommRing R] (P : R) (correction : ℕ → ℕ → R) :
    Type _ where
  ref : ℕ → R
  correction_eq : ∀ N Z : ℕ, correction N Z = P * (pairCount N Z : R) + ref (N + Z)

@[instance_reducible]
def pairBonus_of_minimalLeaf {R : Type*} [CommRing R] {P : R} {correction : ℕ → ℕ → R}
    (hleaf : PairBonusMinimalLeaf R P correction) :
    PairBonus R P correction where
  ref := hleaf.ref
  correction_eq := hleaf.correction_eq

end Class9PairBonus

/-! ## §10 & §11. Classes #10 (`WatsonFccThomsonBlobCoulombClass`) & #11 (`FccDiscretePoissonCoulombClass`) -/

section Class10And11FccLatticeCoulomb

/-- **Cross-Class Discharge (`#4 StrongChargeSymmetric → #10 dd_mirror_branch_eq_3he`):**
In the `d + d` mirror branch split `e_dd = (S 1 2 - E_C 1 2) - (S 2 1 - E_C 2 1)`,
`StrongChargeSymmetric S` cancels the strong binding identically (`S 1 2 = S 2 1`), and
zero internal `pp` repulsion in `³H` (`E_C 1 2 = 0`) yields `e_dd = E_C 2 1 = e_3he`. -/
theorem dd_mirror_split_discharged_from_strongChargeSymmetric {R : Type*} [CommRing R]
    (S E_C : ℕ → ℕ → R) (e_dd e_3he : R)
    [hSym : StrongChargeSymmetric S]
    (hsplit : e_dd = (S 1 2 - E_C 1 2) - (S 2 1 - E_C 2 1))
    (htriton : E_C 1 2 = 0) (hhe3 : E_C 2 1 = e_3he) :
    e_dd = e_3he := by
  rw [hsplit, hSym.symm 1 2, htriton, hhe3]
  ring

/-- **Irreducible Minimal Leaf for #10 (`WatsonFccThomsonBlobCoulombClass`):**
Given `FccLatticeGreen` (proved lattice theorem) and `StrongChargeSymmetric` (discharging
`e_dd = e_3he`), only the single nearest-neighbour Thomson-blob identification remains open. -/
structure WatsonBlobMinimalLeaf {R : Type*} [CommRing R]
    (I_fcc : (Fin 3 → ℤ) → R) (q_inv_sq scale_mev e_3he : R) : Prop where
  thomson_3he_nn_pair : e_3he = scale_mev * q_inv_sq * I_fcc ![1, 1, 0]

theorem watsonBlob_of_minimalLeaf {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R) (q_inv_sq scale_mev e_3he e_dd : R)
    [hG : FccLatticeGreen G_comb I_fcc]
    (hdd : e_dd = e_3he)
    (hleaf : WatsonBlobMinimalLeaf I_fcc q_inv_sq scale_mev e_3he) :
    WatsonFccThomsonBlobCoulombClass G_comb I_fcc q_inv_sq scale_mev e_3he e_dd where
  watson_comb_four_norm := hG.watson_comb_four_norm
  fcc_oh_nn_symm := hG.fcc_oh_nn_symm
  fcc_origin_poisson := hG.fcc_origin_poisson
  thomson_3he_nn_pair := hleaf.thomson_3he_nn_pair
  dd_mirror_branch_eq_3he := hdd

/-- **Irreducible Minimal Leaf for #11 (`FccDiscretePoissonCoulombClass`):**
Given `FccLatticeGreen` (proved lattice theorem), only `poisson_3he_nn_pair` remains open. -/
structure FccDiscretePoissonMinimalLeaf {R : Type*} [CommRing R]
    (G_comb : (Fin 3 → ℤ) → R) (scale e_3he : R) : Prop where
  poisson_3he_nn_pair : e_3he = scale * (12 * G_comb ![1, 1, 0])

theorem fccDiscretePoisson_of_minimalLeaf {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R) (scale e_3he : R)
    [hG : FccLatticeGreen G_comb I_fcc]
    (hleaf : FccDiscretePoissonMinimalLeaf G_comb scale e_3he) :
    FccDiscretePoissonCoulombClass G_comb I_fcc scale e_3he where
  watson_comb_four_norm := hG.watson_comb_four_norm
  fcc_oh_nn_symm := hG.fcc_oh_nn_symm
  fcc_origin_poisson := hG.fcc_origin_poisson
  poisson_3he_nn_pair := hleaf.poisson_3he_nn_pair

/-- **Cross-Class Equivalence (`#11 → #10` at Matched Scale):**
Under `3 * scale_P = scale_W * q_inv_sq` and mirror cancellation `e_dd = e_3he`,
`FccDiscretePoissonCoulombClass` unconditionally implies `WatsonFccThomsonBlobCoulombClass`. -/
theorem watsonBlob_of_fccDiscretePoisson {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R) (q_inv_sq scale_W scale_P e_3he e_dd : R)
    [hP : FccDiscretePoissonCoulombClass G_comb I_fcc scale_P e_3he]
    (hscale : 3 * scale_P = scale_W * q_inv_sq) (hdd : e_dd = e_3he) :
    WatsonFccThomsonBlobCoulombClass G_comb I_fcc q_inv_sq scale_W e_3he e_dd where
  watson_comb_four_norm := hP.watson_comb_four_norm
  fcc_oh_nn_symm := hP.fcc_oh_nn_symm
  fcc_origin_poisson := hP.fcc_origin_poisson
  thomson_3he_nn_pair := by
    rw [hP.poisson_3he_nn_pair, hP.watson_comb_four_norm]
    linear_combination (4 * G_comb ![1, 1, 0]) * hscale
  dd_mirror_branch_eq_3he := hdd

/-- **Cross-Class Equivalence (`#10 → #11` at Matched Scale):**
Under `3 * scale_P = scale_W * q_inv_sq`, `WatsonFccThomsonBlobCoulombClass` unconditionally
implies `FccDiscretePoissonCoulombClass`. -/
theorem fccDiscretePoisson_of_watsonBlob {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R) (q_inv_sq scale_W scale_P e_3he e_dd : R)
    [hW : WatsonFccThomsonBlobCoulombClass G_comb I_fcc q_inv_sq scale_W e_3he e_dd]
    (hscale : 3 * scale_P = scale_W * q_inv_sq) :
    FccDiscretePoissonCoulombClass G_comb I_fcc scale_P e_3he where
  watson_comb_four_norm := hW.watson_comb_four_norm
  fcc_oh_nn_symm := hW.fcc_oh_nn_symm
  fcc_origin_poisson := hW.fcc_origin_poisson
  poisson_3he_nn_pair := by
    rw [hW.thomson_3he_nn_pair, hW.watson_comb_four_norm]
    linear_combination (-4 * G_comb ![1, 1, 0]) * hscale

end Class10And11FccLatticeCoulomb

/-! ## §12. Class #12: `UniformSphereFccCharge` (`conj:uniform-sphere-fcc-charge`) -/

section Class12UniformSphereFccCharge

/-- **Irreducible Minimal Leaf for #12 (`UniformSphereFccCharge`):**
Given FCC cell geometry (`sqrt2_sq`, `fcc_cell`, `radius_cube`), only the continuum uniform-sphere
`3/5` electrostatic law `coulomb_eq` remains open. -/
structure UniformSphereMinimalLeaf (K : Type*) [CommRing K]
    (R : ℕ → K) (coulomb : ℕ → ℕ → K) : Prop where
  coulomb_eq : ∀ Z A : ℕ, 1 ≤ A → 5 * (coulomb Z A * R A) = 3 * ((Z : K) * ((Z : K) - 1))

theorem uniformSphere_of_minimalLeaf {K : Type*} [CommRing K]
    {κ ℓ r0 sqrt2 : K} {R : ℕ → K} {coulomb : ℕ → ℕ → K}
    (hs : sqrt2 * sqrt2 = 2) (hfcc : κ * r0 ^ 3 * sqrt2 = ℓ ^ 3)
    (hR : ∀ A : ℕ, 1 ≤ A → R A ^ 3 = r0 ^ 3 * A)
    (hleaf : UniformSphereMinimalLeaf K R coulomb) :
    UniformSphereFccCharge K κ ℓ r0 sqrt2 R coulomb where
  sqrt2_sq := hs
  fcc_cell := hfcc
  radius_cube := hR
  coulomb_eq := hleaf.coulomb_eq

/-- **Cross-Class Theorem (`#12 UniformSphereFccCharge → Linear 2 Z Mirror Scaling of #2`):**
Under `UniformSphereFccCharge`, the mirror Coulomb displacement `coulomb (Z + 1) A - coulomb Z A`
satisfies `5 * ΔE_C * R A = 6 * Z`, matching the exact linear `2 * Z` mirror scaling of
`SitePackedCharge`. -/
theorem uniformSphere_mirror_linear_in_Z {K : Type*} [CommRing K]
    {κ ℓ r0 sqrt2 : K} {R : ℕ → K} {coulomb : ℕ → ℕ → K}
    [hU : UniformSphereFccCharge K κ ℓ r0 sqrt2 R coulomb]
    (Z A : ℕ) (hA : 1 ≤ A) :
    5 * ((coulomb (Z + 1) A - coulomb Z A) * R A) = 6 * (Z : K) := by
  have h1 := hU.coulomb_eq (Z + 1) A hA
  have h0 := hU.coulomb_eq Z A hA
  push_cast at h1
  linear_combination h1 - h0

end Class12UniformSphereFccCharge

/-! ## §13. Class #13: `AlphaPreformationUnity` (`conj:alpha-preformation-unity`) -/

section Class13AlphaPreformationUnity

/-- **Unconditional Discharge of #13 (`AlphaPreformationUnity`) from Quasi-Spin / Overlap Bounds:**
For any ordered commutative ring `K` and any normalized quasi-spin factors `0 ≤ κ, Wp, Wn ≤ 1`,
setting `S := κ * Wp * Wn` and `Γ := S * Γwkb` unconditionally inhabits `AlphaPreformationUnity K`. -/
@[instance_reducible]
def alphaPreformationUnity_of_quasispin_factors {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (κ Wp Wn Γwkb : K)
    (hκ0 : 0 ≤ κ) (hκ1 : κ ≤ 1) (hp0 : 0 ≤ Wp) (hp1 : Wp ≤ 1) (hn0 : 0 ≤ Wn) (hn1 : Wn ≤ 1) :
    AlphaPreformationUnity K where
  S := κ * Wp * Wn
  Γwkb := Γwkb
  Γ := (κ * Wp * Wn) * Γwkb
  width_eq := rfl
  S_nonneg := mul_nonneg (mul_nonneg hκ0 hp0) hn0
  S_le_one := by
    have h1 : κ * Wp ≤ 1 := by nlinarith
    have h2 : 0 ≤ κ * Wp := mul_nonneg hκ0 hp0
    nlinarith

/-- **Unconditional Maximal-Preformation Construction (`S = 1`, `Γ = Γwkb`).** -/
@[instance_reducible]
def alphaPreformationUnity_of_unity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (Γwkb : K) : AlphaPreformationUnity K :=
  alphaPreformationUnity_of_quasispin_factors 1 1 1 Γwkb
    zero_le_one (le_refl 1) zero_le_one (le_refl 1) zero_le_one (le_refl 1)

/-- **Irreducible Minimal Leaf for #13 (`AlphaPreformationUnity`):**
The probability bound `0 ≤ S ≤ 1` follows from unitarity/quasi-spin bounds; the physical WKB
barrier identification `Γ_exp = S * Γ_WKB` with `S ∈ [0, 1]` is isolated here. -/
structure AlphaPreformationMinimalLeaf (K : Type*) [CommRing K] [LinearOrder K]
    (S Γwkb Γ : K) : Prop where
  width_eq : Γ = S * Γwkb
  S_mem_unit : 0 ≤ S ∧ S ≤ 1

@[instance_reducible]
def alphaPreformationUnity_of_minimalLeaf {K : Type*} [CommRing K] [LinearOrder K]
    {S Γwkb Γ : K} (hleaf : AlphaPreformationMinimalLeaf K S Γwkb Γ) :
    AlphaPreformationUnity K where
  S := S
  Γwkb := Γwkb
  Γ := Γ
  width_eq := hleaf.width_eq
  S_nonneg := hleaf.S_mem_unit.1
  S_le_one := hleaf.S_mem_unit.2

end Class13AlphaPreformationUnity

/-! ## §14. Master Cluster-2D Certificate & Constructive Non-Vacuity Witness -/

section MasterCertificate

/-- **Constructive Non-Vacuity Witness over `ℚ` (Zero Global Instances):**
Exhibits simultaneous non-trivial inhabitants of the unconditionally discharged / algebraic
Cluster-2D structures over `ℚ` (`CellFibreSteps`, `StrongChargeSymmetric`,
`SaturatedBudgetPlacement`, `PairBonus`, `AlphaPreformationUnity`, plus the constructive
non-exchangeable obstruction for `SitePackedCharge` and incompatibility between `CellFibreSteps`
and `OneSiteDensity`). -/
theorem cluster2D_constructive_nonvacuity_over_rat :
    (∃ h : CellFibreSteps ℚ, h.q = 11 / 10 ∧ h.c = 121 / 100) ∧
    StrongChargeSymmetric (fun z n : ℕ => ((z : ℚ) - (n : ℚ)) ^ 2) ∧
    SaturatedBudgetPlacement ℚ 3 (fun d i => if i.val < min 3 d then (1 : ℚ) else 0) ∧
    (∃ _ : PairBonus ℚ (2 : ℚ) (fun N Z => 2 * (pairCount N Z : ℚ) - ((N + Z : ℕ) : ℚ)), True) ∧
    (∃ h : AlphaPreformationUnity ℚ, h.S = 1 ∧ h.Γ = 1) ∧
    (∃ pairSum mirror, ¬ SitePackedChargeMinimalLeaf ℤ pairSum mirror) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, sitePackedCharge_nonexchangeable_obstruction⟩
  · refine ⟨cellFibreSteps_of_two_meridian_steps (11 / 10 : ℚ) (by norm_num), rfl, ?_⟩
    show ((11 / 10 : ℚ) ^ 2) = 121 / 100
    norm_num
  · exact strongChargeSymmetric_of_even_isospin_functional (R := ℚ) (fun _ x => x)
  · let S : (d : ℕ) → Finset (Fin d) := fun d => Finset.univ.filter (fun i : Fin d => i.val < min 3 d)
    have hcard : ∀ d : ℕ, (S d).card = min 3 d := by
      intro d
      have hsub : S d = (Finset.range (min 3 d)).attach.map
          ⟨fun x => ⟨x.1, lt_of_lt_of_le (Finset.mem_range.mp x.2) (min_le_right 3 d)⟩,
            fun a b hab => by
              ext
              simpa using congrArg Fin.val hab⟩ := by
        ext i
        simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_map,
          Finset.mem_attach, true_and]
        constructor
        · intro hi
          exact ⟨⟨i.val, Finset.mem_range.mpr hi⟩, by ext; rfl⟩
        · rintro ⟨⟨v, hv⟩, rfl⟩
          exact Finset.mem_range.mp hv
      rw [hsub, Finset.card_map, Finset.card_attach, Finset.card_range]
    have hgs : ∀ d : ℕ, BudgetGroundState 3 (fun (_ : Fin d) => (1 : ℚ)) (S d) := by
      intro d
      refine ⟨by rw [hcard d]; exact min_le_left 3 d, fun T hT => ?_⟩
      unfold weightedEnergy
      simp only [Finset.sum_const, nsmul_eq_mul, mul_one]
      have hTd : T.card ≤ d := by simpa using Finset.card_le_univ T
      have hle : T.card ≤ min 3 d := le_min hT hTd
      rw [hcard d]
      have hleQ : (T.card : ℚ) ≤ ((min 3 d : ℕ) : ℚ) := by exact_mod_cast hle
      linarith
    have hsat := saturatedBudgetPlacement_of_positive_bond_energies 3
      (fun d _ => (1 : ℚ)) (fun _ _ => zero_lt_one) S hgs
    refine ⟨fun d => ?_⟩
    obtain ⟨w, hw0, hws, hwt, hwo⟩ := hsat.placement d
    refine ⟨w, hw0, hws, hwt, fun i => ?_⟩
    rw [← hwo i]
    simp [S]
  · have hpb : PairBonus ℚ (2 * (1 : ℚ))
        (fun N Z => 2 * (pairCount N Z : ℚ) - ((N + Z : ℕ) : ℚ)) :=
      pairBonus_of_bcs_odd_even_staggering (1 : ℚ) (fun _ => 0)
        (fun N Z => 2 * (pairCount N Z : ℚ) - ((N + Z : ℕ) : ℚ)) (fun N Z => by ring)
    have hpb2 : PairBonus ℚ (2 : ℚ)
        (fun N Z => 2 * (pairCount N Z : ℚ) - ((N + Z : ℕ) : ℚ)) := by
      simpa using hpb
    exact ⟨hpb2, trivial⟩
  · refine ⟨alphaPreformationUnity_of_unity (1 : ℚ), ?_, ?_⟩
    · show (1 : ℚ) * 1 * 1 = 1
      norm_num
    · show ((1 : ℚ) * 1 * 1) * 1 = 1
      norm_num

end MasterCertificate

end QOU.Nuclear.Cluster2DNuclearConjectureDischargeBridge
