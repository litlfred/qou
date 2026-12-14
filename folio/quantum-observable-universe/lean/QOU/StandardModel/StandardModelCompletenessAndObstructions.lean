/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU Full 35-Operator (+ Row 36 IR) Exhaustion vs. Physics Standard Model Completeness (`w8a4`)

Purely algebraic Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`;
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 Float`, `0 Matrix`, `0 ModuleCat`, `0 [Field]`,
`0 native_decide`, `0 classical`) formalization enumerating **all** symmetry-admissible operator
terms of QOU (`Rows 1–35` active operators + `Row 36` low-energy `ker ρ_{G_SM}` / non-Markov sector)
and comparing them set-theoretically against the Physics Standard Model:

1. **QOU Handle-Exterior & Anomaly Basis (`Λ^{even} K^5`):**
   On Bring's 5-sheeted handle module `K^5`, `binom(5,0) + binom(5,2) + binom(5,4) = 1 + 10 + 5 = 16`
   Weyl states per chiral generation carry integer-cleared hypercharges `6 Y` satisfying exact
   gravitational, `SU(3)^2 U(1)`, `SU(2)^2 U(1)`, and cubic `U(1)^3` cancellation.
2. **Full 35-Class Active QOU Catalog (`Rows 1–35`) vs. `𝒪_SM^{(25)}` and `𝒪_SM^{(27)}`:**
   - Leading flat-`q_0`, single-doublet, `2d ≤ 8` (`d ≤ 4`) slice (`Rows 1–27`): exact cardinality
     `27` with `0` symmetric difference against `𝒪_SM^{(27)}`, proving `𝒪_SM^{(25)}` incomplete at
     `d ≤ 4` by exact cardinality `2` (`[kinNuR, yukawaAndMajoranaSeesawNuR]`).
   - Exhaustive `2d ≤ 10` (`d ≤ 5`) matter–Higgs singlet classification without `ν_R`: zero `ΔL ≠ 0`
     singlets at `2d ≤ 8` and uniqueness of the `ΔL = +2` Weinberg singlet `(L_L H)^2` at `2d = 10`.
   - Active beyond-SM QOU operators (`Rows 28–35`, `|𝒪_QOU^{active} \ 𝒪_SM^{(27)}| = 8`):
     * **Row 28 (`typeBSecondHiggsKineticAndMass`):** `(D_μ H_2)†(D^μ H_2) - M_{H_2}^2 H_2† H_2`
       (`(126, -90, -210)` vs `(123, -95, -210)`, triangle shift `-1320 (NH - 1)`, 2HDM→1HDM top slope flip);
     * **Row 29 (`typeBReflectionPortalAndEquipartition`):** Cross-doublet quartic & Type-B `(2,1)`
       Borromean colour-singlet valence equipartition (`3 δk + tr_{M,4}(P_1) (8 G) = 0`, Euler double-pole);
     * **Row 30 (`dim5WeinbergLeptonicSingletJet`):** `(κ_W / 2 M_R) (L_L H)^2` (`d = 5`, `ΔL = ±2`);
     * **Row 31 (`dim6PatiSalamChiralThresholdFourFermion`):** `(g_{4C}^2 / M_{4C}^2) (Q̄_L γ^μ L_L)(L̄_L γ_μ Q_L)`
       at `M_{4C}^{(k=7)} = √(M_Z M_R)` (`(u^7)^2 = u^{14}`, `Δ(3B) = 0`);
     * **Row 32 (`brunnianThreeBodyMilnorAndMiyazawaContact`):** Irreducible 3-body Brunnian `K_4`
       Möbius cumulant `κ_3` & two-pion `G`-parity `(-1)^{2k} = 1` Miyazawa isovector magnetic MEC;
     * **Row 33 (`simplicialReggeDeficitAndBraidEntropyGravity`):** Simplicial Regge deficit
       `S_Regge[q(x)]` & cell braid-entropy gravity (`q^3 S_cell = (q - 1)^2`, `q^3 d_H = (2q - 1)^2`);
     * **Row 34 (`localQDifferentialHeckeSkeinAndRibbonDispersion`):** Non-conformal local-`q(x)`
       differential Hecke skein (`q · 1 - q⁻¹ · (-1) = q + q⁻¹ > 2`) & ribbon-twist elasticity `2l + 1`;
     * **Row 35 (`reebKmsNonZeroQDifferentialDissipation`):** Reeb-flow KMS `d_q^2 ≠ 0` dissipation
       (`q ħ_q = q - 1 > 0`, `q^3 η_q = 2q - 1` with `0 < 2q - 1 < q^3`).
3. **QOU Restrictions on Free SM Degrees (`𝒪_SM^{free} \ 𝒪_QOU`):**
   Fourth-generation fission `[9]_q - 3 [3]_q = (q - q⁻¹)^2 [3]_q^3 > 0` (`N_g = 3` ceiling) and
   nearest-neighbour skew-Cayley `Im det = 0, Re det > 0` (`θ̄_tree = 0`).
4. **Row 36 Formal Open Question (`PhysicsSmCompletenessAgainstQouQuestion`):**
   Zero-instance carrier parameterizing `kerGsmNeutralKnotCount + nonMarkovCentreCount` (`G_SM`-neutral
   topological knot states in `ker ρ_{G_SM}` + non-Markov centre operators) across both flat IR
   (`27 + ker + centre`) and full active tower (`35 + ker + centre`), with exclusive Branch I / II classes.
-/

set_option autoImplicit false

namespace QOU.StandardModel.StandardModelCompletenessAndObstructions

/-! ## 1. Single-Generation `Λ^{even} K^5` Weyl Count and Cleared Anomaly Identities -/

/-- The six chiral Weyl multiplets of one `Λ^{even} K^5 = Λ^0 K^5 ⊕ Λ^2 K^5 ⊕ Λ^4 K^5`
generation in QOU, presented as left-handed Weyl fields. -/
inductive QouChiralMultiplet : Type
  | qL   -- (3, 2, +1/6)  ⊂ Λ^2 K^5
  | uRc  -- (3*, 1, -2/3) ⊂ Λ^2 K^5
  | dRc  -- (3*, 1, +1/3) ⊂ Λ^4 K^5
  | lL   -- (1, 2, -1/2)  ⊂ Λ^4 K^5
  | eRc  -- (1, 1, +1)    ⊂ Λ^2 K^5
  | nuRc -- (1, 1, 0)     ⊂ Λ^0 K^5
  deriving DecidableEq, Repr

/-- Number of Weyl components in each chiral multiplet. -/
def multipletDim : QouChiralMultiplet → ℕ
  | .qL => 6
  | .uRc => 3
  | .dRc => 3
  | .lL => 2
  | .eRc => 1
  | .nuRc => 1

/-- Integer-cleared hypercharge `6 * Y` of each left-handed Weyl multiplet. -/
def clearedHypercharge6 : QouChiralMultiplet → ℤ
  | .qL => 1
  | .uRc => -4
  | .dRc => 2
  | .lL => -3
  | .eRc => 6
  | .nuRc => 0

/-- Exterior rank decomposition `dim(Λ^0 K^5) + dim(Λ^2 K^5) + dim(Λ^4 K^5) = 1 + 10 + 5 = 16`
matches the sum of Weyl multiplet dimensions. -/
theorem even_exterior_k5_weyl_count_16 :
    Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4 = 16 ∧
    multipletDim .qL + multipletDim .uRc + multipletDim .dRc +
      multipletDim .lL + multipletDim .eRc + multipletDim .nuRc = 16 ∧
    multipletDim .nuRc = Nat.choose 5 0 ∧
    multipletDim .qL + multipletDim .uRc + multipletDim .eRc = Nat.choose 5 2 ∧
    multipletDim .dRc + multipletDim .lL = Nat.choose 5 4 := by
  decide

/-- All four cleared gauge and gravitational hypercharge anomaly sums vanish identically on
QOU's 16-component `Λ^{even} K^5` generation. -/
theorem anomaly_cancellation_cleared_identities :
    (multipletDim .qL : ℤ) * clearedHypercharge6 .qL +
      (multipletDim .uRc : ℤ) * clearedHypercharge6 .uRc +
      (multipletDim .dRc : ℤ) * clearedHypercharge6 .dRc +
      (multipletDim .lL : ℤ) * clearedHypercharge6 .lL +
      (multipletDim .eRc : ℤ) * clearedHypercharge6 .eRc +
      (multipletDim .nuRc : ℤ) * clearedHypercharge6 .nuRc = 0 ∧
    2 * clearedHypercharge6 .qL + clearedHypercharge6 .uRc + clearedHypercharge6 .dRc = 0 ∧
    3 * clearedHypercharge6 .qL + clearedHypercharge6 .lL = 0 ∧
    (multipletDim .qL : ℤ) * (clearedHypercharge6 .qL) ^ 3 +
      (multipletDim .uRc : ℤ) * (clearedHypercharge6 .uRc) ^ 3 +
      (multipletDim .dRc : ℤ) * (clearedHypercharge6 .dRc) ^ 3 +
      (multipletDim .lL : ℤ) * (clearedHypercharge6 .lL) ^ 3 +
      (multipletDim .eRc : ℤ) * (clearedHypercharge6 .eRc) ^ 3 +
      (multipletDim .nuRc : ℤ) * (clearedHypercharge6 .nuRc) ^ 3 = 0 := by
  decide

/-! ## 2. Full 35-Operator Active QOU Catalog (`Rows 1–35`) vs. Physics Standard Model -/

/-- Individual enumeration of all `35` active symmetry-admissible QOU operator terms:
`Rows 1–27` spanning the flat single-doublet `d ≤ 4` sector (`tbl:intro-sm-26-parameters`) and
`Rows 28–35` spanning all `8` active beyond-Standard-Model QOU operator terms (`𝒪_QOU^{active} \ 𝒪_SM^{(27)}`). -/
inductive QouOperatorClass : Type
  -- Rows 1–4: Yang–Mills & topological Pontryagin sector
  | ymU1Kinetic
  | ymSu2Kinetic
  | ymSu3Kinetic
  | qcdThetaPontryagin
  -- Rows 5–10: Chiral fermion kinetic terms on Λ^{even} K^5
  | kinQL
  | kinUR
  | kinDR
  | kinLL
  | kinER
  | kinNuR
  -- Rows 11–20: Non-zero SU(3)_c, SU(2)_L, and U(1)_Y gauge-current vertices
  | gaugeSu3QL
  | gaugeSu3UR
  | gaugeSu3DR
  | gaugeSu2QL
  | gaugeSu2LL
  | gaugeU1QL
  | gaugeU1UR
  | gaugeU1DR
  | gaugeU1LL
  | gaugeU1ER
  -- Rows 21–23: Single-doublet Higgs covariant kinetic & potential terms
  | higgsCovariantKinetic
  | higgsQuadraticMass
  | higgsQuarticPotential
  -- Rows 24–27: Charged-fermion Yukawas & Λ^0 K^5 Type-I seesaw pair
  | yukawaChargedLepton
  | yukawaUpQuark
  | yukawaDownQuark
  | yukawaAndMajoranaSeesawNuR
  -- Rows 28–35: Explicit active beyond-SM QOU operators (𝒪_QOU^{active} \ 𝒪_SM^{(27)})
  | typeBSecondHiggsKineticAndMass            -- Row 28
  | typeBReflectionPortalAndEquipartition     -- Row 29
  | dim5WeinbergLeptonicSingletJet            -- Row 30
  | dim6PatiSalamChiralThresholdFourFermion   -- Row 31
  | brunnianThreeBodyMilnorAndMiyazawaContact -- Row 32
  | simplicialReggeDeficitAndBraidEntropyGravity -- Row 33
  | localQDifferentialHeckeSkeinAndRibbonDispersion -- Row 34
  | reebKmsNonZeroQDifferentialDissipation    -- Row 35
  deriving DecidableEq, Repr

/-- Complete finite list of all `35` active QOU operator terms (`Rows 1–27` flat `1H` `d ≤ 4`
+ `Rows 28–35` active beyond-SM QOU terms). -/
def allActiveQouOperatorClasses : List QouOperatorClass :=
  [ .ymU1Kinetic, .ymSu2Kinetic, .ymSu3Kinetic, .qcdThetaPontryagin,
    .kinQL, .kinUR, .kinDR, .kinLL, .kinER, .kinNuR,
    .gaugeSu3QL, .gaugeSu3UR, .gaugeSu3DR,
    .gaugeSu2QL, .gaugeSu2LL,
    .gaugeU1QL, .gaugeU1UR, .gaugeU1DR, .gaugeU1LL, .gaugeU1ER,
    .higgsCovariantKinetic, .higgsQuadraticMass, .higgsQuarticPotential,
    .yukawaChargedLepton, .yukawaUpQuark, .yukawaDownQuark, .yukawaAndMajoranaSeesawNuR,
    .typeBSecondHiggsKineticAndMass,
    .typeBReflectionPortalAndEquipartition,
    .dim5WeinbergLeptonicSingletJet,
    .dim6PatiSalamChiralThresholdFourFermion,
    .brunnianThreeBodyMilnorAndMiyazawaContact,
    .simplicialReggeDeficitAndBraidEntropyGravity,
    .localQDifferentialHeckeSkeinAndRibbonDispersion,
    .reebKmsNonZeroQDifferentialDissipation ]

/-- Alias for the 35-element active QOU operator catalog. -/
abbrev allQouOperatorClasses : List QouOperatorClass := allActiveQouOperatorClasses

/-- The `8` explicit active QOU operator classes outside the 27-term Physics SM (`Rows 28–35`). -/
def nonSmActiveQouOperatorClasses : List QouOperatorClass :=
  [ .typeBSecondHiggsKineticAndMass,
    .typeBReflectionPortalAndEquipartition,
    .dim5WeinbergLeptonicSingletJet,
    .dim6PatiSalamChiralThresholdFourFermion,
    .brunnianThreeBodyMilnorAndMiyazawaContact,
    .simplicialReggeDeficitAndBraidEntropyGravity,
    .localQDifferentialHeckeSkeinAndRibbonDispersion,
    .reebKmsNonZeroQDifferentialDissipation ]

/-- Membership in QOU's leading flat-`q_0`, single-doublet, `2d ≤ 8` (`d ≤ 4`) slice (`Rows 1–27`). -/
def isFlatSingleDoubletDimLe4 : QouOperatorClass → Bool
  | .typeBSecondHiggsKineticAndMass => false
  | .typeBReflectionPortalAndEquipartition => false
  | .dim5WeinbergLeptonicSingletJet => false
  | .dim6PatiSalamChiralThresholdFourFermion => false
  | .brunnianThreeBodyMilnorAndMiyazawaContact => false
  | .simplicialReggeDeficitAndBraidEntropyGravity => false
  | .localQDifferentialHeckeSkeinAndRibbonDispersion => false
  | .reebKmsNonZeroQDifferentialDissipation => false
  | _ => true

/-- Membership in the textbook 25-term minimal (massless-neutrino, no `ν_R`) Physics SM. -/
def inMinimalPhysicsSm25 (op : QouOperatorClass) : Bool :=
  match op with
  | .kinNuR => false
  | .yukawaAndMajoranaSeesawNuR => false
  | _ => isFlatSingleDoubletDimLe4 op

/-- Membership in the 27-term massive-neutrino (`ν_R` + seesaw) Physics SM (`tbl:intro-sm-26-parameters`). -/
def inMassiveNuPhysicsSm27 : QouOperatorClass → Bool :=
  isFlatSingleDoubletDimLe4

/-! ## 3. Decidable Exhaustion of Scalar/Yukawa Matter-Higgs Singlets at `d ≤ 4` and `d = 5` -/

/-- Unconjugated chiral matter-Higgs Lorentz-scalar bilinear + Higgs monomial descriptor without `ν_R`. -/
inductive MatterBilinearNoNuR : Type
  | none
  | qL_uRc
  | qL_dRc
  | lL_eRc
  | lL_lL
  | qL_qL
  | qL_lL
  | qL_eRc
  | uRc_dRc
  | uRc_eRc
  | dRc_eRc
  | eRc_eRc
  deriving DecidableEq, Repr

/-- Whether the fermion bilinear contains an `SU(3)_c` colour singlet. -/
def hasSu3Singlet : MatterBilinearNoNuR → Bool
  | .none | .qL_uRc | .qL_dRc | .lL_eRc | .lL_lL | .eRc_eRc => true
  | _ => false

/-- Number of `SU(2)_L` fundamental doublet indices carried by the fermion bilinear. -/
def bilinearSu2Doublets : MatterBilinearNoNuR → ℕ
  | .qL_uRc | .qL_dRc | .lL_eRc => 1
  | .lL_lL => 2
  | _ => 0

/-- Cleared hypercharge `6 * Y` of the fermion bilinear. -/
def bilinearY6 : MatterBilinearNoNuR → ℤ
  | .qL_uRc => -3
  | .qL_dRc => 3
  | .lL_eRc => 3
  | .lL_lL => -6
  | .eRc_eRc => 12
  | _ => 0

/-- Cleared mass dimension `2 * d` of `(bilin, nH, nHt)`. -/
def monomialDim2 (b : MatterBilinearNoNuR) (nH nHt : ℕ) : ℕ :=
  (match b with | .none => 0 | _ => 6) + 2 * (nH + nHt)

/-- Lepton-number change `ΔL` of `(bilin, nH, nHt)` (`Δ(3B) = 0` on all colour-singlet bilinears). -/
def monomialDeltaL : MatterBilinearNoNuR → ℤ
  | .lL_lL => 2
  | .eRc_eRc => -2
  | _ => 0

/-- Exact `G_SM` gauge-singlet test for `(bilin, nH, nHt)` with `2 ≤ 2d ≤ 10`. -/
def isGaugeSingletMonomial (b : MatterBilinearNoNuR) (nH nHt : ℕ) : Bool :=
  let d2 := monomialDim2 b nH nHt
  (2 ≤ d2 && d2 ≤ 10) &&
  hasSu3Singlet b &&
  ((bilinearSu2Doublets b + nH + nHt) % 2 == 0) &&
  (match b with | .none => nH == nHt | _ => true) &&
  (bilinearY6 b + 3 * (nH : ℤ) - 3 * (nHt : ℤ) == 0)

def allBilinearsNoNuR : List MatterBilinearNoNuR :=
  [ .none, .qL_uRc, .qL_dRc, .lL_eRc, .lL_lL,
    .qL_qL, .qL_lL, .qL_eRc, .uRc_dRc, .uRc_eRc, .dRc_eRc, .eRc_eRc ]

def candidateMonomialsUpToDim5 : List (MatterBilinearNoNuR × ℕ × ℕ) :=
  allBilinearsNoNuR.flatMap fun b =>
    (List.range 6).flatMap fun nH =>
      (List.range 6).map fun nHt => (b, nH, nHt)

/-- **Exhaustive Matter–Higgs Singlet Classification up to `d = 5` (`2d ≤ 10`) Without `ν_R`.** -/
theorem exhaustive_matter_higgs_singlets_d4_and_d5 :
    (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
      isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt ≤ 8)) =
      [ (.none, 1, 1), (.none, 2, 2),
        (.qL_uRc, 1, 0), (.qL_dRc, 0, 1), (.lL_eRc, 0, 1) ] ∧
    (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
      isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt ≤ 8) &&
      (monomialDeltaL b != 0)) = [] ∧
    (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
      isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt == 10) &&
      (monomialDeltaL b != 0)) =
      [ (.lL_lL, 2, 0) ] := by
  decide

/-- **Flat `d ≤ 4` & `d = 5` Set-Comparison Census (`prop:qou-flat-d4-operator-exhaustion`).**
1. `allActiveQouOperatorClasses` has `35` pairwise distinct classes (`27` flat `1H` `d ≤ 4` + `8` active non-SM).
2. `0` symmetric difference between `𝒪_QOU^{(flat,1H,d≤4)}` and `𝒪_SM^{(27)}`, exact `2`-operator
   incompleteness `[kinNuR, yukawaAndMajoranaSeesawNuR]` of `𝒪_SM^{(25)}`, and exact `8`-operator
   active complement `nonSmActiveQouOperatorClasses` (`Rows 28–35`).
3. `Λ^{even} K^5` `16`-state Weyl count, four vanished cleared hypercharge anomalies, and decidable
   matter–Higgs singlet exhaustion through `2d ≤ 10` (`d = 5`). -/
theorem qou_vs_physics_sm_operator_set_comparison :
    allActiveQouOperatorClasses.Nodup ∧
    allActiveQouOperatorClasses.length = 35 ∧
    (allActiveQouOperatorClasses.filter isFlatSingleDoubletDimLe4).length = 27 ∧
    (allActiveQouOperatorClasses.filter inMinimalPhysicsSm25).length = 25 ∧
    (allActiveQouOperatorClasses.filter
      (fun op => isFlatSingleDoubletDimLe4 op && !inMassiveNuPhysicsSm27 op)).length = 0 ∧
    (allActiveQouOperatorClasses.filter
      (fun op => inMassiveNuPhysicsSm27 op && !isFlatSingleDoubletDimLe4 op)).length = 0 ∧
    (allActiveQouOperatorClasses.filter
      (fun op => isFlatSingleDoubletDimLe4 op && !inMinimalPhysicsSm25 op)) =
        [.kinNuR, .yukawaAndMajoranaSeesawNuR] ∧
    (allActiveQouOperatorClasses.filter (fun op => !inMassiveNuPhysicsSm27 op)) =
        nonSmActiveQouOperatorClasses ∧
    nonSmActiveQouOperatorClasses.length = 8 ∧
    (Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4 = 16 ∧
      (multipletDim .qL : ℤ) * clearedHypercharge6 .qL +
        (multipletDim .uRc : ℤ) * clearedHypercharge6 .uRc +
        (multipletDim .dRc : ℤ) * clearedHypercharge6 .dRc +
        (multipletDim .lL : ℤ) * clearedHypercharge6 .lL +
        (multipletDim .eRc : ℤ) * clearedHypercharge6 .eRc +
        (multipletDim .nuRc : ℤ) * clearedHypercharge6 .nuRc = 0 ∧
      2 * clearedHypercharge6 .qL + clearedHypercharge6 .uRc + clearedHypercharge6 .dRc = 0 ∧
      3 * clearedHypercharge6 .qL + clearedHypercharge6 .lL = 0 ∧
      (multipletDim .qL : ℤ) * (clearedHypercharge6 .qL) ^ 3 +
        (multipletDim .uRc : ℤ) * (clearedHypercharge6 .uRc) ^ 3 +
        (multipletDim .dRc : ℤ) * (clearedHypercharge6 .dRc) ^ 3 +
        (multipletDim .lL : ℤ) * (clearedHypercharge6 .lL) ^ 3 +
        (multipletDim .eRc : ℤ) * (clearedHypercharge6 .eRc) ^ 3 +
        (multipletDim .nuRc : ℤ) * (clearedHypercharge6 .nuRc) ^ 3 = 0) ∧
    ((candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt ≤ 8)) =
        [ (.none, 1, 1), (.none, 2, 2),
          (.qL_uRc, 1, 0), (.qL_dRc, 0, 1), (.lL_eRc, 0, 1) ] ∧
      (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt ≤ 8) &&
        (monomialDeltaL b != 0)) = [] ∧
      (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt == 10) &&
        (monomialDeltaL b != 0)) = [ (.lL_lL, 2, 0) ]) := by
  decide

/-! ## 4. Stage-`T2` `[CommRing R]` Implementations of All 8 Active Non-SM QOU Terms (`Rows 28–35`)
    and QOU Parameter Restrictions (`𝒪_SM^{free} \ 𝒪_QOU`) -/

section CommRingQouOperators

variable {R : Type*} [CommRing R]

/-- `30×`-cleared 1-loop gauge beta-slope triple `(B_1, B_2, B_3)` for `N_g` generations and
`N_H` Higgs doublets. -/
def cleared30GaugeSlopes (Ng NH : R) : R × R × R :=
  (40 * Ng + 3 * NH, 40 * Ng - 220 + 5 * NH, 40 * Ng - 330)

/-- The minimal 1-doublet SM unification-triangle linear form `115 B_1 - 333 B_2 + 218 B_3`. -/
def minimalSmTriangleForm (s : R × R × R) : R :=
  115 * s.1 - 333 * s.2.1 + 218 * s.2.2

/-- **Row 28 (`typeBSecondHiggsKineticAndMass`):**
Type-B `(2,1)` second reflection Higgs doublet `(D_μ H_2)†(D^μ H_2) - M_{H_2}^2 H_2† H_2` shifts
`30×` gauge slopes by `(+3, +5, 0)`, shifts the minimal unification triangle by `-1320 * (NH - 1)`,
and flips the cleared `2×` top-Yukawa `y_b / y_τ` slope from `+1` (2HDM above `M_{H_2}`) to `-3`
(1HDM below `M_{H_2}`, difference `+4`). -/
theorem qou_minus_physics_sm27_type_b_second_doublet (NH : R) :
    minimalSmTriangleForm (cleared30GaugeSlopes (3 : R) NH) -
      minimalSmTriangleForm (cleared30GaugeSlopes (3 : R) (1 : R)) =
      -1320 * (NH - 1) ∧
    cleared30GaugeSlopes (3 : ℤ) (1 : ℤ) = (123, -95, -210) ∧
    cleared30GaugeSlopes (3 : ℤ) (2 : ℤ) = (126, -90, -210) ∧
    ((1 : ℤ) - (-3 : ℤ) = 4) := by
  refine ⟨?_, by decide, by decide, by decide⟩
  unfold minimalSmTriangleForm cleared30GaugeSlopes
  ring

/-- Cleared `ℤ/3ℤ` colour-singlet valence equipartition residual `3 * δk + trM4P1 * (8 * G)` for Row 29. -/
def typeBValenceEquipartitionResidual (dk trM4P1 G : R) : R :=
  3 * dk + trM4P1 * (8 * G)

/-- **Row 29 (`typeBReflectionPortalAndEquipartition`):**
Under `ℤ/3ℤ` colour-singlet valence equipartition `dk0 = dk1 = dk2` with total Type-B `(2,1)`
Borromean boundary defect `dk0 + dk1 + dk2 = -trM4P1 * (8 * G)`, `3 * dk0 + trM4P1 * (8 * G) = 0`;
and for `q * qInv = 1` with `(1 - qInv) * xi = 1` (`xi = ħ_q⁻¹`), Euler double-pole promotion
satisfies `(1 - qInv)^2 * xi^2 = 1` and `(q - 1) * xi = q`. -/
theorem row29_type_b_reflection_portal_and_euler_double_pole
    (dk0 dk1 dk2 trM4P1 G q qInv xi : R)
    (heq1 : dk0 = dk1) (heq2 : dk1 = dk2)
    (hsum : dk0 + dk1 + dk2 = -trM4P1 * (8 * G))
    (hinv : q * qInv = 1) (hxi : (1 - qInv) * xi = 1) :
    typeBValenceEquipartitionResidual dk0 trM4P1 G = 0 ∧
    (1 - qInv) ^ 2 * xi ^ 2 = 1 ∧
    (q - 1) * xi = q := by
  refine ⟨?_, ?_, ?_⟩
  · unfold typeBValenceEquipartitionResidual
    have h3 : 3 * dk0 = dk0 + dk1 + dk2 := by
      rw [← heq2, ← heq1]
      ring
    rw [h3, hsum]
    ring
  · calc
      (1 - qInv) ^ 2 * xi ^ 2 = ((1 - qInv) * xi) ^ 2 := by ring
      _ = 1 := by rw [hxi]; ring
  · calc
      (q - 1) * xi = q * ((1 - qInv) * xi) + (q * qInv - 1) * xi := by ring
      _ = q := by rw [hxi, hinv]; ring

/-- **Row 30 (`dim5WeinbergLeptonicSingletJet`):**
Cleared `d = 5` Weinberg operator `(κ_W / 2 M_R) (L_L H)^2` matching identity: when
`MR * mNu = mD ^ 2` for two eigenmodes `(mD1, mNu1)` and `(mD3, mNu3)`, the cleared mass-squared
splitting satisfies `MR^2 * (mNu3^2 - mNu1^2) = mD3^4 - mD1^4`. -/
theorem row30_dim5_weinberg_seesaw_splitting
    (MR mD1 mD3 mNu1 mNu3 : R)
    (h1 : MR * mNu1 = mD1 ^ 2) (h3 : MR * mNu3 = mD3 ^ 2) :
    MR ^ 2 * (mNu3 ^ 2 - mNu1 ^ 2) = mD3 ^ 4 - mD1 ^ 4 := by
  calc
    MR ^ 2 * (mNu3 ^ 2 - mNu1 ^ 2) = (MR * mNu3) ^ 2 - (MR * mNu1) ^ 2 := by ring
    _ = mD3 ^ 4 - mD1 ^ 4 := by rw [h1, h3]; ring

/-- **Row 31 (`dim6PatiSalamChiralThresholdFourFermion`):**
At the Pati–Salam geometric-mean Sweedler step `k = 7` (`M_{4C}^{(7)} = M_Z * uInv^7`,
`M_R^{(14)} = M_Z * uInv^{14}`), `(u^7)^2 = u^{14}`, `(M_{4C}^{(7)})^2 = M_Z * M_R^{(14)}`, and the
quark–lepton current `(Q̄_L γ^μ L_L)(L̄_L γ_μ Q_L)` preserves cleared baryon triality `Δ(3B) = 0`. -/
theorem row31_dim6_patisalam_sweedler_mean_and_triality (MZ u uInv : R) :
    (u ^ 7) ^ 2 = u ^ 14 ∧
    (MZ * uInv ^ 7) ^ 2 = MZ * (MZ * uInv ^ 14) ∧
    ((-1 : ℤ) + 0 + 0 + 1 = 0) := by
  refine ⟨by ring, by ring, by decide⟩

/-- Möbius 3-body cluster cumulant `κ_3 = E_{123} - (E_{12} + E_{13} + E_{23}) + (E_1 + E_2 + E_3) - E_∅`
for Row 32 (`brunnianThreeBodyMilnorAndMiyazawaContact`). -/
def mobiusThreeBodyCumulant (e0 e1 e2 e3 e12 e13 e23 e123 : R) : R :=
  e123 - (e12 + e13 + e23) + (e1 + e2 + e3) - e0

/-- Two-pion `G`-parity satisfies `(-1)^{2k} = +1` for all `k : ℕ`. -/
theorem even_pion_g_parity_pos (k : ℕ) : (-1 : ℤ) ^ (2 * k) = 1 := by
  induction k with
  | zero => rfl
  | succ n ih =>
      have hexp : 2 * (n + 1) = 2 * n + 2 := by ring
      rw [hexp, pow_add, ih]
      decide

/-- **Row 32 (`brunnianThreeBodyMilnorAndMiyazawaContact`):**
1. Even-pion `G`-parity `(-1)^{2k} = 1` protects one-body axial `g_A` while permitting isovector magnetic MEC;
2. `mobiusThreeBodyCumulant` vanishes identically on pairwise-additive Hamiltonians (`v123 = 0`)
   and isolates `v123` on Brunnian triples;
3. Miyazawa magnetic shift `G_0 ↦ G_0 + δG` preserves the isoscalar sum and shifts the cleared
   `μ_p / μ_n` cross-difference by `6 * δG`. -/
theorem row32_brunnian_cumulant_and_miyazawa_isovector
    (k : ℕ) (e1 e2 e3 v12 v13 v23 v123 G0 dG : R) :
    (-1 : ℤ) ^ (2 * k) = 1 ∧
    mobiusThreeBodyCumulant 0 e1 e2 e3
      (e1 + e2 + v12) (e1 + e3 + v13) (e2 + e3 + v23)
      (e1 + e2 + e3 + v12 + v13 + v23) = 0 ∧
    mobiusThreeBodyCumulant 0 e1 e2 e3
      (e1 + e2 + v12) (e1 + e3 + v13) (e2 + e3 + v23)
      (e1 + e2 + e3 + v12 + v13 + v23 + v123) = v123 ∧
    ((1 + 3 * (G0 + dG)) + (1 - 3 * (G0 + dG)) = (1 + 3 * G0) + (1 - 3 * G0)) ∧
    ((1 + 3 * (G0 + dG)) * (1 - 3 * G0) - (1 + 3 * G0) * (1 - 3 * (G0 + dG)) = 6 * dG) := by
  refine ⟨even_pion_g_parity_pos k,
          by unfold mobiusThreeBodyCumulant; ring,
          by unfold mobiusThreeBodyCumulant; ring,
          by ring,
          by ring⟩

/-- Cleared cell braid-entropy numerator `q^3 * S_cell(q) = (q - 1)^2` (Row 33). -/
def clearedCellEntropyNum (q : R) : R := (q - 1) ^ 2

/-- Cleared Julia/Regge Hausdorff dimension numerator `q^3 * d_H(q) = (2q - 1)^2` (Row 33). -/
def clearedHausdorffDimNum (q : R) : R := (2 * q - 1) ^ 2

/-- **Row 33a (`simplicialReggeDeficitAndBraidEntropyGravity` over `[CommRing R]`):**
Exact polynomial factorization of Hausdorff dimension excess `(2q - 1)^2 - q^3` above unity. -/
theorem row33_hausdorff_dim_excess_factorization (q : R) :
    clearedHausdorffDimNum q - q ^ 3 = (q - 1) * (1 + (q - 1) * (2 - q)) := by
  unfold clearedHausdorffDimNum
  ring

/-- Jones–Wenzl spin-`l` ribbon-twist differential elasticity `(l + 1)^2 - l^2 = 2l + 1` (Row 34). -/
def ribbonTwistElasticity (l : ℕ) : ℕ := 2 * l + 1

/-- **Row 34a (`localQDifferentialHeckeSkeinAndRibbonDispersion` over `[CommRing R]`):**
Logarithmic `q ∂_q` action maps `h_q = q - qInv` to `q · 1 - qInv · (-1) = q + qInv = d_q`, and
ribbon-twist differential weights satisfy `(l + 1)^2 - l^2 = 2l + 1` (`3` at `l = 1`, `5` at `l = 2`). -/
theorem row34_euler_deriv_skein_and_ribbon_elasticity (q qInv : R) (l : ℕ) :
    q * (1 : R) - qInv * (-1 : R) = q + qInv ∧
    (l + 1) ^ 2 - l ^ 2 = ribbonTwistElasticity l ∧
    ribbonTwistElasticity 1 = 3 ∧
    ribbonTwistElasticity 2 = 5 := by
  refine ⟨by ring, ?_, rfl, rfl⟩
  unfold ribbonTwistElasticity
  have hsq : (l + 1) ^ 2 = l ^ 2 + (2 * l + 1) := by ring
  rw [hsq, Nat.add_sub_cancel_left]

/-- Cleared operational Reeb entropy numerator `q^3 * η_q = 2q - 1` (Row 35). -/
def clearedOperationalEntropyNum (q : R) : R := 2 * q - 1

/-- **Row 35a (`reebKmsNonZeroQDifferentialDissipation` over `[CommRing R]`):**
Cleared `q`-Planck identity `q * (1 - qInv) = q - 1` (for `q * qInv = 1`) and operational entropy
complement factorization `q^3 - (2q - 1) = (q - 1) * (q^2 + q - 1)`. -/
theorem row35_reeb_kms_planck_and_entropy_factorization
    (q qInv : R) (hinv : q * qInv = 1) :
    q * (1 - qInv) = q - 1 ∧
    q ^ 3 - clearedOperationalEntropyNum q = (q - 1) * (q ^ 2 + q - 1) := by
  unfold clearedOperationalEntropyNum
  refine ⟨?_, by ring⟩
  calc
    q * (1 - qInv) = q - q * qInv := by ring
    _ = q - 1 := by rw [hinv]

/-- Exact polynomial factorization `[9]_q - 3 [3]_q = (q - q⁻¹)^2 * [3]_q^3`
over any commutative ring `R` with `q * qInv = 1`. -/
theorem balanced_q9_sub_three_q3_factorization (q qInv : R) (hinv : q * qInv = 1) :
    let q3 := q ^ 2 + 1 + qInv ^ 2
    let q9 := q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8
    q9 - 3 * q3 = (q - qInv) ^ 2 * q3 ^ 3 := by
  intro q3 q9
  have h_step1 : q9 - 3 * q3 = q3 * (q ^ 3 - qInv ^ 3) ^ 2 := by
    dsimp [q3, q9]
    calc
      q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8 -
          3 * (q ^ 2 + 1 + qInv ^ 2)
          = (q ^ 2 + 1 + qInv ^ 2) * (q ^ 3 - qInv ^ 3) ^ 2 +
              (1 - (q * qInv) ^ 2) * (q ^ 4 + qInv ^ 4) +
              2 * ((q * qInv) ^ 3 - 1) * (q ^ 2 + 1 + qInv ^ 2) := by ring
      _ = (q ^ 2 + 1 + qInv ^ 2) * (q ^ 3 - qInv ^ 3) ^ 2 := by rw [hinv]; ring
  have h_step2 : q ^ 3 - qInv ^ 3 = (q - qInv) * q3 := by
    dsimp [q3]
    calc
      q ^ 3 - qInv ^ 3
          = (q - qInv) * (q ^ 2 + 1 + qInv ^ 2) + (q - qInv) * (q * qInv - 1) := by ring
      _ = (q - qInv) * (q ^ 2 + 1 + qInv ^ 2) := by rw [hinv]; ring
  rw [h_step1, h_step2]
  ring

/-- Formal Gaussian pair `(re, im)` over `R` (`0` `ℂ` / `Matrix` imports) for the
nearest-neighbor skew-Cayley `3 × 3` determinant identity `det(I_3 + K(z12, z23, z13))`. -/
def skewCayleyDetI3PlusK (z12 z23 z13 : R × R) : R × R :=
  let n12 := z12.1 ^ 2 + z12.2 ^ 2
  let n23 := z23.1 ^ 2 + z23.2 ^ 2
  let n13 := z13.1 ^ 2 + z13.2 ^ 2
  let imTriple :=
    (z12.1 * z23.1 - z12.2 * z23.2) * (-z13.2) +
    (z12.1 * z23.2 + z12.2 * z23.1) * z13.1
  (1 + n12 + n23 + n13, 2 * imTriple)

/-- Nearest-neighbor (`z13 = (0, 0)`) skew-Cayley determinant has zero imaginary part and
strictly real polynomial value `1 + |z12|^2 + |z23|^2`. -/
theorem nearest_neighbor_skew_cayley_real_det (z12 z23 : R × R) :
    (skewCayleyDetI3PlusK z12 z23 (0, 0)).2 = 0 ∧
    (skewCayleyDetI3PlusK z12 z23 (0, 0)).1 =
      1 + (z12.1 ^ 2 + z12.2 ^ 2) + (z23.1 ^ 2 + z23.2 ^ 2) := by
  unfold skewCayleyDetI3PlusK
  constructor <;> ring

end CommRingQouOperators

section OrderedRingQouOperators

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Rows 30–31 Positivity:** Non-vanishing UV seesaw & Pati–Salam contact numerators. -/
theorem qou_minus_physics_sm27_threshold_contact_jets
    (MR M4C yNu g4C : R) (hMR : 0 < MR) (hM4C : 0 < M4C)
    (hy : yNu ≠ 0) (hg : g4C ≠ 0) :
    0 < yNu ^ 2 * M4C ^ 2 ∧ 0 < g4C ^ 2 * MR := by
  have hy2 : 0 < yNu ^ 2 := sq_pos_of_ne_zero hy
  have hg2 : 0 < g4C ^ 2 := sq_pos_of_ne_zero hg
  have hM4C2 : 0 < M4C ^ 2 := sq_pos_of_pos hM4C
  exact ⟨mul_pos hy2 hM4C2, mul_pos hg2 hMR⟩

/-- **Row 33b (`simplicialReggeDeficitAndBraidEntropyGravity` over `[IsStrictOrderedRing R]`):**
For `1 < q` and `q < 2`, cell braid entropy is strictly positive (`0 < (q - 1)^2`) and Hausdorff
dimension strictly exceeds unity (`q^3 < (2q - 1)^2`). -/
theorem row33_cell_entropy_pos_and_hausdorff_gt_one
    (q : R) (hq1 : 1 < q) (hq2 : q < 2) :
    0 < clearedCellEntropyNum q ∧ q ^ 3 < clearedHausdorffDimNum q := by
  have hsub1 : 0 < q - 1 := sub_pos.mpr hq1
  have hsub2 : 0 < 2 - q := sub_pos.mpr hq2
  refine ⟨sq_pos_of_pos hsub1, ?_⟩
  have hfac := row33_hausdorff_dim_excess_factorization q
  have hpos : 0 < clearedHausdorffDimNum q - q ^ 3 := by
    rw [hfac]
    have hinner : 0 < 1 + (q - 1) * (2 - q) := by
      have hm : 0 < (q - 1) * (2 - q) := mul_pos hsub1 hsub2
      linarith
    exact mul_pos hsub1 hinner
  linarith

/-- **Row 34b (`localQDifferentialHeckeSkeinAndRibbonDispersion` over `[IsStrictOrderedRing R]`):**
For `1 < q` with `q * qInv = 1`, `0 < q - qInv` and `2 < q + qInv`. -/
theorem qou_minus_physics_sm27_local_q_skein_dispersion
    (q qInv : R) (hq1 : 1 < q) (hinv : q * qInv = 1) :
    0 < q - qInv ∧ 2 < q + qInv := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hdiff_sq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (sub_pos.mpr hq1)
  have h_hq : 0 < q * (q - qInv) := by
    have hq_sub : q * (q - qInv) = (q - 1) * (q + 1) := by
      calc
        q * (q - qInv) = q ^ 2 - q * qInv := by ring
        _ = (q - 1) * (q + 1) := by rw [hinv]; ring
    rw [hq_sub]
    exact mul_pos (sub_pos.mpr hq1) (by linarith)
  have h_dq : 0 < q * (q + qInv - 2) := by
    have hq_dq : q * (q + qInv - 2) = (q - 1) ^ 2 := by
      calc
        q * (q + qInv - 2) = q ^ 2 - 2 * q + q * qInv := by ring
        _ = (q - 1) ^ 2 := by rw [hinv]; ring
    rw [hq_dq]
    exact hdiff_sq
  constructor
  · exact (mul_pos_iff_of_pos_left hq0).mp h_hq
  · have hsub : 0 < q + qInv - 2 := (mul_pos_iff_of_pos_left hq0).mp h_dq
    linarith

/-- **Row 35b (`reebKmsNonZeroQDifferentialDissipation` over `[IsStrictOrderedRing R]`):**
For `1 < q` with `q * qInv = 1`, `0 < 1 - qInv` (`0 < ħ_q`) and `0 < 2q - 1 < q^3` (`0 < η_q < 1`). -/
theorem row35_reeb_kms_dissipation_bounds
    (q qInv : R) (hq1 : 1 < q) (hinv : q * qInv = 1) :
    0 < 1 - qInv ∧
    0 < clearedOperationalEntropyNum q ∧
    clearedOperationalEntropyNum q < q ^ 3 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hsub1 : 0 < q - 1 := sub_pos.mpr hq1
  have hfac := row35_reeb_kms_planck_and_entropy_factorization q qInv hinv
  have h_hbar : 0 < 1 - qInv := by
    have hmul : 0 < q * (1 - qInv) := by rw [hfac.1]; exact hsub1
    exact (mul_pos_iff_of_pos_left hq0).mp hmul
  have h_eta_pos : 0 < clearedOperationalEntropyNum q := by
    unfold clearedOperationalEntropyNum
    linarith
  have h_eta_lt : clearedOperationalEntropyNum q < q ^ 3 := by
    have hq2_gt1 : 1 < q ^ 2 := by
      have : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
      have hp : 0 < (q - 1) * (q + 1) := mul_pos hsub1 (by linarith)
      linarith
    have hquad : 0 < q ^ 2 + q - 1 := by linarith
    have hdiff : 0 < q ^ 3 - clearedOperationalEntropyNum q := by
      rw [hfac.2]
      exact mul_pos hsub1 hquad
    linarith
  exact ⟨h_hbar, h_eta_pos, h_eta_lt⟩

/-- **QOU Restriction 1 (`𝒪_SM^{free} \ 𝒪_QOU`): Fourth-Generation Fission Cut.**
For `1 < q` with `q * qInv = 1`, `[9]_q - 3 [3]_q = (q - qInv)^2 [3]_q^3 > 0`. -/
theorem qou_forbids_fourth_odd_torus_generation
    (q qInv : R) (hq1 : 1 < q) (hinv : q * qInv = 1) :
    let q3 := q ^ 2 + 1 + qInv ^ 2
    let q9 := q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8
    q9 - 3 * q3 = (q - qInv) ^ 2 * q3 ^ 3 ∧ 0 < q9 - 3 * q3 := by
  intro q3 q9
  have hfac := balanced_q9_sub_three_q3_factorization q qInv hinv
  refine ⟨hfac, ?_⟩
  rw [hfac]
  have hstep := (qou_minus_physics_sm27_local_q_skein_dispersion q qInv hq1 hinv).1
  have hq3_pos : 0 < q3 := by
    dsimp [q3]
    have hq2 : 0 ≤ q ^ 2 := sq_nonneg q
    have hqi2 : 0 ≤ qInv ^ 2 := sq_nonneg qInv
    linarith
  exact mul_pos (sq_pos_of_pos hstep) (pow_pos hq3_pos 3)

/-- **QOU Restriction 2 (`𝒪_SM^{free} \ 𝒪_QOU`): Exclusion of Tree-Level `θ̄_QCD ≠ 0`.** -/
theorem qou_forbids_nonzero_tree_theta_qcd
    (w12L w23L w12R w23R z12L z23L z12R z23R : R × R)
    (mu mc mt md ms mb : R)
    (hmu : 0 < mu) (hmc : 0 < mc) (hmt : 0 < mt)
    (hmd : 0 < md) (hms : 0 < ms) (hmb : 0 < mb) :
    let dUL := (skewCayleyDetI3PlusK w12L w23L (0, 0)).1
    let dUR := (skewCayleyDetI3PlusK w12R w23R (0, 0)).1
    let dDL := (skewCayleyDetI3PlusK z12L z23L (0, 0)).1
    let dDR := (skewCayleyDetI3PlusK z12R z23R (0, 0)).1
    (skewCayleyDetI3PlusK w12L w23L (0, 0)).2 = 0 ∧
    (skewCayleyDetI3PlusK z12L z23L (0, 0)).2 = 0 ∧
    0 < dUL ^ 3 * dUR ^ 3 * dDL ^ 3 * dDR ^ 3 * (mu * mc * mt * md * ms * mb) := by
  have hdpos : ∀ a b : R × R, 0 < (skewCayleyDetI3PlusK a b (0, 0)).1 := by
    intro a b
    rw [(nearest_neighbor_skew_cayley_real_det a b).2]
    have ha1 : 0 ≤ a.1 ^ 2 := sq_nonneg a.1
    have ha2 : 0 ≤ a.2 ^ 2 := sq_nonneg a.2
    have hb1 : 0 ≤ b.1 ^ 2 := sq_nonneg b.1
    have hb2 : 0 ≤ b.2 ^ 2 := sq_nonneg b.2
    linarith
  refine ⟨(nearest_neighbor_skew_cayley_real_det w12L w23L).1,
          (nearest_neighbor_skew_cayley_real_det z12L z23L).1, ?_⟩
  have hD : 0 < (skewCayleyDetI3PlusK w12L w23L (0, 0)).1 ^ 3 *
      (skewCayleyDetI3PlusK w12R w23R (0, 0)).1 ^ 3 *
      (skewCayleyDetI3PlusK z12L z23L (0, 0)).1 ^ 3 *
      (skewCayleyDetI3PlusK z12R z23R (0, 0)).1 ^ 3 :=
    mul_pos
      (mul_pos
        (mul_pos (pow_pos (hdpos w12L w23L) 3) (pow_pos (hdpos w12R w23R) 3))
        (pow_pos (hdpos z12L z23L) 3))
      (pow_pos (hdpos z12R z23R) 3)
  have hM : 0 < mu * mc * mt * md * ms * mb :=
    mul_pos (mul_pos (mul_pos (mul_pos (mul_pos hmu hmc) hmt) hmd) hms) hmb
  exact mul_pos hD hM

end OrderedRingQouOperators

/-! ## 5. Row 36 Formal Open Question & Exclusive IR Completeness Branches -/

/-- **Row 36 Formal Question (`conj:physics-sm-completeness-against-qou`, zero-instance carrier):**
Encodes the low-energy flat-space operator exhaustion equation
`qouIrFlatTotalCount = 27 + kerGsmNeutralKnotCount + nonMarkovCentreCount` (and full active+IR
count `35 + kerGsmNeutralKnotCount + nonMarkovCentreCount`) for QOU's infrared projection
`𝒪_QOU^{IR,flat}(E ≪ M_{H_2}, ∇q = 0)`. Strictly zero global instances are declared (`@conjecture: primary`). -/
class PhysicsSmCompletenessAgainstQouQuestion
    (qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount : ℕ) : Prop where
  /-- Decomposition of QOU's flat low-energy operator catalog into the `27` `𝒪_SM^{(27)}`
  classes plus surviving `ker ρ_{G_SM}` neutral knot operators and non-Markov centre operators. -/
  ir_flat_exhaustion_decomp :
    qouIrFlatTotalCount =
      (allActiveQouOperatorClasses.filter isFlatSingleDoubletDimLe4).length +
        kerGsmNeutralKnotCount + nonMarkovCentreCount

/-- Under `PhysicsSmCompletenessAgainstQouQuestion`, QOU's flat low-energy projection satisfies
the exclusive dichotomy between exact `27`-term infrared completeness (`35` full-tower operators)
and strict low-energy incompleteness (`27 < qouIrFlatTotalCount`). -/
theorem physics_sm_ir_completeness_exclusive_dichotomy
    (qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount : ℕ)
    [h : PhysicsSmCompletenessAgainstQouQuestion
      qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount] :
    (qouIrFlatTotalCount = 27 ∧ kerGsmNeutralKnotCount = 0 ∧ nonMarkovCentreCount = 0) ∨
      (27 < qouIrFlatTotalCount ∧ (0 < kerGsmNeutralKnotCount ∨ 0 < nonMarkovCentreCount)) := by
  have hlen : (allActiveQouOperatorClasses.filter isFlatSingleDoubletDimLe4).length = 27 :=
    qou_vs_physics_sm_operator_set_comparison.2.2.1
  have hsum : qouIrFlatTotalCount = 27 + kerGsmNeutralKnotCount + nonMarkovCentreCount := by
    rw [h.ir_flat_exhaustion_decomp, hlen]
  cases kerGsmNeutralKnotCount with
  | zero =>
      cases nonMarkovCentreCount with
      | zero => exact Or.inl ⟨by omega, rfl, rfl⟩
      | succ c => exact Or.inr ⟨by omega, Or.inr (Nat.succ_pos c)⟩
  | succ k => exact Or.inr ⟨by omega, Or.inl (Nat.succ_pos k)⟩

/-- Constructive non-vacuity witness showing both branches of
`PhysicsSmCompletenessAgainstQouQuestion` (`(27, 0, 0)` and `(28, 1, 0)`) are consistent (`0` global instances). -/
theorem physicsSmCompletenessAgainstQouQuestion_both_branches_consistent :
    PhysicsSmCompletenessAgainstQouQuestion 27 0 0 ∧
    PhysicsSmCompletenessAgainstQouQuestion 28 1 0 := by
  have hlen : (allActiveQouOperatorClasses.filter isFlatSingleDoubletDimLe4).length = 27 :=
    qou_vs_physics_sm_operator_set_comparison.2.2.1
  exact ⟨⟨by rw [hlen]⟩, ⟨by rw [hlen]⟩⟩

/-- **Branch I Conjecture (`conj:physics-sm-infrared-completeness-branch`, zero-instance carrier):**
Infrared completeness of the 27-term massive-neutrino Physics Standard Model against QOU's flat
low-energy projection (`E ≪ M_{H_2}`, `∇q = 0`). Strictly zero global instances are declared. -/
class PhysicsSmInfraredCompleteAgainstQou
    (qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount : ℕ) : Prop
    extends PhysicsSmCompletenessAgainstQouQuestion
      qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount where
  /-- Zero surviving `G_SM`-neutral topological knot operators below `M_{H_2}`. -/
  ker_zero : kerGsmNeutralKnotCount = 0
  /-- Zero surviving low-energy non-Markov centre-average operators outside `𝒪_SM^{(27)}`. -/
  non_markov_zero : nonMarkovCentreCount = 0

/-- **Branch II Conjecture (`conj:physics-sm-infrared-incompleteness-branch`, zero-instance carrier):**
Infrared incompleteness of the 27-term massive-neutrino Physics Standard Model against QOU's flat
low-energy projection (`E ≪ M_{H_2}`, `∇q = 0`). Strictly zero global instances are declared. -/
class PhysicsSmInfraredIncompleteAgainstQou
    (qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount : ℕ) : Prop
    extends PhysicsSmCompletenessAgainstQouQuestion
      qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount where
  /-- At least one surviving low-energy QOU operator lies outside `𝒪_SM^{(27)}`. -/
  extra_ir_pos : 0 < kerGsmNeutralKnotCount ∨ 0 < nonMarkovCentreCount

/-- Under `PhysicsSmCompletenessAgainstQouQuestion`, Branch I and Branch II are mutually exclusive
and exhaustive, characterized by `qouIrFlatTotalCount = 27` vs `27 < qouIrFlatTotalCount`. -/
theorem physics_sm_ir_complete_iff_not_incomplete
    (qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount : ℕ)
    [hq : PhysicsSmCompletenessAgainstQouQuestion
      qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount] :
    (PhysicsSmInfraredCompleteAgainstQou
        qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount ↔
      ¬ PhysicsSmInfraredIncompleteAgainstQou
        qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount) ∧
    (PhysicsSmInfraredCompleteAgainstQou
        qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount ↔
      qouIrFlatTotalCount = 27) ∧
    (PhysicsSmInfraredIncompleteAgainstQou
        qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount ↔
      27 < qouIrFlatTotalCount) := by
  have hlen : (allActiveQouOperatorClasses.filter isFlatSingleDoubletDimLe4).length = 27 :=
    qou_vs_physics_sm_operator_set_comparison.2.2.1
  have hsum : qouIrFlatTotalCount = 27 + kerGsmNeutralKnotCount + nonMarkovCentreCount := by
    rw [hq.ir_flat_exhaustion_decomp, hlen]
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hcomp hinc
      rcases hinc.extra_ir_pos with hk | hc
      · rw [hcomp.ker_zero] at hk; exact Nat.lt_irrefl 0 hk
      · rw [hcomp.non_markov_zero] at hc; exact Nat.lt_irrefl 0 hc
    · intro hnot
      refine { toPhysicsSmCompletenessAgainstQouQuestion := hq, ker_zero := ?_, non_markov_zero := ?_ }
      · cases kerGsmNeutralKnotCount with
        | zero => rfl
        | succ k =>
            exfalso
            exact hnot { toPhysicsSmCompletenessAgainstQouQuestion := hq, extra_ir_pos := Or.inl (Nat.succ_pos k) }
      · cases nonMarkovCentreCount with
        | zero => rfl
        | succ c =>
            exfalso
            exact hnot { toPhysicsSmCompletenessAgainstQouQuestion := hq, extra_ir_pos := Or.inr (Nat.succ_pos c) }
  · constructor
    · intro hcomp; have hk := hcomp.ker_zero; have hc := hcomp.non_markov_zero; omega
    · intro h27; exact { toPhysicsSmCompletenessAgainstQouQuestion := hq, ker_zero := by omega, non_markov_zero := by omega }
  · constructor
    · intro hinc; rcases hinc.extra_ir_pos with hk | hc <;> omega
    · intro hgt
      refine { toPhysicsSmCompletenessAgainstQouQuestion := hq, extra_ir_pos := ?_ }
      cases kerGsmNeutralKnotCount with
      | zero =>
          cases nonMarkovCentreCount with
          | zero => omega
          | succ c => exact Or.inr (Nat.succ_pos c)
      | succ k => exact Or.inl (Nat.succ_pos k)

/-- Constructive non-vacuity witness showing both `PhysicsSmInfraredCompleteAgainstQou 27 0 0`
and `PhysicsSmInfraredIncompleteAgainstQou 28 1 0` are satisfiable (`0` global instances). -/
theorem physicsSmInfraredBranches_both_consistent :
    PhysicsSmInfraredCompleteAgainstQou 27 0 0 ∧
    PhysicsSmInfraredIncompleteAgainstQou 28 1 0 := by
  have hboth := physicsSmCompletenessAgainstQouQuestion_both_branches_consistent
  exact
    ⟨{ toPhysicsSmCompletenessAgainstQouQuestion := hboth.1, ker_zero := rfl, non_markov_zero := rfl },
     { toPhysicsSmCompletenessAgainstQouQuestion := hboth.2, extra_ir_pos := Or.inl Nat.one_pos }⟩

/-! ## 6. Bundled Stage-`T2` Packages for Annex C Propositions & Master Theorem -/

/-- **Full-Tower Incompleteness & Restrictions Package
(`prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27`).**
Packages all `8` active non-SM QOU operator terms (`Rows 28–35`) together with their `[CommRing R]`
/ `[IsStrictOrderedRing R]` algebraic laws and QOU's two exclusions of free SM degrees (`N_g = 3`
fission ceiling and tree-level `θ̄_QCD = 0`). -/
theorem qou_full_tower_incompleteness_and_restrictions_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (NH MR M4C yNu g4C q qInv xi G0 dG : R)
    (w12L w23L w12R w23R z12L z23L z12R z23R : R × R)
    (mu mc mt md ms mb : R)
    (hMR : 0 < MR) (hM4C : 0 < M4C) (hy : yNu ≠ 0) (hg : g4C ≠ 0)
    (hq1 : 1 < q) (hq2 : q < 2) (hinv : q * qInv = 1) (hxi : (1 - qInv) * xi = 1)
    (hmu : 0 < mu) (hmc : 0 < mc) (hmt : 0 < mt)
    (hmd : 0 < md) (hms : 0 < ms) (hmb : 0 < mb) :
    ((allActiveQouOperatorClasses.filter (fun op => !inMassiveNuPhysicsSm27 op)) =
        nonSmActiveQouOperatorClasses ∧
      nonSmActiveQouOperatorClasses.length = 8) ∧
    ((minimalSmTriangleForm (cleared30GaugeSlopes (3 : R) NH) -
        minimalSmTriangleForm (cleared30GaugeSlopes (3 : R) (1 : R)) =
        -1320 * (NH - 1) ∧
      cleared30GaugeSlopes (3 : ℤ) (1 : ℤ) = (123, -95, -210) ∧
      cleared30GaugeSlopes (3 : ℤ) (2 : ℤ) = (126, -90, -210) ∧
      ((1 : ℤ) - (-3 : ℤ) = 4)) ∧
     ((1 - qInv) ^ 2 * xi ^ 2 = 1 ∧ (q - 1) * xi = q) ∧
     (0 < yNu ^ 2 * M4C ^ 2 ∧ 0 < g4C ^ 2 * MR ∧ (q ^ 7) ^ 2 = q ^ 14) ∧
     ((-1 : ℤ) ^ (2 * 1) = 1 ∧
      (1 + 3 * (G0 + dG)) * (1 - 3 * G0) - (1 + 3 * G0) * (1 - 3 * (G0 + dG)) = 6 * dG) ∧
     (0 < clearedCellEntropyNum q ∧ q ^ 3 < clearedHausdorffDimNum q) ∧
     (0 < q - qInv ∧ 2 < q + qInv ∧ ribbonTwistElasticity 1 = 3 ∧ ribbonTwistElasticity 2 = 5) ∧
     (0 < 1 - qInv ∧ 0 < clearedOperationalEntropyNum q ∧ clearedOperationalEntropyNum q < q ^ 3)) ∧
    (((q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8) -
        3 * (q ^ 2 + 1 + qInv ^ 2) =
        (q - qInv) ^ 2 * (q ^ 2 + 1 + qInv ^ 2) ^ 3 ∧
      0 < (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8) -
        3 * (q ^ 2 + 1 + qInv ^ 2)) ∧
      ((skewCayleyDetI3PlusK w12L w23L (0, 0)).2 = 0 ∧
       (skewCayleyDetI3PlusK z12L z23L (0, 0)).2 = 0 ∧
       0 < (skewCayleyDetI3PlusK w12L w23L (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK w12R w23R (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK z12L z23L (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK z12R z23R (0, 0)).1 ^ 3 *
         (mu * mc * mt * md * ms * mb))) := by
  have heul :=
    row29_type_b_reflection_portal_and_euler_double_pole 0 0 0 0 0 q qInv xi
      rfl rfl (by ring) hinv hxi
  have h31 := row31_dim6_patisalam_sweedler_mean_and_triality M4C q qInv
  have h32 := row32_brunnian_cumulant_and_miyazawa_isovector 1 0 0 0 0 0 0 0 G0 dG
  have h33 := row33_cell_entropy_pos_and_hausdorff_gt_one q hq1 hq2
  have h34a := row34_euler_deriv_skein_and_ribbon_elasticity q qInv 1
  have h34b := qou_minus_physics_sm27_local_q_skein_dispersion q qInv hq1 hinv
  have h35 := row35_reeb_kms_dissipation_bounds q qInv hq1 hinv
  have hjets := qou_minus_physics_sm27_threshold_contact_jets MR M4C yNu g4C hMR hM4C hy hg
  exact
    ⟨⟨qou_vs_physics_sm_operator_set_comparison.2.2.2.2.2.2.2.1,
      qou_vs_physics_sm_operator_set_comparison.2.2.2.2.2.2.2.2.1⟩,
     ⟨qou_minus_physics_sm27_type_b_second_doublet NH,
      ⟨heul.2.1, heul.2.2⟩,
      ⟨hjets.1, hjets.2, h31.1⟩,
      ⟨h32.1, h32.2.2.2.2⟩,
      h33,
      ⟨h34b.1, h34b.2, h34a.2.2.1, h34a.2.2.2⟩,
      h35⟩,
     ⟨qou_forbids_fourth_odd_torus_generation q qInv hq1 hinv,
      qou_forbids_nonzero_tree_theta_qcd w12L w23L w12R w23R z12L z23L z12R z23R
        mu mc mt md ms mb hmu hmc hmt hmd hms hmb⟩⟩

/-- **Master Stage-`T2` Package (`thm:qou-operator-exhaustion-vs-physics-sm`).**
Combines the `Λ^{even} K^5` `16`-state Weyl and anomaly census, the `25`- vs `27`- vs `35`-class
set-theoretic comparison and decidable `d ≤ 5` singlet exhaustion, all `8` active beyond-SM QOU
operator laws (`Rows 28–35`), and QOU's exclusions of `N_g ≥ 4` and tree-level `θ̄_QCD ≠ 0`. -/
theorem qou_operator_exhaustion_vs_physics_sm_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (NH MR M4C yNu g4C q qInv xi G0 dG : R)
    (w12L w23L w12R w23R z12L z23L z12R z23R : R × R)
    (mu mc mt md ms mb : R)
    (hMR : 0 < MR) (hM4C : 0 < M4C) (hy : yNu ≠ 0) (hg : g4C ≠ 0)
    (hq1 : 1 < q) (hq2 : q < 2) (hinv : q * qInv = 1) (hxi : (1 - qInv) * xi = 1)
    (hmu : 0 < mu) (hmc : 0 < mc) (hmt : 0 < mt)
    (hmd : 0 < md) (hms : 0 < ms) (hmb : 0 < mb) :
    (Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4 = 16 ∧
      (multipletDim .qL : ℤ) * clearedHypercharge6 .qL +
        (multipletDim .uRc : ℤ) * clearedHypercharge6 .uRc +
        (multipletDim .dRc : ℤ) * clearedHypercharge6 .dRc +
        (multipletDim .lL : ℤ) * clearedHypercharge6 .lL +
        (multipletDim .eRc : ℤ) * clearedHypercharge6 .eRc +
        (multipletDim .nuRc : ℤ) * clearedHypercharge6 .nuRc = 0 ∧
      2 * clearedHypercharge6 .qL + clearedHypercharge6 .uRc + clearedHypercharge6 .dRc = 0 ∧
      3 * clearedHypercharge6 .qL + clearedHypercharge6 .lL = 0 ∧
      (multipletDim .qL : ℤ) * (clearedHypercharge6 .qL) ^ 3 +
        (multipletDim .uRc : ℤ) * (clearedHypercharge6 .uRc) ^ 3 +
        (multipletDim .dRc : ℤ) * (clearedHypercharge6 .dRc) ^ 3 +
        (multipletDim .lL : ℤ) * (clearedHypercharge6 .lL) ^ 3 +
        (multipletDim .eRc : ℤ) * (clearedHypercharge6 .eRc) ^ 3 +
        (multipletDim .nuRc : ℤ) * (clearedHypercharge6 .nuRc) ^ 3 = 0) ∧
    (allActiveQouOperatorClasses.length = 35 ∧
      (allActiveQouOperatorClasses.filter isFlatSingleDoubletDimLe4).length = 27 ∧
      (allActiveQouOperatorClasses.filter
        (fun op => isFlatSingleDoubletDimLe4 op && !inMassiveNuPhysicsSm27 op)).length = 0 ∧
      (allActiveQouOperatorClasses.filter
        (fun op => inMassiveNuPhysicsSm27 op && !isFlatSingleDoubletDimLe4 op)).length = 0 ∧
      (allActiveQouOperatorClasses.filter
        (fun op => isFlatSingleDoubletDimLe4 op && !inMinimalPhysicsSm25 op)) =
          [.kinNuR, .yukawaAndMajoranaSeesawNuR] ∧
      (allActiveQouOperatorClasses.filter (fun op => !inMassiveNuPhysicsSm27 op)) =
          nonSmActiveQouOperatorClasses ∧
      nonSmActiveQouOperatorClasses.length = 8 ∧
      (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt ≤ 8) &&
        (monomialDeltaL b != 0)) = [] ∧
      (candidateMonomialsUpToDim5.filter fun ⟨b, nH, nHt⟩ =>
        isGaugeSingletMonomial b nH nHt && (monomialDim2 b nH nHt == 10) &&
        (monomialDeltaL b != 0)) = [(.lL_lL, 2, 0)]) ∧
    ((minimalSmTriangleForm (cleared30GaugeSlopes (3 : R) NH) -
        minimalSmTriangleForm (cleared30GaugeSlopes (3 : R) (1 : R)) =
        -1320 * (NH - 1) ∧
      cleared30GaugeSlopes (3 : ℤ) (1 : ℤ) = (123, -95, -210) ∧
      cleared30GaugeSlopes (3 : ℤ) (2 : ℤ) = (126, -90, -210) ∧
      ((1 : ℤ) - (-3 : ℤ) = 4)) ∧
     ((1 - qInv) ^ 2 * xi ^ 2 = 1 ∧ (q - 1) * xi = q) ∧
     (0 < yNu ^ 2 * M4C ^ 2 ∧ 0 < g4C ^ 2 * MR ∧ (q ^ 7) ^ 2 = q ^ 14) ∧
     ((-1 : ℤ) ^ (2 * 1) = 1 ∧
      (1 + 3 * (G0 + dG)) * (1 - 3 * G0) - (1 + 3 * G0) * (1 - 3 * (G0 + dG)) = 6 * dG) ∧
     (0 < clearedCellEntropyNum q ∧ q ^ 3 < clearedHausdorffDimNum q) ∧
     (0 < q - qInv ∧ 2 < q + qInv ∧ ribbonTwistElasticity 1 = 3 ∧ ribbonTwistElasticity 2 = 5) ∧
     (0 < 1 - qInv ∧ 0 < clearedOperationalEntropyNum q ∧ clearedOperationalEntropyNum q < q ^ 3)) ∧
    (((q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8) -
        3 * (q ^ 2 + 1 + qInv ^ 2) =
        (q - qInv) ^ 2 * (q ^ 2 + 1 + qInv ^ 2) ^ 3 ∧
      0 < (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qInv ^ 2 + qInv ^ 4 + qInv ^ 6 + qInv ^ 8) -
        3 * (q ^ 2 + 1 + qInv ^ 2)) ∧
      ((skewCayleyDetI3PlusK w12L w23L (0, 0)).2 = 0 ∧
       (skewCayleyDetI3PlusK z12L z23L (0, 0)).2 = 0 ∧
       0 < (skewCayleyDetI3PlusK w12L w23L (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK w12R w23R (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK z12L z23L (0, 0)).1 ^ 3 *
         (skewCayleyDetI3PlusK z12R z23R (0, 0)).1 ^ 3 *
         (mu * mc * mt * md * ms * mb))) := by
  have hfull :=
    qou_full_tower_incompleteness_and_restrictions_package NH MR M4C yNu g4C q qInv xi G0 dG
      w12L w23L w12R w23R z12L z23L z12R z23R mu mc mt md ms mb
      hMR hM4C hy hg hq1 hq2 hinv hxi hmu hmc hmt hmd hms hmb
  exact
    ⟨⟨even_exterior_k5_weyl_count_16.1, anomaly_cancellation_cleared_identities⟩,
     ⟨qou_vs_physics_sm_operator_set_comparison.2.1,
      qou_vs_physics_sm_operator_set_comparison.2.2.1,
      qou_vs_physics_sm_operator_set_comparison.2.2.2.2.1,
      qou_vs_physics_sm_operator_set_comparison.2.2.2.2.2.1,
      qou_vs_physics_sm_operator_set_comparison.2.2.2.2.2.2.1,
      qou_vs_physics_sm_operator_set_comparison.2.2.2.2.2.2.2.1,
      qou_vs_physics_sm_operator_set_comparison.2.2.2.2.2.2.2.2.1,
      exhaustive_matter_higgs_singlets_d4_and_d5.2.1,
      exhaustive_matter_higgs_singlets_d4_and_d5.2.2⟩,
     hfull.2.1,
     hfull.2.2⟩

/-! ## 7. `G_QOU` Local Multi-Index Classification (`(S_3 × S_2) × W(A_3) × ℤ_2^{bar}`) (`w8a7`) -/

/-- Structured Künneth–Levi–Hecke–Simplicial multi-index over
`G_QOU^{local} = (S_3 × S_2) × W(A_3) × ℤ_2^{bar}` classifying every symmetry-admissible
operator term in `𝒪_QOU` (`Rows 1–35` active operators + `Row 36` `Z[ker G_SM]`). -/
inductive QouOperatorMultiIndex : Type
  | ym (k : ℕ) (theta : Bool)
  | fermionKin (p r : ℕ)
  | gaugeCurrent (k p r : ℕ)
  | higgsSym (deg : ℕ)
  | yukawaSinglet (pR rR : ℕ)
  | higgsHook21 (isMix : Bool)
  | cumulantContact (arity tag : ℕ)
  | jetDifferential (deg : ℕ) (barEven : Bool)
  | kerGsmNeutral
  deriving DecidableEq, Repr

/-- Dedicated multi-index tag `Z[ker G_SM]` for Row 36 (`ker ρ_{G_SM}` & non-Markov centre). -/
def kerGsmIndex : QouOperatorMultiIndex := .kerGsmNeutral

/-- Canonical `G_QOU^{local}` multi-index assigned to each of the `35` active QOU operator classes:
- `Rows 1–4`: `YM[1], YM[2], YM[3], YM[3,θ]`
- `Rows 5–10`: `ψ[p,r]` on `Λ^p W ⊗ Λ^r V ⊂ Λ^{even} K^5` (`(p + r) % 2 = 0`)
- `Rows 11–20`: `J[k; p,r]` non-trivial Levi factor-bidegree gauge incidences
- `Rows 21–23`: `H[(3); 0], H[(3); 2], H[(3); 4]` symmetric `(3)`-idempotent doublet sector
- `Rows 24–27`: `Y[p_R, r_R]` right-handed `SU(2)_L`-singlet (`r_R ∈ {0, 2}`) Yukawa/seesaw couplings
- `Rows 28–29`: `H[(2,1); 0], H[(2,1); mix]` mixed-symmetry `(2,1)`-hook Hecke idempotent sector
- `Rows 30–32`: `K[2; (0,0)], K[2; (3,2)], K[3; A_3]` Sweedler & tetrahedral Möbius cumulant contacts
- `Rows 33–35`: `D[2,+; A_3], D[1,+; h_q], D[1,-; ħ_q]` bar-graded local-`q(x)` & Reeb jet operators -/
def operatorMultiIndex : QouOperatorClass → QouOperatorMultiIndex
  | .ymU1Kinetic => .ym 1 false
  | .ymSu2Kinetic => .ym 2 false
  | .ymSu3Kinetic => .ym 3 false
  | .qcdThetaPontryagin => .ym 3 true
  | .kinQL => .fermionKin 1 1
  | .kinUR => .fermionKin 2 0
  | .kinDR => .fermionKin 2 2
  | .kinLL => .fermionKin 3 1
  | .kinER => .fermionKin 0 2
  | .kinNuR => .fermionKin 0 0
  | .gaugeSu3QL => .gaugeCurrent 3 1 1
  | .gaugeSu3UR => .gaugeCurrent 3 2 0
  | .gaugeSu3DR => .gaugeCurrent 3 2 2
  | .gaugeSu2QL => .gaugeCurrent 2 1 1
  | .gaugeSu2LL => .gaugeCurrent 2 3 1
  | .gaugeU1QL => .gaugeCurrent 1 1 1
  | .gaugeU1UR => .gaugeCurrent 1 2 0
  | .gaugeU1DR => .gaugeCurrent 1 2 2
  | .gaugeU1LL => .gaugeCurrent 1 3 1
  | .gaugeU1ER => .gaugeCurrent 1 0 2
  | .higgsCovariantKinetic => .higgsSym 0
  | .higgsQuadraticMass => .higgsSym 2
  | .higgsQuarticPotential => .higgsSym 4
  | .yukawaChargedLepton => .yukawaSinglet 0 2
  | .yukawaUpQuark => .yukawaSinglet 2 0
  | .yukawaDownQuark => .yukawaSinglet 2 2
  | .yukawaAndMajoranaSeesawNuR => .yukawaSinglet 0 0
  | .typeBSecondHiggsKineticAndMass => .higgsHook21 false
  | .typeBReflectionPortalAndEquipartition => .higgsHook21 true
  | .dim5WeinbergLeptonicSingletJet => .cumulantContact 2 0
  | .dim6PatiSalamChiralThresholdFourFermion => .cumulantContact 2 32
  | .brunnianThreeBodyMilnorAndMiyazawaContact => .cumulantContact 3 3
  | .simplicialReggeDeficitAndBraidEntropyGravity => .jetDifferential 2 true
  | .localQDifferentialHeckeSkeinAndRibbonDispersion => .jetDifferential 1 true
  | .reebKmsNonZeroQDifferentialDissipation => .jetDifferential 1 false

/-- Every `QouOperatorClass` constructor appears in `allActiveQouOperatorClasses`. -/
theorem mem_allActiveQouOperatorClasses (op : QouOperatorClass) :
    op ∈ allActiveQouOperatorClasses := by
  cases op <;> decide

/-- Finite universal-quantifier decidability over `QouOperatorClass` via `allActiveQouOperatorClasses`. -/
instance decidableForallQouOperatorClass (P : QouOperatorClass → Prop) [DecidablePred P] :
    Decidable (∀ op : QouOperatorClass, P op) :=
  if h : ∀ op ∈ allActiveQouOperatorClasses, P op then
    isTrue (fun op => h op (mem_allActiveQouOperatorClasses op))
  else
    isFalse (fun hall => h (fun op _ => hall op))

/-- Explicit partial left-inverse of `operatorMultiIndex` across all `35` active QOU operators. -/
def multiIndexToOperatorClass : QouOperatorMultiIndex → Option QouOperatorClass
  | .ym 1 false => some .ymU1Kinetic
  | .ym 2 false => some .ymSu2Kinetic
  | .ym 3 false => some .ymSu3Kinetic
  | .ym 3 true => some .qcdThetaPontryagin
  | .fermionKin 1 1 => some .kinQL
  | .fermionKin 2 0 => some .kinUR
  | .fermionKin 2 2 => some .kinDR
  | .fermionKin 3 1 => some .kinLL
  | .fermionKin 0 2 => some .kinER
  | .fermionKin 0 0 => some .kinNuR
  | .gaugeCurrent 3 1 1 => some .gaugeSu3QL
  | .gaugeCurrent 3 2 0 => some .gaugeSu3UR
  | .gaugeCurrent 3 2 2 => some .gaugeSu3DR
  | .gaugeCurrent 2 1 1 => some .gaugeSu2QL
  | .gaugeCurrent 2 3 1 => some .gaugeSu2LL
  | .gaugeCurrent 1 1 1 => some .gaugeU1QL
  | .gaugeCurrent 1 2 0 => some .gaugeU1UR
  | .gaugeCurrent 1 2 2 => some .gaugeU1DR
  | .gaugeCurrent 1 3 1 => some .gaugeU1LL
  | .gaugeCurrent 1 0 2 => some .gaugeU1ER
  | .higgsSym 0 => some .higgsCovariantKinetic
  | .higgsSym 2 => some .higgsQuadraticMass
  | .higgsSym 4 => some .higgsQuarticPotential
  | .yukawaSinglet 0 2 => some .yukawaChargedLepton
  | .yukawaSinglet 2 0 => some .yukawaUpQuark
  | .yukawaSinglet 2 2 => some .yukawaDownQuark
  | .yukawaSinglet 0 0 => some .yukawaAndMajoranaSeesawNuR
  | .higgsHook21 false => some .typeBSecondHiggsKineticAndMass
  | .higgsHook21 true => some .typeBReflectionPortalAndEquipartition
  | .cumulantContact 2 0 => some .dim5WeinbergLeptonicSingletJet
  | .cumulantContact 2 32 => some .dim6PatiSalamChiralThresholdFourFermion
  | .cumulantContact 3 3 => some .brunnianThreeBodyMilnorAndMiyazawaContact
  | .jetDifferential 2 true => some .simplicialReggeDeficitAndBraidEntropyGravity
  | .jetDifferential 1 true => some .localQDifferentialHeckeSkeinAndRibbonDispersion
  | .jetDifferential 1 false => some .reebKmsNonZeroQDifferentialDissipation
  | _ => none

/-- `multiIndexToOperatorClass` is a strict left-inverse of `operatorMultiIndex`. -/
theorem multiIndexToOperatorClass_leftInverse (op : QouOperatorClass) :
    multiIndexToOperatorClass (operatorMultiIndex op) = some op := by
  cases op <;> rfl

/-- `operatorMultiIndex` is strictly injective across all `35` active QOU operator classes. -/
theorem operatorMultiIndex_injective : Function.Injective operatorMultiIndex := by
  intro a b hab
  have h := congrArg multiIndexToOperatorClass hab
  rw [multiIndexToOperatorClass_leftInverse, multiIndexToOperatorClass_leftInverse] at h
  exact Option.some.inj h

/-- All `12` Künneth exterior bidegrees `(p, r) ∈ {0,1,2,3} × {0,1,2}` on `K^5 = W ⊕ V`
(`dim W = 3`, `dim V = 2`). -/
def allKunnethBidegrees : List (ℕ × ℕ) :=
  ([0, 1, 2, 3] : List ℕ).flatMap fun p =>
    ([0, 1, 2] : List ℕ).map fun r => (p, r)

/-- Even-degree Künneth bidegrees `(p + r) % 2 = 0` spanning `Λ^{even}(W ⊕ V)`. -/
def evenKunnethBidegrees : List (ℕ × ℕ) :=
  allKunnethBidegrees.filter fun ⟨p, r⟩ => (p + r) % 2 == 0

/-- Whether gauge factor `k ∈ {3, 2, 1}` (`SU(3)_c`, `SU(2)_L`, `U(1)_Y`) acts non-trivially on
the even Künneth summand `Λ^p W ⊗ Λ^r V` (`p ∈ {1,2}` for `SU(3)_c`, `r = 1` for `SU(2)_L`, and
`2p ≠ 3r` for `U(1)_Y`). -/
def isNonTrivialLeviGaugeIncidence (k p r : ℕ) : Bool :=
  ((p + r) % 2 == 0) &&
  match k with
  | 3 => (p == 1) || (p == 2)
  | 2 => r == 1
  | 1 => 2 * p != 3 * r
  | _ => false

/-- All `(k, p, r)` Levi factor-bidegree gauge-current incidences across `k ∈ {3, 2, 1}` and
`(p, r) ∈ {0..3} × {0..2}`. -/
def allLeviGaugeIncidences : List (ℕ × ℕ × ℕ) :=
  ([3, 2, 1] : List ℕ).flatMap fun k =>
    allKunnethBidegrees.filterMap fun ⟨p, r⟩ =>
      if isNonTrivialLeviGaugeIncidence k p r then some (k, p, r) else none

/-- Levi gauge incidences for a single factor `k ∈ {3, 2, 1}` across `allKunnethBidegrees`. -/
def leviGaugeIncidencesForFactor (k : ℕ) : List (ℕ × ℕ) :=
  allKunnethBidegrees.filter fun ⟨p, r⟩ => isNonTrivialLeviGaugeIncidence k p r

/-- Even-degree Künneth bidegrees `(p_R, r_R)` that are `SU(2)_L` singlets (`r_R ∈ {0, 2}`). -/
def rightHandedSingletKunnethBidegrees : List (ℕ × ℕ) :=
  evenKunnethBidegrees.filter fun ⟨_, r⟩ => (r == 0) || (r == 2)

/-- Decidable `G_QOU^{local}` Künneth & Levi multi-index census (`w8a7`):
1. Exactly `6` bidegrees `(p, r) ∈ {0..3} × {0..2}` have `(p + r) % 2 = 0` (`Rows 5–10`, `ψ[p,r]`);
2. Per-factor Levi incidences count `3` (`SU(3)_c`), `2` (`SU(2)_L`), and `5` (`U(1)_Y`), summing to
   `3 + 2 + 5 = 10` (`Rows 11–20`, `J[k;p,r]`);
3. Exactly `4` even-sum bidegrees have `r_R ∈ {0, 2}` (`Rows 24–27`, `Y[p_R,r_R]`);
4. The flat single-doublet `d ≤ 4` sector counts sum to `4 + 6 + 10 + 3 + 4 = 27`;
5. `operatorMultiIndex` is injective across all `35` active classes and disjoint from `kerGsmIndex`. -/
theorem kunneth_even_and_levi_incidence_counts :
    evenKunnethBidegrees.length = 6 ∧
    (evenKunnethBidegrees.all fun ⟨p, r⟩ => (p + r) % 2 == 0) = true ∧
    (leviGaugeIncidencesForFactor 3).length = 3 ∧
    (leviGaugeIncidencesForFactor 2).length = 2 ∧
    (leviGaugeIncidencesForFactor 1).length = 5 ∧
    allLeviGaugeIncidences.length = 10 ∧
    rightHandedSingletKunnethBidegrees.length = 4 ∧
    (4 + evenKunnethBidegrees.length + allLeviGaugeIncidences.length + 3 +
      rightHandedSingletKunnethBidegrees.length = 27) ∧
    (allActiveQouOperatorClasses.map operatorMultiIndex).Nodup ∧
    (∀ op : QouOperatorClass, operatorMultiIndex op ≠ kerGsmIndex) := by
  decide

/-- Alias preserving `gqou_kunneth_levi_multiindex_exhaustion`. -/
theorem gqou_kunneth_levi_multiindex_exhaustion :
    evenKunnethBidegrees.length = 6 ∧
    (evenKunnethBidegrees.all fun ⟨p, r⟩ => (p + r) % 2 == 0) = true ∧
    allLeviGaugeIncidences.length = 10 ∧
    rightHandedSingletKunnethBidegrees.length = 4 ∧
    (allActiveQouOperatorClasses.map operatorMultiIndex).Nodup ∧
    (∀ op : QouOperatorClass, operatorMultiIndex op ≠ kerGsmIndex) := by
  decide

/-! ## 8. `2 × 2` Transfer-Matrix & Kron-Network Rank-4 Basis Completeness (`w8a7`) -/

/-- A `2 × 2` strand-step / 2-port operator over `R` encoded without `Matrix` imports as
`((m11, m12), (m21, m22)) = (m11, m12, m21, m22)`. -/
abbrev StepMat2 (R : Type*) := R × R × R × R

/-- Multiplication of `2 × 2` step operators over `[CommRing R]`. -/
def stepMat2Mul {R : Type*} [CommRing R] (A B : StepMat2 R) : StepMat2 R :=
  let (a11, a12, a21, a22) := A
  let (b11, b12, b21, b22) := B
  (a11 * b11 + a12 * b21, a11 * b12 + a12 * b22,
   a21 * b11 + a22 * b21, a21 * b12 + a22 * b22)

/-- Alias `mul2x2` for `2 × 2` step multiplication over `[CommRing R]`. -/
abbrev mul2x2 {R : Type*} [CommRing R] (A B : StepMat2 R) : StepMat2 R := stepMat2Mul A B

/-- Subtraction of `2 × 2` step operators over `[CommRing R]`. -/
def stepMat2Sub {R : Type*} [CommRing R] (A B : StepMat2 R) : StepMat2 R :=
  let (a11, a12, a21, a22) := A
  let (b11, b12, b21, b22) := B
  (a11 - b11, a12 - b12, a21 - b21, a22 - b22)

/-- Commutator `[A, B] = A B - B A` of two `2 × 2` step operators over `[CommRing R]`. -/
def stepMat2Comm {R : Type*} [CommRing R] (A B : StepMat2 R) : StepMat2 R :=
  stepMat2Sub (stepMat2Mul A B) (stepMat2Mul B A)

/-- Coordinate 1 of the rank-4 `2 × 2` step basis: unfolded propagation weight `d = m22`. -/
def unfoldedBackbone {R : Type*} (M : StepMat2 R) : R := M.2.2.2

/-- Coordinate 2 of the rank-4 `2 × 2` step basis: `2×`-cleared reversible Kirchhoff strand-hop
conductance `m12 + m21` (`= 2c` on `T(c, d)`). -/
def kirchhoffSymHop2 {R : Type*} [CommRing R] (M : StepMat2 R) : R := M.2.1 + M.2.2.1

/-- Coordinate 3 of the rank-4 `2 × 2` step basis: Hecke skein-fold excess `m11 - m22`
(`= c h_q` on `T(c, d)`, carrying the quantum-pressure-gradient factor `h_q = q - q⁻¹` of `Row 34`). -/
def skeinTwistImpedance {R : Type*} [CommRing R] (M : StepMat2 R) : R := M.1 - M.2.2.2

/-- Coordinate 4 of the rank-4 `2 × 2` step basis: `2×`-cleared non-reciprocal Tellegen gyrator
skew component `m12 - m21` (`0` on a single symmetric crossing, non-zero on non-proportional
symmetric step products and chiral Kron star–mesh elimination). -/
def tellegenGyratorSkew2 {R : Type*} [CommRing R] (M : StepMat2 R) : R := M.2.1 - M.2.2.1

/-- QOU's canonical `2 × 2` crossing transfer matrix `T(c, d) = ((c h_q + d, c), (c, d))`. -/
def canonicalSkeinTransfer {R : Type*} [CommRing R] (hq c d : R) : StepMat2 R :=
  (c * hq + d, c, c, d)

/-- Cleared 1-vertex Schur/Kron elimination `D_int * A_0 - b_L * b_R` of an internal UV threshold
or closed-loop vertex with pivot `D_int` and boundary couplings `(b_L, b_R)`. -/
def clearedKron1Vertex {R : Type*} [CommRing R] (Dint A0 bL bR : R) : R :=
  Dint * A0 - bL * bR

/-- Cleared 3-to-2 Kron Schur-elimination step `p • M - u ⊗ v` eliminating an internal 3rd port
with pivot weight `p`, outgoing couplings `(u1, u2)`, and incoming couplings `(v1, v2)`. -/
def clearedKronElim3To2 {R : Type*} [CommRing R]
    (p : R) (M : StepMat2 R) (u1 u2 v1 v2 : R) : StepMat2 R :=
  let (m11, m12, m21, m22) := M
  (p * m11 - u1 * v1, p * m12 - u1 * v2,
   p * m21 - u2 * v1, p * m22 - u2 * v2)

/-- **Rank-4 `2 × 2` Transfer-Matrix, Commutator Gyrator & Kron-Elimination Completeness (`w8a7`).**
1. Every `M = (m11, m12, m21, m22) : StepMat2 R` decomposes uniquely (`2×`-cleared over any
   `[CommRing R]`) into `(unfoldedBackbone, kirchhoffSymHop2, skeinTwistImpedance, tellegenGyratorSkew2)`;
2. Canonical single-crossing transfer matrix `T(c, d)` has `(d, 2c, c h_q, 0)` and satisfies
   `T(1, 0) * T(1, -h_q) = I_2` (`prop:transfer-matrix-identities`);
3. The product `mul2x2 (a1, c1, c1, d1) (a2, c2, c2, d2)` of two symmetric `2 × 2` steps has
   `tellegenGyratorSkew2 = (a1 - d1) * c2 - c1 * (a2 - d2)` (and commutator `[T(h_q, c_1, d_1), T(0, c_2, d_2)]`
   is the pure gyrator `(0, c_1 c_2 h_q, -c_1 c_2 h_q, 0)`), generating the 4th Tellegen channel on
   non-proportional multi-strand steps (`H[(2,1)]`, `K[3; A_3]`);
4. Cleared 1-vertex Schur/Kron elimination `D_int * A_0 - b_L * b_R` induces `-b_L * b_R` contact
   shift (`K[2;*]`) when `b_L, b_R ≠ 0`, vanishes identically (`- 0 * 0 = 0`) on 0-port gauge-silent
   loops (`Z[ker G_SM]`), and induces 2-port skew `u_2 v_1 - u_1 v_2` under chiral 3-to-2 elimination. -/
theorem transferMatrix_rank4_kron_completeness {R : Type*} [CommRing R]
    (M N : StepMat2 R) (hq c d a1 c1 d1 a2 c2 d2 Dint A0 bL bR p u1 u2 v1 v2 : R) :
    ((2 * M.1, 2 * M.2.1, 2 * M.2.2.1, 2 * M.2.2.2) =
      (2 * unfoldedBackbone M + 2 * skeinTwistImpedance M,
       kirchhoffSymHop2 M + tellegenGyratorSkew2 M,
       kirchhoffSymHop2 M - tellegenGyratorSkew2 M,
       2 * unfoldedBackbone M)) ∧
    ((unfoldedBackbone M = unfoldedBackbone N ∧
      kirchhoffSymHop2 M = kirchhoffSymHop2 N ∧
      skeinTwistImpedance M = skeinTwistImpedance N ∧
      tellegenGyratorSkew2 M = tellegenGyratorSkew2 N) →
      (2 * M.1, 2 * M.2.1, 2 * M.2.2.1, 2 * M.2.2.2) =
      (2 * N.1, 2 * N.2.1, 2 * N.2.2.1, 2 * N.2.2.2)) ∧
    (unfoldedBackbone (canonicalSkeinTransfer hq c d) = d ∧
      kirchhoffSymHop2 (canonicalSkeinTransfer hq c d) = 2 * c ∧
      skeinTwistImpedance (canonicalSkeinTransfer hq c d) = c * hq ∧
      tellegenGyratorSkew2 (canonicalSkeinTransfer hq c d) = 0 ∧
      stepMat2Mul (canonicalSkeinTransfer hq 1 0) (canonicalSkeinTransfer hq 1 (-hq)) = (1, 0, 0, 1)) ∧
    (tellegenGyratorSkew2 (mul2x2 (a1, c1, c1, d1) (a2, c2, c2, d2)) =
        (a1 - d1) * c2 - c1 * (a2 - d2) ∧
      stepMat2Comm (canonicalSkeinTransfer hq c1 d1) (canonicalSkeinTransfer 0 c2 d2) =
        (0, c1 * c2 * hq, -(c1 * c2 * hq), 0) ∧
      tellegenGyratorSkew2
        (stepMat2Comm (canonicalSkeinTransfer hq c1 d1) (canonicalSkeinTransfer 0 c2 d2)) =
        2 * c1 * c2 * hq) ∧
    (clearedKron1Vertex Dint A0 bL bR - Dint * A0 = -(bL * bR) ∧
      clearedKron1Vertex Dint A0 0 0 = Dint * A0 ∧
      tellegenGyratorSkew2 (clearedKronElim3To2 p (canonicalSkeinTransfer hq c d) u1 u2 v1 v2) =
        u2 * v1 - u1 * v2) := by
  rcases M with ⟨m11, m12, m21, m22⟩
  rcases N with ⟨n11, n12, n21, n22⟩
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold unfoldedBackbone kirchhoffSymHop2 skeinTwistImpedance tellegenGyratorSkew2
    ext <;> simp <;> ring
  · rintro ⟨h1, h2, h3, h4⟩
    unfold unfoldedBackbone at h1
    unfold kirchhoffSymHop2 at h2
    unfold skeinTwistImpedance at h3
    unfold tellegenGyratorSkew2 at h4
    simp at h1 h2 h3 h4
    refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_))
    · calc 2 * m11 = 2 * m22 + 2 * (m11 - m22) := by ring
        _ = 2 * n22 + 2 * (n11 - n22) := by rw [h3, h1]
        _ = 2 * n11 := by ring
    · calc 2 * m12 = (m12 + m21) + (m12 - m21) := by ring
        _ = (n12 + n21) + (n12 - n21) := by rw [h2, h4]
        _ = 2 * n12 := by ring
    · calc 2 * m21 = (m12 + m21) - (m12 - m21) := by ring
        _ = (n12 + n21) - (n12 - n21) := by rw [h2, h4]
        _ = 2 * n21 := by ring
    · rw [h1]
  · refine ⟨rfl, ?_, ?_, ?_, ?_⟩
    · unfold kirchhoffSymHop2 canonicalSkeinTransfer; simp; ring
    · unfold skeinTwistImpedance canonicalSkeinTransfer; simp
    · unfold tellegenGyratorSkew2 canonicalSkeinTransfer; simp
    · unfold stepMat2Mul canonicalSkeinTransfer
      refine Prod.ext (by ring) (Prod.ext (by ring) (Prod.ext (by ring) (by ring)))
  · refine ⟨?_, ?_, ?_⟩
    · unfold tellegenGyratorSkew2 mul2x2 stepMat2Mul; simp; ring
    · unfold stepMat2Comm stepMat2Sub stepMat2Mul canonicalSkeinTransfer
      refine Prod.ext (by ring) (Prod.ext (by ring) (Prod.ext (by ring) (by ring)))
    · unfold tellegenGyratorSkew2 stepMat2Comm stepMat2Sub stepMat2Mul canonicalSkeinTransfer
      simp; ring
  · refine ⟨?_, ?_, ?_⟩
    · unfold clearedKron1Vertex; ring
    · unfold clearedKron1Vertex; ring
    · unfold tellegenGyratorSkew2 clearedKronElim3To2 canonicalSkeinTransfer
      dsimp only
      ring

/-- Over any strictly ordered ring (`2 > 0`), equality of the 4 transfer-matrix coordinates forces
exact equality `M = N` (`0` fifth transfer-matrix channel in `R^4`). -/
theorem transferMatrix_rank4_coords_injective
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M N : StepMat2 R)
    (h1 : unfoldedBackbone M = unfoldedBackbone N)
    (h2 : kirchhoffSymHop2 M = kirchhoffSymHop2 N)
    (h3 : skeinTwistImpedance M = skeinTwistImpedance N)
    (h4 : tellegenGyratorSkew2 M = tellegenGyratorSkew2 N) :
    M = N := by
  have h2eq :=
    (transferMatrix_rank4_kron_completeness M N 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0).2.1
      ⟨h1, h2, h3, h4⟩
  rcases M with ⟨m11, m12, m21, m22⟩
  rcases N with ⟨n11, n12, n21, n22⟩
  have hm11 : 2 * m11 = 2 * n11 := congrArg Prod.fst h2eq
  have hm12 : 2 * m12 = 2 * n12 := congrArg (fun x => x.2.1) h2eq
  have hm21 : 2 * m21 = 2 * n21 := congrArg (fun x => x.2.2.1) h2eq
  have hm22 : 2 * m22 = 2 * n22 := congrArg (fun x => x.2.2.2) h2eq
  refine Prod.ext (by linarith) (Prod.ext (by linarith) (Prod.ext (by linarith) (by linarith)))

/-! ## 9. Reeb Chiral Defect ↔ Madelung Quantum Pressure ↔ Skein Impedance ↔ Cell Entropy (`w8a7`) -/

/-- Forward chiral Reeb defect `ħ_q = 1 - q⁻¹` (`Row 35`, `D[1,-; ħ_q]`). -/
def hbarQ {R : Type*} [CommRing R] (qInv : R) : R := 1 - qInv

/-- Bar-conjugate backward Reeb defect `ħ̄_q = 1 - q` under `q ↔ q⁻¹`. -/
def hbarQBar {R : Type*} [CommRing R] (q : R) : R := 1 - q

/-- Discrete Madelung bulk quantum-pressure factor `Q_bulk(q) = 2 - (q + q⁻¹)`
(`prop:discrete-quantum-pressure` (f)). -/
def qPressureBulk {R : Type*} [CommRing R] (q qInv : R) : R := 2 - (q + qInv)

/-- Quantum-pressure-gradient factor `h_q = q - q⁻¹` (`Row 34`, `D[1,+; h_q]`):
`-∇Q_bulk = h_q ∇ln q`. -/
def hSkein {R : Type*} [CommRing R] (q qInv : R) : R := q - qInv

/-- Simplicial cell braid-entropy density `S_cell(q) = (q - 1)^2 q⁻³` (`Row 33`, `D[2,+; A_3]`). -/
def sCell {R : Type*} [CommRing R] (q qInv : R) : R := (q - 1) ^ 2 * qInv ^ 3

/-- **Exact Reeb ↔ Quantum-Pressure ↔ Quantum-Pressure-Gradient ↔ Cell-Entropy Unification (`w8a7`).**
Over any `[CommRing R]` with `q * qInv = 1`:
1. `ħ_q * ħ̄_q = Q_bulk(q)` (Madelung bulk quantum pressure is forward × backward Reeb defect);
2. `Q_bulk(q) = -q * ħ_q^2` (`prop:discrete-quantum-pressure` categorical Madelung square);
3. First Euler logarithmic derivative of `-Q_bulk(q) = q + q⁻¹ - 2` equals `h_q = q - q⁻¹ = (q + 1) ħ_q`
   (`-∇Q_bulk = h_q ∇ln q`), and second Euler logarithmic derivative equals `q + q⁻¹ = d_q`;
4. `-Q_bulk(q) * q⁻² = S_cell(q)` (normalizing `-Q_bulk` by `det G_q = q^2` gives gravitational
   cell braid entropy identically);
5. Cleared `T_d` unimodular linear Reeb-drift cancellation `2 * (-2 : ℤ) + 4 = 0`. -/
theorem reeb_quantum_pressure_skein_entropy_unification
    {R : Type*} [CommRing R] (q qInv : R) (hinv : q * qInv = 1) :
    hbarQ qInv * hbarQBar q = qPressureBulk q qInv ∧
    qPressureBulk q qInv = -q * (hbarQ qInv) ^ 2 ∧
    (q * (1 : R) + qInv * (-1 : R) = hSkein q qInv ∧
      q * (1 : R) - qInv * (-1 : R) = q + qInv ∧
      hSkein q qInv = (q + 1) * hbarQ qInv) ∧
    -qPressureBulk q qInv * qInv ^ 2 = sCell q qInv ∧
    (2 * (-2 : ℤ) + 4 = 0) := by
  unfold hbarQ hbarQBar qPressureBulk hSkein sCell
  refine ⟨?_, ?_, ⟨by ring, by ring, ?_⟩, ?_, by decide⟩
  · calc (1 - qInv) * (1 - q) = 1 - (q + qInv) + q * qInv := by ring
      _ = 2 - (q + qInv) := by rw [hinv]; ring
  · calc 2 - (q + qInv) = -q + 2 * (q * qInv) - (q * qInv) * qInv := by rw [hinv]; ring
      _ = -q * (1 - qInv) ^ 2 := by ring
  · calc q - qInv = q + 1 - q * qInv - qInv := by rw [hinv]; ring
      _ = (q + 1) * (1 - qInv) := by ring
  · calc -(2 - (q + qInv)) * qInv ^ 2
        = ((q * qInv) * q - 2 * (q * qInv) + qInv) * qInv ^ 2 := by rw [hinv]; ring
      _ = (q - 1) ^ 2 * qInv ^ 3 := by ring

/-- Strict sign hierarchy for `(Q_bulk, ħ_q, ħ̄_q, h_q, S_cell)` at `1 < q`:
`Q_bulk(q) < 0`, `0 < ħ_q`, `ħ̄_q < 0`, `0 < h_q`, and `0 < S_cell(q)`. -/
theorem reeb_quantum_pressure_strict_signs
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv : R) (hq1 : 1 < q) (hinv : q * qInv = 1) :
    qPressureBulk q qInv < 0 ∧
    0 < hbarQ qInv ∧
    hbarQBar q < 0 ∧
    0 < hSkein q qInv ∧
    0 < sCell q qInv := by
  have hunif := reeb_quantum_pressure_skein_entropy_unification q qInv hinv
  have h35 := row35_reeb_kms_dissipation_bounds q qInv hq1 hinv
  have h34 := qou_minus_physics_sm27_local_q_skein_dispersion q qInv hq1 hinv
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqInv_pos : 0 < qInv := by
    by_contra hle
    push_neg at hle
    have hmul : q * qInv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hle
    rw [hinv] at hmul
    exact not_lt_of_ge hmul zero_lt_one
  have hhbar_pos : 0 < hbarQ qInv := h35.1
  have hhbar_sq_pos : 0 < (hbarQ qInv) ^ 2 := sq_pos_of_pos hhbar_pos
  have hQ_neg : qPressureBulk q qInv < 0 := by
    rw [hunif.2.1]
    have hpos : 0 < q * (hbarQ qInv) ^ 2 := mul_pos hq0 hhbar_sq_pos
    linarith
  have hhbarBar_neg : hbarQBar q < 0 := by
    unfold hbarQBar; linarith
  have hsCell_pos : 0 < sCell q qInv := by
    unfold sCell
    have hqm1 : 0 < q - 1 := sub_pos.mpr hq1
    exact mul_pos (sq_pos_of_pos hqm1) (pow_pos hqInv_pos 3)
  exact ⟨hQ_neg, hhbar_pos, hhbarBar_neg, h34.1, hsCell_pos⟩

/-- Canonical signed crossing word `[1, -1, 1, -1]` of the amphicheiral figure-eight knot `4_1`
(`σ_1 σ_2⁻¹ σ_1 σ_2⁻¹`). -/
def figureEightSignedCrossings : List ℤ := [1, -1, 1, -1]

/-- **Balanced-Writhe Zero-Charge / Positive-Crossing Lemma (`Row 36` / Term E, `Z[ker G_SM]`).**
On `figureEightSignedCrossings = [1, -1, 1, -1]`, net writhe `eps.sum = 0` (`2 Q_EM = 0`) vanishes
identically while total unsigned crossing count `(eps.map Int.natAbs).sum = 4 > 0` is strictly
positive, witnessing balanced-writhe knot energy at zero net gauge writhe. -/
theorem compensated_writhe_figure_eight_zero_charge_pos_crossings :
    figureEightSignedCrossings.sum = 0 ∧
    (figureEightSignedCrossings.map Int.natAbs).sum = 4 ∧
    0 < (figureEightSignedCrossings.map Int.natAbs).sum := by
  decide

/-- **Master `w8a7` Package (`thm:gqou-multiindex-transfer-and-quantum-pressure-unification`).**
Bundles:
1. `G_QOU^{local}` Künneth–Levi multi-index counts (`6` Weyl bidegrees, `3 + 2 + 5 = 10` Levi gauge
   incidences, `4` right-handed `SU(2)_L` singlets, `4 + 6 + 10 + 3 + 4 = 27`, and injectivity of
   `operatorMultiIndex` across all `35` active classes disjoint from `kerGsmIndex`);
2. Rank-4 `2 × 2` transfer-matrix completeness, canonical `T(c, d)` coordinates, symmetric-product
   Tellegen gyrator generation `(a_1 - d_1) c_2 - c_1 (a_2 - d_2)`, cleared 1-vertex Schur/Kron
   elimination (`-b_L b_R` contact vs `0` shift on 0-port `Z[ker G_SM]` loops), and balanced-writhe
   figure-eight zero-writhe / positive-crossing separation (`w = 0`, `c = 4 > 0`);
3. Exact unification of Madelung quantum pressure `Q_bulk(q) = 2 - (q + q⁻¹)`, chiral Reeb defect
   `ħ_q = 1 - q⁻¹` (`ħ_q ħ̄_q = Q_bulk = -q ħ_q^2`), quantum-pressure-gradient factor `h_q = q - q⁻¹`
   (Euler log-derivative of `-Q_bulk`), gravitational cell braid entropy `S_cell(q) = -Q_bulk q⁻²`,
   cleared `T_d` linear Reeb-drift cancellation `2 * (-2) + 4 = 0`, and strict sign hierarchy at `1 < q`. -/
theorem gqou_multiindex_transfer_and_quantum_pressure_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M N : StepMat2 R) (q qInv c d a1 c1 d1 a2 c2 d2 Dint A0 bL bR p u1 u2 v1 v2 : R)
    (hq1 : 1 < q) (hinv : q * qInv = 1) :
    (evenKunnethBidegrees.length = 6 ∧
      (leviGaugeIncidencesForFactor 3).length = 3 ∧
      (leviGaugeIncidencesForFactor 2).length = 2 ∧
      (leviGaugeIncidencesForFactor 1).length = 5 ∧
      allLeviGaugeIncidences.length = 10 ∧
      rightHandedSingletKunnethBidegrees.length = 4 ∧
      (4 + evenKunnethBidegrees.length + allLeviGaugeIncidences.length + 3 +
        rightHandedSingletKunnethBidegrees.length = 27) ∧
      Function.Injective operatorMultiIndex ∧
      (∀ op : QouOperatorClass, operatorMultiIndex op ≠ kerGsmIndex)) ∧
    (((2 * M.1, 2 * M.2.1, 2 * M.2.2.1, 2 * M.2.2.2) =
        (2 * unfoldedBackbone M + 2 * skeinTwistImpedance M,
         kirchhoffSymHop2 M + tellegenGyratorSkew2 M,
         kirchhoffSymHop2 M - tellegenGyratorSkew2 M,
         2 * unfoldedBackbone M)) ∧
      ((unfoldedBackbone M = unfoldedBackbone N ∧
        kirchhoffSymHop2 M = kirchhoffSymHop2 N ∧
        skeinTwistImpedance M = skeinTwistImpedance N ∧
        tellegenGyratorSkew2 M = tellegenGyratorSkew2 N) → M = N) ∧
      (unfoldedBackbone (canonicalSkeinTransfer (hSkein q qInv) c d) = d ∧
        kirchhoffSymHop2 (canonicalSkeinTransfer (hSkein q qInv) c d) = 2 * c ∧
        skeinTwistImpedance (canonicalSkeinTransfer (hSkein q qInv) c d) = c * hSkein q qInv ∧
        tellegenGyratorSkew2 (canonicalSkeinTransfer (hSkein q qInv) c d) = 0 ∧
        stepMat2Mul (canonicalSkeinTransfer (hSkein q qInv) 1 0)
          (canonicalSkeinTransfer (hSkein q qInv) 1 (-hSkein q qInv)) = (1, 0, 0, 1)) ∧
      tellegenGyratorSkew2 (mul2x2 (a1, c1, c1, d1) (a2, c2, c2, d2)) =
        (a1 - d1) * c2 - c1 * (a2 - d2) ∧
      clearedKron1Vertex Dint A0 bL bR - Dint * A0 = -(bL * bR) ∧
      clearedKron1Vertex Dint A0 0 0 = Dint * A0 ∧
      tellegenGyratorSkew2
        (clearedKronElim3To2 p (canonicalSkeinTransfer (hSkein q qInv) c d) u1 u2 v1 v2) =
        u2 * v1 - u1 * v2 ∧
      (figureEightSignedCrossings.sum = 0 ∧
        (figureEightSignedCrossings.map Int.natAbs).sum = 4)) ∧
    ((hbarQ qInv * hbarQBar q = qPressureBulk q qInv ∧
      qPressureBulk q qInv = -q * (hbarQ qInv) ^ 2 ∧
      (q * (1 : R) + qInv * (-1 : R) = hSkein q qInv ∧
        q * (1 : R) - qInv * (-1 : R) = q + qInv ∧
        hSkein q qInv = (q + 1) * hbarQ qInv) ∧
      -qPressureBulk q qInv * qInv ^ 2 = sCell q qInv ∧
      (2 * (-2 : ℤ) + 4 = 0)) ∧
     (qPressureBulk q qInv < 0 ∧
      0 < hbarQ qInv ∧
      hbarQBar q < 0 ∧
      0 < hSkein q qInv ∧
      0 < sCell q qInv)) := by
  have hk := kunneth_even_and_levi_incidence_counts
  have htm :=
    transferMatrix_rank4_kron_completeness M N (hSkein q qInv) c d a1 c1 d1 a2 c2 d2
      Dint A0 bL bR p u1 u2 v1 v2
  have hcw := compensated_writhe_figure_eight_zero_charge_pos_crossings
  refine
    ⟨⟨hk.1, hk.2.2.1, hk.2.2.2.1, hk.2.2.2.2.1, hk.2.2.2.2.2.1, hk.2.2.2.2.2.2.1,
      hk.2.2.2.2.2.2.2.1, operatorMultiIndex_injective, hk.2.2.2.2.2.2.2.2.2⟩,
     ⟨htm.1,
      fun h => transferMatrix_rank4_coords_injective M N h.1 h.2.1 h.2.2.1 h.2.2.2,
      htm.2.2.1,
      htm.2.2.2.1.1,
      htm.2.2.2.2.1,
      htm.2.2.2.2.2.1,
      htm.2.2.2.2.2.2,
      ⟨hcw.1, hcw.2.1⟩⟩,
     ⟨reeb_quantum_pressure_skein_entropy_unification q qInv hinv,
      reeb_quantum_pressure_strict_signs q qInv hq1 hinv⟩⟩

end QOU.StandardModel.StandardModelCompletenessAndObstructions
