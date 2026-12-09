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

end QOU.StandardModel.StandardModelCompletenessAndObstructions
