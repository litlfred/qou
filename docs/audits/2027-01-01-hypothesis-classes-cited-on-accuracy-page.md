# Hypothesis classes cited on the accuracy page: which of them state something a proof could discharge?

Date: 2027-01-01. Main at `632d68ace9` and later. A list; nothing is changed. Asked by the swarm manager
after the reading of the two Cottingham classes (tracking item `qou-y4ay`).

## 1. The defect looked for

The accuracy page says of a Conditional row that "a proof makes it Derived". That needs a hypothesis with
content. Two ways a Lean class can fail to have any:

- **(a) Free right-hand side.** A field equates one class parameter with an expression built from other
  class parameters that nothing ties to the model. Example: `CottinghamTypeBNucleonSplitClass` has
  `dmNet = dmStrong + dmEM` with `dmEM` a free parameter, so the electromagnetic term can be any number and
  an instance exists for every choice. The file itself builds one over the rationals with arbitrary values.
- **(b) Free left-hand side only.** A field equates a free symbol that stands for a physical quantity with
  a model expression, e.g. `share = zD ^ (nTri / nEdges)`. This does state something (the reading "this
  physical quantity is this model expression"), but it is an identification: it can be tested by comparison
  and cannot be proved inside Lean, because the symbol is a variable. Under the owner's ruling of
  2026-12-15 such a claim is an Identification, not a conjecture.

## 2. Method and limits

A script took the 56 Lean classes named in the "Lean class" column of section 2b of the page, located each
definition by name, and counted the fields of the form `parameter = …`. Ten classes were then read by hand
(section 3). Limits: 17 names were not located by the script (they are defined as a `def … : Prop`, under
another namespace, or in a file the pattern missed) and are listed as such; the field count does not tell
(a) from (b), which needs reading; the 80 + 12 rows that cite a "Bridge" module are not in section 2b and
are covered by the ledger of 2026-12-30 instead. No Lean was built.

## 3. Classes read by hand

| Class | Rows | Finding |
|---|---:|---|
| `EightfoldWay.…CottinghamTypeBNucleonSplitClass`, `…CottinghamInelasticBreitDarwinSplitClass` | 2 (Pathway A1) | **(a)** The electromagnetic terms are free; a rational instance with arbitrary values is in the file. No content for a proof to discharge. |
| `Nuclear.TypeBHiggsPoleSplit.TypeBHiggsPoleSplitClass` | 1 | **(a) in part.** `deltaMnp = (character difference) * mP + emSplit` with `emSplit` free; the scale `lambdaBor` and `fBor` are free too. The character fields are model expressions. A consistency witness is in the file. |
| `Nuclear.SplitScale.NucleonSplitScale` | 3 | **(a).** `Δnp = |ε| * Λ` with `Λ` and `ε` both free and only `0 < Λ` required: satisfiable for any split. The content is in how callers choose `Λ` and `ε`, not in the class. |
| `StandardModel.BringA4SeesawPMNS.BringA4SeesawPMNSClass` | 1 | **(a) in part.** `MR * mNu_i = mD_i ^ 2` with `MR`, `mD_i`, `mNu_i` all free; the mixing fields are model expressions in two free parameters `t1`, `t2`. |
| `Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass` | 3 | **(b).** Right-hand sides are model expressions (`borromeanSplitNum`, the framing factor); the masses on the left are free symbols. An identification. |
| `Nuclear.EdgeShareIsMarkovPowerOfCellsUncapped` | 1 | **(b).** `share = zD ^ (nTri / nEdges)`. |
| `Nuclear.FccDiscretePoissonCoulomb.FccDiscretePoissonCoulombClass` | 2 | **(b)**, with `scale` free: `e_3he = scale * (12 * G_comb …)`. |
| `Nuclear.KashiwaraCrystalAndA3D3RootLattice.WatsonFccThomsonBlobCoulombClass` | 4 | **(b)**, with `scale_mev` and `q_inv_sq` free. |
| `Nuclear.NineStrandBetaAmplitude.NineStrandSaddleFactorises`, `Nuclear.NineStrandC9LambdaAnchor.NineStrandElectronAnchor` | 1 each | **(b).** A free symbol equals a `kmsEnergy` expression; the scale `Λ` is free but cancels in the consequence the file proves. |
| `Nuclear.TwoEndedProjectorShare.BondEnergyCountsBothEnds` | 3 | **(a).** `u = sA + sB` with all three free: a definition of `u`. |

Reading of the result: of the ten, none states a hypothesis that a Lean proof could discharge to make its
row Derived. Five are of kind (a), wholly or in part; five are identifications (b). This is a sample; it
suggests the sentence "a proof makes it Derived" is not true of many Conditional rows as their classes are
written, and that a number of them belong under Identification.

## 4. Draft wording for the Cottingham rows (not applied)

**Before** (row note, on main): "stated as conditional on `conj:cottingham-np-split` and
`ident:type-b-higgs-pole-split` (`QOU.StandardModel.NPTwoSectorPathwayA`, …)". And in section 5.1 row 4:
"Discharges `conj:cottingham-np-split` and `ident:type-b-higgs-pole-split` (and legacy `C1–C3`), promotes
sub-ppm $m_n$ (`+0.038 ppm`) to the scored headline, and removes the last `0.4%` from composite
$Q_{\beta^-}$."

**After** (row note): "rests on three things, none proved: (i) the reading that the model's neutron–proton
split is the strong term plus the electromagnetic self-energy plus recoil (`ident:type-b-higgs-pole-split`);
(ii) the Cottingham formula with the Walker–Loud subtraction, taken from the literature and evaluated at the
dipole scale $\Lambda_D = m_p/q$, which is assumed (`conj:cottingham-np-split`, clause 1); (iii) the choice
of this pathway among five. The Lean class attached to the conjecture defines its symbols and is not a
statement of it." And in section 5.1 row 4: "What would close it: a derivation of the dipole scale
$\Lambda_D = m_p/q$ and of the electromagnetic term from the model, and a statement in Lean that names the
model's neutron–proton split. Until then the `+0.038 ppm` figure is a Selected comparison, not a scored
headline."

The conjecture block `conj:cottingham-np-split` itself cites the class `CottinghamTypeBNucleonSplitClass`
as its Lean (`lean.ref`); changing that is a paper change and is left for the owner.

## 5. Every class of section 2b, as scanned

"Fields … define a parameter by an equation" is the script's count; it does not separate (a) from (b).

| Class | Rows citing it | Script result |
|---|---:|---|
| `Archimedean.FormCTwoLoopIndependence.FormCInWindow` | 4 | 2 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `MassTheory.BridgeAAssembly.BridgeAFactorizableAction` | 23 | 7 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `MassTheory.DeuteronConwaySkeinJet.DeuteronCounitSkeinBinding` | 1 | 1 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `MassTheory.LeptonReading.KoideBalance` | 1 | NOT FOUND |
| `MassTheory.MuonRelation.MuonLeptonRelation` | 2 | 2 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Molecular.H2SAngleS3HolonomyConjecture` | 1 | NOT FOUND |
| `Nuclear.AnnularBlobCoulombAndSylvesterDecay.SylvesterBoundaryDecayClass` | 2 | 4 fields, 3 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass` | 3 | 6 fields, 3 define a parameter by an equation; instances in file 0; consistency witness yes |
| `Nuclear.CompositeBetaShapeAndBenchmarkUpgrade.CompositeBetaShapeAndBenchmarkClass` | 1 | 9 fields, 0 define a parameter by an equation; instances in file 0; consistency witness yes |
| `Nuclear.ContactDependentBudgetConjecture.BondShareIsContactCount` | 5 | NOT FOUND |
| `Nuclear.CoulombCellFibreSteps.CellFibreSteps` | 1 | NOT FOUND |
| `Nuclear.CoulombSiteSum.SitePackedCharge` | 6 | NOT FOUND |
| `Nuclear.EdgeShareIsMarkovPowerOfCellsUncapped` | 1 | 1 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.FccDiscretePoissonCoulomb.FccDiscretePoissonCoulombClass` | 2 | 1 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.FccGamowTellerSelection.BetaTransferMatrixPerQuarkScaleClass` | 1 | 5 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.FccGamowTellerSelection.FccGamowTellerSelectionClass` | 3 | 12 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.FoldedYukawaShellTerm.ShellTerm` | 6 | 3 fields, 2 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.InnerRadiativeBoxAndAtomicBetaShift.InnerGammaWRadiativeBoxAndAtomicShiftClass` | 2 | 26 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.KashiwaraCrystalAndA3D3RootLattice.WatsonFccThomsonBlobCoulombClass` | 4 | 2 fields, 2 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.MirrorPlacement.StrongChargeSymmetric` | 8 | NOT FOUND |
| `Nuclear.NineStrandBetaAmplitude.NineStrandHopfQuantum` | 1 | 1 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.NineStrandBetaAmplitude.NineStrandSaddleFactorises` | 1 | 1 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.NineStrandC9LambdaAnchor.NineStrandElectronAnchor` | 1 | 1 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.NuclearBindingConjectures.AlphaPreformationUnity` | 1 | 6 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.NuclearBindingConjectures.PerNucleonPortBudget` | 1 | 1 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.NuclearBindingConjectures.RuledTraceDeuteronBond` | 1 | 11 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.NuclearBindingConjectures.UniformSphereFccCharge` | 2 | 4 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.OneDensityThreeReadings.OneDensity` | 8 | NOT FOUND |
| `Nuclear.PauliLadderFermiSpacing.FermiSpacing` | 5 | 2 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.PortCapBudget.SaturatedBudgetPlacement` | 12 | 1 fields, 0 define a parameter by an equation; instances in file 1; consistency witness no |
| `Nuclear.ProjectorBondShare.BondShareIsProjectorTrace` | 4 | NOT FOUND |
| `Nuclear.QuartetK4Share.CoulombRadiusLawH` | 2 | NOT FOUND |
| `Nuclear.QuartetK4Share.CoulombRadiusLawL2` | 2 | NOT FOUND |
| `Nuclear.QuartetK4Share.QuartetCellTerm` | 2 | NOT FOUND |
| `Nuclear.QuartetLoopHalf.QuartetBondsCloseLoop` | 2 | NOT FOUND |
| `Nuclear.QuartetSingletClosure.ClosesOnlyOnZeroWeight` | 2 | 1 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.SpectralMeasureUnit.GeneratorModeUnit` | 15 | 1 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.SplitScale.NucleonSplitScale` | 3 | 2 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.T1InterfacePairing.PairBonus` | 1 | 2 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.TritonAxialMecAndRow2BondEnergy.TritonAxialMecAndZeroFitLvapClass` | 1 | 19 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.TwoEndedProjectorShare.BondEnergyCountsBothEnds` | 3 | 1 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Nuclear.TypeBHiggsPoleSplit.TypeBHiggsPoleSplitClass` | 1 | 5 fields, 2 define a parameter by an equation; instances in file 0; consistency witness yes |
| `Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace` | 3 | 6 fields, 3 define a parameter by an equation; instances in file 0; consistency witness no |
| `ParticleInteractions.EWHiggsTorusLinkTriplet` | 1 | NOT FOUND |
| `StandardModel.BaryonSector.BaryonNumberModSuperselection` | 1 | 3 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `StandardModel.BringA4SeesawPMNS.BringA4SeesawPMNSClass` | 1 | 8 fields, 5 define a parameter by an equation; instances in file 0; consistency witness no |
| `StandardModel.CarrierFibreSurfaceMassRatio.WZCarrierFibreSurfaceMass` | 1 | no where (Prop abbreviation?) |
| `StandardModel.ComplexSkewCayleyJarlskog.ComplexSkewCayleyJarlskogClass` | 1 | 4 fields, 0 define a parameter by an equation; instances in file 0; consistency witness yes |
| `StandardModel.ElectroweakVevFixedPointClassP` | 8 | 2 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `StandardModel.LambHigherOrderTerms.CitedClosedFormCoefficients` | 1 | NOT FOUND |
| `StandardModel.LambSelfEnergyRealState.RealStateCutIdentity` | 2 | NOT FOUND |
| `StandardModel.NeutronLifetimeWeakBridgeClass` | 5 | 9 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `StandardModel.NeutronOuterRadiativeCorrection.OuterRadiativeDressingClass` | 3 | 7 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `StandardModel.NucleonMagneticMoment.SharedGWithinLargeNcBand` | 2 | 8 fields, 0 define a parameter by an equation; instances in file 0; consistency witness no |
| `StandardModel.WeakAxialAndCabibboCayleyClass` | 9 | 4 fields, 1 define a parameter by an equation; instances in file 0; consistency witness no |
| `Transcendental.MassTheory.HbarCarrier.HbarDerivativeCarrier` | 1 | NOT FOUND |

## 6. Literature

None: this is a reading of the repository's own Lean.

## 7. All conjecture blocks under `folio/meqou-*`: the Lean each one cites (script scan, read-only)

Asked by the swarm manager on the owner's words of 2027-01-01, *"then drain math conjecture backlog"*: which
conjecture blocks have a Lean carrier that holds for any numbers, or whose fields assume the conclusion?
252 conjecture blocks were found; 226 cite a Lean declaration.

| Group | Blocks | What the script saw |
|---|---:|---|
| A | 25 | a class or structure in which every proposition field has the form "free symbol = expression" |
| B | 2 | a class built on `opaque` declarations |
| C | 87 | a class with some fields of that form, or with data fields that an instance chooses |
| D | 53 | a class with proposition fields, none of that form |
| E | 26 | no Lean reference |
| F | 1 | the reference was not found by name |
| G | 58 | the reference is a theorem, lemma, definition or axiom, not a hypothesis class |

**What the groups mean, and what they do not.** Group A is where to look first for the defect of section 1:
such a class is either an identification (free symbol = model expression) or holds for any numbers (free
symbol = free symbols). The script cannot tell the two apart; that needs reading. Group C is mixed: it holds
sound classes whose data is the point (for example `SurrealLimitTransfer`, whose field is the evaluation map
itself) beside classes like `BigBangHeatDeath`, whose free function lets any model satisfy it. Group D is
not cleared: a field can assume the conclusion without having the equation form (for example
`B1PerRowConjecture`, whose single field is the statement to be proved). Group G includes blocks titled
conjecture whose Lean is a proved theorem; whether the theorem is the conjecture or a fragment of it was
not checked. Eight blocks were read by hand (the appendix-surreals lot; verdicts sent to the swarm manager);
the other 244 were not. No Lean was built.

| Conjecture | Group | Script result | Lean reference |
|---|---|---|---|
| `conj:annular-blob-coulomb-and-sylvester-decay` | A | class: every proposition field defines a free symbol by an equation; 1 data field(s) chosen by the instance | `QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay.SylvesterBoundaryDecayClass` |
| `conj:binding-qbeta-complex-volume` | A | class: every proposition field defines a free symbol by an equation; 3 data field(s) chosen by the instance | `QOU.MassEndomorphism.ComplexVolumeMatch` |
| `conj:bond-energy-counts-both-ends` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.TwoEndedProjectorShare.BondEnergyCountsBothEnds` |
| `conj:bond-share-is-contact-count` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.ContactDependentBudgetConjecture.BondShareIsContactCount` |
| `conj:bond-share-is-projector-trace` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.ProjectorBondShare.BondShareIsProjectorTrace` |
| `conj:brane-boundary-exceptional-object` | A | class: every proposition field defines a free symbol by an equation; 2 data field(s) chosen by the instance | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.BraneBoundaryExceptionalObjectClass` |
| `conj:bring-figure-eight-depth-2-witness` | A | class: every proposition field defines a free symbol by an equation | `QOU.BraidKnot.BringFigureEightDepth2Witness` |
| `conj:categorical-lichnerowicz` | A | class: every proposition field defines a free symbol by an equation; 1 data field(s) chosen by the instance | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalLichnerowiczClass` |
| `conj:chiral-light-quark-mass-laws` | A | class: every proposition field defines a free symbol by an equation | `QOU.StandardModel.QuarkMassConditionalConjectures.ChiralLightQuarkMassLaws` |
| `conj:closed-edge-carries-turnback` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.TurnbackTraceShare.ClosedEdgeCarriesTurnback` |
| `conj:coulomb-cell-fibre-steps` | A | class: every proposition field defines a free symbol by an equation; 4 data field(s) chosen by the instance | `QOU.Nuclear.CoulombCellFibreSteps.CellFibreSteps` |
| `conj:e-hartree-categorical-derivation` | A | class: every proposition field defines a free symbol by an equation; 5 data field(s) chosen by the instance | `QOU.Archimedean.EHartreeCategoricalDerivation` |
| `conj:edge-share-markov-power-uncapped` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.EdgeShareIsMarkovPowerOfCellsUncapped` |
| `conj:fcc-discrete-poisson-coulomb` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.FccDiscretePoissonCoulomb.FccDiscretePoissonCoulombClass` |
| `conj:inter-nucleon-color-tube` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.ColorTubeExtensiveChannelAndSpectralPairWeight.InterNucleonColorTubeExtensiveChannel` |
| `conj:lamb-self-energy-real-state` | A | class: every proposition field defines a free symbol by an equation | `QOU.StandardModel.LambSelfEnergyRealState.RealStateCutIdentity` |
| `conj:muon-lepton-relation` | A | class: every proposition field defines a free symbol by an equation; 1 data field(s) chosen by the instance | `QOU.MassTheory.MuonRelation.MuonLeptonRelation` |
| `conj:nine-strand-electron-anchor` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.NineStrandC9LambdaAnchor.NineStrandElectronAnchor` |
| `conj:physics-sm-infrared-completeness-branch` | A | class: every proposition field defines a free symbol by an equation | `QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredCompleteAgainstQou` |
| `conj:proton-borromean-assembly` | A | class: every proposition field defines a free symbol by an equation; 6 data field(s) chosen by the instance | `QOU.AppendixQValues.ProtonBorromeanAssembly` |
| `conj:seifert-gram-jacobian` | A | class: every proposition field defines a free symbol by an equation | `QOU.Observations.ConditionalRowConjectures.SeifertIsGramJacobian` |
| `conj:shared-spin-isospin-element` | A | class: every proposition field defines a free symbol by an equation; 8 data field(s) chosen by the instance | `QOU.StandardModel.NucleonMagneticMoment.SharedSpinIsospinElement` |
| `conj:strong-charge-symmetric` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.MirrorPlacement.StrongChargeSymmetric` |
| `conj:tfcg-half-twist-k2-pion-sphere-unification` | A | class: every proposition field defines a free symbol by an equation; 1 data field(s) chosen by the instance | `QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder.HalfTwistDihedralPionSphereUnificationClass` |
| `conj:watson-fcc-thomson-blob-coulomb` | A | class: every proposition field defines a free symbol by an equation | `QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice.WatsonFccThomsonBlobCoulombClass` |
| `conj:higgs-t28` | B | class: 3 data field(s) chosen by the instance; built on opaque declarations: T28GenusHolds, T28SpansAllThreeDivisorsHolds, T28UniquenessHolds | `QOU.HiggsT28.HiggsAsT28` |
| `conj:rho-k-pair-gen-canonical-form` | B | class: 1 data field(s) chosen by the instance; built on opaque declarations: physMass | `QOU.BraidKnot.RhoKPairGenCanonicalForm.PairGenCanonical` |
| `conj:adelic-least-action` | C | class: 1 data field(s) chosen by the instance | `QOU.LeastAction.AdelicLeastAction.LeastActionAtEveryPlace` |
| `conj:alpha-em-two-loop-bloch-schwinger` | C | structure: 1 data field(s) chosen by the instance | `QOU.Archimedean.FormCTwoLoopIndependence.FormCInWindow` |
| `conj:alpha-preformation-unity` | C | class: 1 data field(s) chosen by the instance | `QOU.Nuclear.NuclearBindingConjectures.AlphaPreformationUnity` |
| `conj:archimedean-remainder-exponential-decay` | C | class: 1 data field(s) chosen by the instance | `QOU.Interactions.ArchimedeanRemainderExponentialDecay` |
| `conj:bar-even-vertex-conjugate-mass` | C | class: 4 of 7 proposition fields define a free symbol | `QOU.StandardModel.BarEvenVertexConjugateMass.BarEvenVertexConjugateMass` |
| `conj:baryon-number-superselection` | C | class: 1 of 3 proposition fields define a free symbol | `QOU.StandardModel.BaryonSector.BaryonNumberModSuperselection` |
| `conj:beta-transfer-matrix-per-quark-scale` | C | class: 1 of 5 proposition fields define a free symbol | `QOU.Nuclear.FccGamowTellerSelection.BetaTransferMatrixPerQuarkScaleClass` |
| `conj:bigbang-heatdeath` | C | class: 3 data field(s) chosen by the instance | `QOU.AppendixSurreals.BigBangHeatDeath` |
| `conj:binding-manybody-eq-jet-filtration` | C | class: 1 of 4 proposition fields define a free symbol; 3 data field(s) chosen by the instance | `QOU.Mass.BindingManyBodyJetFiltration` |
| `conj:borromean-bloch-group-element` | C | class: 1 data field(s) chosen by the instance | `QOU.BraidsAndKnots.BorromeanBlochGroupElement` |
| `conj:brane-tower-z-habiro` | C | class: 1 data field(s) chosen by the instance | `QOU.BraidKnot.BraneTowerZHabiro` |
| `conj:bridge-a-factorizable-action` | C | class: 2 data field(s) chosen by the instance | `QOU.MassTheory.BridgeAAssembly.BridgeAFactorizableAction` |
| `conj:bring-trilog-depth-3-witness` | C | class: 6 data field(s) chosen by the instance | `QOU.BraidKnot.BringTrilogDepth3Witness` |
| `conj:canonical-knot-id-sdp` | C | class: 6 data field(s) chosen by the instance | `QOU.BraidKnot.CanonicalKnotIdSDP` |
| `conj:casimir-epsilon-vacuum` | C | class: 1 data field(s) chosen by the instance | `QOU.AppendixSurreals.CasimirEpsilonVacuum` |
| `conj:categorical-higgs-mechanism` | C | class: 2 data field(s) chosen by the instance | `QOU.BraidsAndKnots.CategoricalHiggsMechanism` |
| `conj:categorical-instanton-bpst` | C | class: 1 of 4 proposition fields define a free symbol | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalInstantonBPSTClass` |
| `conj:categorical-neutrality-saturated-shells` | C | class: 1 data field(s) chosen by the instance | `QOU.ShellNeutrality.SaturatedShellConjecture` |
| `conj:ckm-hodge-dual-coupling` | C | class: 2 of 9 proposition fields define a free symbol | `QOU.StandardModel.CkmCyclicSelectionRuleTexture.VacuumMirrorCouplingPremise` |
| `conj:ckm-three-plus-one-lines` | C | class: 1 of 3 proposition fields define a free symbol; 1 data field(s) chosen by the instance | `QOU.StandardModel.CkmCyclicSelectionRuleTexture.ThreePlusOneLinesPremise` |
| `conj:classical-limit-stpart` | C | class: 2 data field(s) chosen by the instance | `QOU.Observations.ClassicalLimitStpart` |
| `conj:common-scale-skew-cayley-ckm-texture` | C | class: 1 data field(s) chosen by the instance | `QOU.StandardModel.ComplexSkewCayleyJarlskog.ComplexSkewCayleyJarlskogClass` |
| `conj:confinement-nf-structure-forcing` | C | class: 1 of 3 proposition fields define a free symbol; 9 data field(s) chosen by the instance | `QOU.BraidKnot.ConfinementNfStructureForcing` |
| `conj:cottingham-np-split` | C | class: 4 of 3 proposition fields define a free symbol; 1 data field(s) chosen by the instance | `QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity.CottinghamTypeBNucleonSplitClass` |
| `conj:coulomb-radius-law-l2` | C | class: 1 of 2 proposition fields define a free symbol | `QOU.Nuclear.QuartetK4Share.CoulombRadiusLawL2` |
| `conj:critical-exponent` | C | class: 2 data field(s) chosen by the instance | `QOU.FluidDynamics.CriticalExponent` |
| `conj:dim-master-pentagon` | C | class: 1 data field(s) chosen by the instance | `QOU.BraidsAndKnots.DimMasterPentagon` |
| `conj:double-magic-delta-i-bound` | C | class: 1 data field(s) chosen by the instance | `QOU.Interactions.DoubleMagicDeltaI.DeltaIBoundConjecture` |
| `conj:em-coupling-form-b-additive` | C | class: 3 data field(s) chosen by the instance | `QOU.StandardModel.AlphaEmConditionalReduction.FormBMinimalKernelClass` |
| `conj:fcc-gamow-teller-halflife-selection` | C | class: 1 data field(s) chosen by the instance | `QOU.Nuclear.FccGamowTellerSelection.FccGamowTellerSelectionClass` |
| `conj:feynman-classical-limit` | C | structure: 2 data field(s) chosen by the instance | `QOU.FeynmanPathIntegrals.ClassicalLimitDegeneration` |
| `conj:folded-yukawa-shell-term` | C | class: 2 of 3 proposition fields define a free symbol | `QOU.Nuclear.FoldedYukawaShellTerm.ShellTerm` |
| `conj:framing-spin-orbit-and-yukawa-mirror-coulomb` | C | class: 1 data field(s) chosen by the instance | `QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.FramingSpinOrbitAndYukawaMirrorCoulombClass` |
| `conj:g-action-on-aether` | C | class: 1 data field(s) chosen by the instance | `QOU.QuantumObservableUniverses.GActionOnSubstrate` |
| `conj:gb-depth-period-correspondence` | C | class: 2 data field(s) chosen by the instance | `QOU.AlgebraicSubstrate.GBDepthPeriodCorrespondence.GBDepthPeriodCorrespondence` |
| `conj:hbar-derivative-reading` | C | class: 1 data field(s) chosen by the instance | `QOU.Transcendental.MassTheory.HbarCarrier.HbarDerivativeCarrier` |
| `conj:heavy-quark-yukawa-boundary-locks` | C | class: 5 of 7 proposition fields define a free symbol | `QOU.StandardModel.QuarkMassConditionalConjectures.HeavyQuarkYukawaBoundaryLocks` |
| `conj:hecke-anyonic-aether` | C | class: 1 data field(s) chosen by the instance | `QOU.BraidKnot.HeckeAnyonicSubstrate` |
| `conj:higgs-pair-scale` | C | class: 2 data field(s) chosen by the instance | `QOU.StandardModel.HiggsPairOnStrandSets.HiggsPairScalePremise` |
| `conj:homological-shell-condensation` | C | class: 2 data field(s) chosen by the instance | `QOU.ShellCondensation.HomologicalConjecture` |
| `conj:inner-gamma-w-radiative-box-beta-shift` | C | class: 22 data field(s) chosen by the instance | `QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift.InnerGammaWRadiativeBoxAndAtomicShiftClass` |
| `conj:isobaric-qbeta-wigner-tfs` | C | class: 2 of 3 proposition fields define a free symbol; 6 data field(s) chosen by the instance | `QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement.IsobaricQBetaWignerTFSClass` |
| `conj:isospin-from-canonical-bowtie` | C | class: 1 data field(s) chosen by the instance | `QOU.BraidsAndKnots.IsospinFromCanonicalBowtie` |
| `conj:jet-tower-uniform-delta-max` | C | class: 1 data field(s) chosen by the instance | `QOU.BraidKnot.JetTowerUniformDeltaMax` |
| `conj:joint-tower-sdp-confinement` | C | structure: 2 data field(s) chosen by the instance | `QOU.BraidKnot.JointTowerSdp` |
| `conj:kashaev-volume-conjecture` | C | class: 3 data field(s) chosen by the instance | `QOU.Kashaev.VolumeConjecture` |
| `conj:kirchhoff-tellegen-port-reduction-hypothesis` | C | class: 4 of 11 proposition fields define a free symbol; 13 data field(s) chosen by the instance | `QOU.Nuclear.KirchhoffTellegenLightBinding.KirchhoffTellegenPortReductionHypothesis` |
| `conj:klein-bring-icosahedral-bridge` | C | class: 1 of 6 proposition fields define a free symbol | `QOU.KleinBringBridge.KleinBringIcosahedralBridge` |
| `conj:levi-degeneracy` | C | class: 1 data field(s) chosen by the instance | `QOU.FluidDynamics.LeviDegeneracyQ1.LeviDegeneracy` |
| `conj:lipkin-nogami-shared-core-qbeta-qalpha` | C | class: 6 data field(s) chosen by the instance | `QOU.Nuclear.LipkinNogamiIsobaricAndAlphaDifference.LipkinNogamiIsobaricAndAlphaClass` |
| `conj:lqg-entropy-qdim-partition-pole` | C | class: 2 data field(s) chosen by the instance | `QOU.GravitySpacetime.LQGEntropyQDimPartitionPole` |
| `conj:neutron-lifetime-weak-bridge` | C | class: 1 data field(s) chosen by the instance | `QOU.StandardModel.NeutronLifetimeWeakBridgeClass` |
| `conj:neutron-outer-radiative-dressing` | C | class: 3 data field(s) chosen by the instance | `QOU.StandardModel.NeutronOuterRadiativeCorrection.OuterRadiativeDressingClass` |
| `conj:ns-counterexample` | C | class: 2 data field(s) chosen by the instance | `QOU.FluidDynamics.NSCounterexample` |
| `conj:organic-gb-confinement-toolbox-hypothesis` | C | class: 6 data field(s) chosen by the instance | `QOU.Molecular.OrganicConfinementAndToolbox.OrganicConfinementToolboxClass` |
| `conj:pachner-pentagon-borromean` | C | class: 5 data field(s) chosen by the instance | `QOU.BraidsAndKnots.PachnerPentagonBorromean` |
| `conj:palindromicity-orbital-type` | C | class: 2 data field(s) chosen by the instance | `QOU.Molecular.PalindromicityOrbitalType` |
| `conj:per-generation-z5-charge` | C | class: 4 data field(s) chosen by the instance | `QOU.StandardModel.StrongCPFluxPremise.PerGenerationZ5ChargePremise` |
| `conj:phi-q-wkb-greens-function` | C | class: 2 data field(s) chosen by the instance | `QOU.QPochhammer.WKBGreensFunction` |
| `conj:physics-sm-completeness-against-qou` | C | class: 1 of 0 proposition fields define a free symbol; 1 data field(s) chosen by the instance | `QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmCompletenessAgainstQouQuestion` |
| `conj:poincare-lefschetz-borromean` | C | class: 1 data field(s) chosen by the instance | `QOU.BraidsAndKnots.PoincareLefschetzBorromean` |
| `conj:q-ns-wellposedness` | C | class: 3 data field(s) chosen by the instance | `QOU.FluidDynamics.QNsWellposednessContext` |
| `conj:q-zero-stokes-region-identification` | C | class: 1 of 2 proposition fields define a free symbol; 1 data field(s) chosen by the instance | `QOU.BraidKnot.QZeroStokesRegionIdentification.QZeroStokesIdentification` |
| `conj:qbeta-trace-counit-convergence` | C | class: 2 of 1 proposition fields define a free symbol; 3 data field(s) chosen by the instance | `QOU.Interactions.QBetaConvergence.QBetaTraceCounitConvergence` |
| `conj:qou-infra-discharges-goncharov-zeta5` | C | class: 1 data field(s) chosen by the instance | `QOU.AppendixSurreals.QouInfraDischargesGoncharovZeta5` |
| `conj:regularity-breakdown` | C | class: 1 data field(s) chosen by the instance | `QOU.FluidDynamics.RegularityBreakdown` |
| `conj:ruled-trace-deuteron-bond` | C | class: 2 of 3 proposition fields define a free symbol; 8 data field(s) chosen by the instance | `QOU.Nuclear.NuclearBindingConjectures.RuledTraceDeuteronBond` |
| `conj:shared-cluster-octupole-alpha-and-gm-qbeta` | C | class: 7 data field(s) chosen by the instance | `QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta.SharedClusterOctupoleAlphaAndSpinProjectedBetaClass` |
| `conj:shared-g-within-large-nc-band` | C | class: 1 of 3 proposition fields define a free symbol; 5 data field(s) chosen by the instance | `QOU.StandardModel.NucleonMagneticMoment.SharedGWithinLargeNcBand` |
| `conj:shell-closure-nf-term-count` | C | class: 1 data field(s) chosen by the instance | `QOU.Molecular.ShellClosureNFTermCount` |
| `conj:shell-space-is-self-square` | C | class: 1 of 2 proposition fields define a free symbol | `QOU.Molecular.ShellSpaceIsSelfSquare` |
| `conj:sm-colour-stabilizer-action` | C | class: 1 data field(s) chosen by the instance | `QOU.StandardModel.JimboColour.ColourCrossingGaugeAction` |
| `conj:sm-gauge-truncation` | C | class: 1 data field(s) chosen by the instance | `QOU.StandardModel.StandardModelTruncation` |
| `conj:sm-hypercharge-invariant` | C | class: 1 data field(s) chosen by the instance | `QOU.StandardModel.HyperchargeInvariant` |
| `conj:surface-symmetry-skin-and-alpha-quartet-hypothesis` | C | class: 1 of 4 proposition fields define a free symbol; 4 data field(s) chosen by the instance | `QOU.Nuclear.SurfaceSymmetrySkinAndAlphaQuartet.SurfaceSymmetrySkinAndAlphaQuartetPremises` |
| `conj:terms-2-6-higher-operations` | C | class: 2 data field(s) chosen by the instance | `QOU.BraidKnot.Terms26HigherOperations` |
| `conj:tetraplectic-sw-localisation-bridge` | C | class: 1 of 3 proposition fields define a free symbol | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.TetraplecticSWLocalisationBridgeClass` |
| `conj:three-calibration-inputs` | C | class: 4 data field(s) chosen by the instance | `QOU.BraidKnot.ThreeCalibrationFactorisation` |
| `conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis` | C | class: 2 of 5 proposition fields define a free symbol; 14 data field(s) chosen by the instance | `QOU.Nuclear.TritonAxialMecAndRow2BondEnergy.TritonAxialMecAndZeroFitLvapClass` |
| `conj:unified-2548-nuclide-topological-atlas-weld` | C | class: 7 data field(s) chosen by the instance | `QOU.Nuclear.UnifiedTopologicalAtlasWeld.UnifiedTopologicalAtlasWeldClass` |
| `conj:vacuum-epsilon` | C | class: 1 data field(s) chosen by the instance | `QOU.AppendixSurreals.VacuumEpsilon'` |
| `conj:vertex-algebra-jet-presentation` | C | class: 1 data field(s) chosen by the instance | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.VertexAlgebraJetPresentationClass` |
| `conj:vertex-algebra-presentation` | C | class: 1 data field(s) chosen by the instance | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.VertexAlgebraPresentationClass` |
| `conj:weak-amplitude-weight-trace` | C | class: 2 of 6 proposition fields define a free symbol | `QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace` |
| `conj:weak-axial-cabibbo-cayley` | C | class: 1 of 2 proposition fields define a free symbol; 2 data field(s) chosen by the instance | `QOU.StandardModel.WeakAxialAndCabibboCayleyClass` |
| `conj:whipple-rotation-intertwining` | C | class: 1 data field(s) chosen by the instance | `QOU.MassEndomorphism.WhippleRotationIntertwining` |
| `conj:wigner-axiom` | C | class: 1 data field(s) chosen by the instance | `QOU.AlgebraicSubstrate.WignerAxiom` |
| `conj:averaging-resonance-rule` | D | class: 4 proposition fields, none of the defining form | `QOU.BraidKnot.AveragingResonanceRule.AveragingResonanceRule` |
| `conj:bring-equivariant-braid-labellings` | D | class: 2 proposition fields, none of the defining form | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.BringEquivariantBraidLabellingsClass` |
| `conj:c-from-color-flavor-swap` | D | class: 1 proposition fields, none of the defining form | `QOU.BraidsAndKnots.CFromColorFlavorSwap` |
| `conj:casimir-first-q-correction` | D | class: 2 proposition fields, none of the defining form | `QOU.AppendixSurreals.FirstInteractingCasimirCorrection` |
| `conj:closes-only-on-zero-weight` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.QuartetSingletClosure.ClosesOnlyOnZeroWeight` |
| `conj:color-elliptic-monodromy` | D | class: 2 proposition fields, none of the defining form | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.ColorEllipticMonodromyClass` |
| `conj:composite-beta-fns-and-3d-benchmark-qbeta` | D | class: 9 proposition fields, none of the defining form | `QOU.Nuclear.CompositeBetaShapeAndBenchmarkUpgrade.CompositeBetaShapeAndBenchmarkClass` |
| `conj:cosimplicial-crossed-groupoid` | D | class: 2 proposition fields, none of the defining form | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CosimplicialCrossedGroupoidClass` |
| `conj:coulomb-radius-law-h` | D | class: 2 proposition fields, none of the defining form | `QOU.Nuclear.QuartetK4Share.CoulombRadiusLawH` |
| `conj:decay-energy-scale` | D | class: 2 proposition fields, none of the defining form | `QOU.Nuclear.SplitScale.NucleonSplitScale` |
| `conj:deformed-level-pairing-shell` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.DeformedLevelPairing.DeformedLevelPairingShellOnPremises` |
| `conj:deuteron-counit-skein-binding` | D | class: 1 proposition fields, none of the defining form | `QOU.MassTheory.DeuteronConwaySkeinJet.DeuteronCounitSkeinBinding` |
| `conj:dilog-pentagon-is-associator` | D | class: 1 proposition fields, none of the defining form | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.DilogPentagonIsAssociatorClass` |
| `conj:edge-share-unknown-mechanism` | D | class: 2 proposition fields, none of the defining form | `QOU.Core.BulkShareIsMarkovPowerSqrtTwo` |
| `conj:gauge-hecke-realization` | D | class: 1 proposition fields, none of the defining form | `QOU.StandardModel.GaugeHeckeRealization` |
| `conj:gibbs-vertex-state` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.GibbsVertexState.VertexOnExtremalLegs` |
| `conj:gmo-size-witten-veneziano-premise` | D | class: 1 proposition fields, none of the defining form | `QOU.StandardModel.GmoNonet.WittenVenezianoSingletPremise` |
| `conj:gs-residue-at-root-existence` | D | class: 2 proposition fields, none of the defining form | `QOU.BraidKnot.ResidueAtRoot` |
| `conj:h2s-angle-s3-braid-holonomy` | D | class: 1 proposition fields, none of the defining form | `QOU.Molecular.H2SAngleS3HolonomyConjecture` |
| `conj:hecke-monodromy-step-two` | D | class: 4 proposition fields, none of the defining form | `QOU.Mass.HeckeMonodromy` |
| `conj:inter-nucleon-channel-color-tube` | D | class: 3 proposition fields, none of the defining form | `QOU.BraidsAndKnots.InterNucleonChannelColorTube` |
| `conj:lamb-higher-order-terms` | D | class: 8 proposition fields, none of the defining form | `QOU.StandardModel.LambHigherOrderTerms.CitedClosedFormCoefficients` |
| `conj:layer-spacing-law` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.LayerSpacingConjectures.LayerSpacingLaw` |
| `conj:least-action-principle` | D | class: 1 proposition fields, none of the defining form | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.LeastActionPrincipleClass` |
| `conj:linear-spectral-measure` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.SpectralMeasureUnit.GeneratorModeUnit` |
| `conj:majorana-condensate-scale` | D | class: 1 proposition fields, none of the defining form | `QOU.StandardModel.MajoranaCondensateScale.MajoranaCondensateScalePremise` |
| `conj:motivic-perpetual-obstruction-euler` | D | class: 2 proposition fields, none of the defining form | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.MotivicPerpetualObstructionEulerClass` |
| `conj:nine-strand-hopf-quantum` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.NineStrandBetaAmplitude.NineStrandHopfQuantum` |
| `conj:nine-strand-saddle-factorises` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.NineStrandBetaAmplitude.NineStrandSaddleFactorises` |
| `conj:one-cell-edge-share-rule` | D | class: 2 proposition fields, none of the defining form | `QOU.Core.OneCellEdgeShareRule` |
| `conj:one-nuclear-density` | D | class: 4 proposition fields, none of the defining form | `QOU.Nuclear.OneDensityThreeReadings.OneDensity` |
| `conj:pauli-ladder-fermi-spacing` | D | class: 2 proposition fields, none of the defining form | `QOU.Nuclear.PauliLadderFermiSpacing.FermiSpacing` |
| `conj:per-nucleon-port-budget` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.NuclearBindingConjectures.PerNucleonPortBudget` |
| `conj:physics-sm-infrared-incompleteness-branch` | D | class: 1 proposition fields, none of the defining form | `QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredIncompleteAgainstQou` |
| `conj:q-aubin-lions` | D | class: 6 proposition fields, none of the defining form | `QOU.FluidDynamics.QAubinLions` |
| `conj:q-beta-c-k-recursion-from-habiro-q-difference` | D | class: 2 proposition fields, none of the defining form | `QOU.QBeta.CKRecursion.HabiroLadderRecursion` |
| `conj:qbeta-cvc-ward-reading` | D | class: 3 proposition fields, none of the defining form | `QOU.Nuclear.CVCWard.CVCWardReading` |
| `conj:quantum-computational-universality` | D | class: 4 proposition fields, none of the defining form | `QOU.QuantumComputationalUniversality.QuantumComputationalUniversality` |
| `conj:quartet-bonds-close-loop` | D | class: 2 proposition fields, none of the defining form | `QOU.Nuclear.QuartetLoopHalf.QuartetBondsCloseLoop` |
| `conj:quartet-cell-term` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.QuartetK4Share.QuartetCellTerm` |
| `conj:reeb-linking-cwf-normalization` | D | class: 2 proposition fields, none of the defining form | `QOU.MassTheory.ReebLinkingCWF` |
| `conj:site-packed-charge` | D | class: 3 proposition fields, none of the defining form | `QOU.Nuclear.CoulombSiteSum.SitePackedCharge` |
| `conj:stokes-dt-bps-bridge` | D | class: 5 proposition fields, none of the defining form | `QOU.QBeta.StokesDTBPSBridge` |
| `conj:surreal-limit-transfer` | D | class: 6 proposition fields, none of the defining form | `QOU.AppendixSurreals.SurrealLimitTransfer` |
| `conj:t1-interface-pairing` | D | class: 2 proposition fields, none of the defining form | `QOU.Nuclear.T1InterfacePairing.PairBonus` |
| `conj:tetraplectic-askey-localisation` | D | class: 1 proposition fields, none of the defining form | `QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.TetraplecticAskeyLocalisationClass` |
| `conj:three-strand-port-cap` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.PortCapBudget.SaturatedBudgetPlacement` |
| `conj:tritium-mirror-coulomb-closure` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.NineStrandConditionalDischarge.StrongChargeSymmetryK3` |
| `conj:uniform-sphere-fcc-charge` | D | class: 4 proposition fields, none of the defining form | `QOU.Nuclear.NuclearBindingConjectures.UniformSphereFccCharge` |
| `conj:weinberg-angle-categorical` | D | class: 5 proposition fields, none of the defining form | `QOU.BraidsAndKnots.WeinbergAngleCategorical` |
| `conj:weyl-balanced-finite-qdilog-scale` | D | class: 1 proposition fields, none of the defining form | `QOU.Nuclear.NineStrandConditionalDischarge.WeylBalancedFiniteQDilogScale` |
| `conj:wigner-su4-from-spin-isospin` | D | class: 2 proposition fields, none of the defining form | `QOU.BraidsAndKnots.WignerSU4FromSpinIsospin` |
| `conj:wz-carrier-fibre-surface-mass` | D | class, no fields | `QOU.StandardModel.CarrierFibreSurfaceMassRatio.WZCarrierFibreSurfaceMass` |
| `conj:active-set-trace-concentration` | E | no Lean reference | `` |
| `conj:atomic-q-reeb-universal-rho` | E | no Lean reference | `` |
| `conj:bar-parity-split` | E | no Lean reference | `` |
| `conj:bohr-model-closure` | E | no Lean reference | `` |
| `conj:calibration-cohomology-alignment` | E | no Lean reference | `` |
| `conj:canonical-closure-torus-chain` | E | no Lean reference | `` |
| `conj:confinement-phase-boundaries` | E | no Lean reference | `` |
| `conj:cyclotomic-boundary-at-keystone` | E | no Lean reference | `` |
| `conj:cyclotomic-depth3-dimension-synthesis` | E | no Lean reference | `` |
| `conj:cyclotomic-dimension-synthesis-all-depths` | E | no Lean reference | `` |
| `conj:droplet-isobaric-and-davies-nix-slope` | E | no Lean reference | `` |
| `conj:four-term-pair-nucleon` | E | no Lean reference | `` |
| `conj:gravitational-coupling-fefferman` | E | no Lean reference | `` |
| `conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture` | E | no Lean reference | `` |
| `conj:optimal-normal-form-valley-coefficients` | E | no Lean reference | `` |
| `conj:os-reflection-positivity-from-reeb` | E | no Lean reference | `` |
| `conj:photon-ir-zero-mode-bring` | E | no Lean reference | `` |
| `conj:prolate-fcc-quadrupole-wkb` | E | no Lean reference | `` |
| `conj:q-beta-transfer-eigenphase` | E | no Lean reference | `` |
| `conj:q-plancherel-asymptotic-skeleton` | E | no Lean reference | `` |
| `conj:qbeta-toroidal-harmonics-basis` | E | no Lean reference | `` |
| `conj:qou-motivic-galois-instance` | E | no Lean reference | `` |
| `conj:root-of-unity-mtc-truncation` | E | no Lean reference | `` |
| `conj:star-homogenized-one-cell-kinetic-binding` | E | no Lean reference | `` |
| `conj:substrate-parameter-locality` | E | no Lean reference | `` |
| `conj:three-phase-balmer-cutoff` | E | no Lean reference | `` |
| `conj:shell-transition-knot` | F | reference not found by name | `QOU.Core.ShellTransitionKnot` |
| `conj:archimedean-realisation-volume-compatibility` | G | theorem (not a hypothesis class) | `QOU.Archimedean.RealisationVolumeCompatibility.realisation_volume_compatibility` |
| `conj:b1-hyperbolic-rows-theorem` | G | axiom (not a hypothesis class) | `QOU.AppendixSurreals.B1HyperbolicRowsTheorem.b1_hyperbolic_rows` |
| `conj:bohr-radius-categorical` | G | theorem (not a hypothesis class) | `QOU.Archimedean.bohr_radius_categorical` |
| `conj:borel-zagier-qou-volumes` | G | def (not a hypothesis class) | `QOU.Transcendental.Volumes.QOUVolumesLinIndep` |
| `conj:c1-ggm-bar-parity-faces` | G | theorem (not a hypothesis class) | `QOU.Mass.DoorVParityNoIdentity.doorV_parity_no_identity` |
| `conj:categorical-fourier-peter-weyl` | G | theorem (not a hypothesis class) | `QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.pwFourier_class_of_central_idempotents` |
| `conj:categorical-reeb-exists` | G | theorem (not a hypothesis class) | `QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.split_calculus_reeb_exists` |
| `conj:categorical-reeb-unique` | G | theorem (not a hypothesis class) | `QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.split_calculus_reeb_unique_given_torus_speed` |
| `conj:chain-ring-comparison` | G | theorem (not a hypothesis class) | `QOU.Organic.benzene_weights` |
| `conj:color-superconductivity-borromean` | G | theorem (not a hypothesis class) | `QOU.Archimedean.first_order_transition` |
| `conj:composite-crossing-parity` | G | theorem (not a hypothesis class) | `QOU.Information.crossing_parity_eq_Z` |
| `conj:crystal-basis-resolves-mass-tower-open-problems` | G | theorem (not a hypothesis class) | `QOU.Archimedean.crystal_basis_reduction` |
| `conj:defect-legendrian-knot` | G | def (not a hypothesis class) | `QOU.AlgebraicSubstrate.defect_legendrian_knot` |
| `conj:dispersion-suppression-scale` | G | theorem (not a hypothesis class) | `QOU.Information.DispersionSuppressionScale.dispersion_suppression_scale` |
| `conj:e-infinity-page-identifications` | G | def (not a hypothesis class) | `QOU.BraidKnot.e_infinity_identifications` |
| `conj:em-coupling-bring-zero-mode` | G | theorem (not a hypothesis class) | `QOU.Archimedean.bring_zero_mode_additive_form` |
| `conj:fibre-polynomial-growth` | G | theorem (not a hypothesis class) | `QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.axiom_N0_five_way_equivalence` |
| `conj:fibre-preserves-fpdim` | G | theorem (not a hypothesis class) | `QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.axiom_N0_discharges_preserves_FPdim` |
| `conj:germ-commutator-q-curvature-conjecture` | G | theorem (not a hypothesis class) | `QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.fermionic_germ_curvature_class_of_independent_probes` |
| `conj:gs-spectral-decomposition-existence` | G | theorem (not a hypothesis class) | `QOU.BraidKnot.GBResidueSpectralSum.spectral_decomposition` |
| `conj:helicity-conservation` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.helicity_conservation` |
| `conj:hook-weight-derivation` | G | theorem (not a hypothesis class) | `QOU.EightfoldWay.beta4_hook` |
| `conj:hydrogen-shell-writhe` | G | theorem (not a hypothesis class) | `QOU.BringsSurface.hydrogen_shell_writhe_ruled` |
| `conj:hyperbolic-volume-transcendence` | G | def (not a hypothesis class) | `QOU.Archimedean.VolumeTripleAlgebraicallyIndependent` |
| `conj:knot-factor-frobenius-pairing` | G | def (not a hypothesis class) | `QOU.BraidKnot.HeckeFunctional.Canonical.markovKnotFactorC` |
| `conj:knot-mass-formula-unified` | G | theorem (not a hypothesis class) | `QOU.BraidKnot.knot_mass_unified` |
| `conj:lepton-equipartition` | G | def (not a hypothesis class) | `QOU.MassTheory.LeptonReading.KoideBalance` |
| `conj:magic-A-binding-formula` | G | theorem (not a hypothesis class) | `QOU.BraidKnot.magic_A_binding_formula` |
| `conj:magic-numbers-from-q` | G | def (not a hypothesis class) | `QOU.AtomicMass.magic_numbers_from_q` |
| `conj:mass-formula-regime-switching` | G | def (not a hypothesis class) | `QOU.BraidKnot.regimeSwitchedBinding` |
| `conj:n-v-leading-order-derivation` | G | theorem (not a hypothesis class) | `QOU.Observations.n_v_leading_order` |
| `conj:n-v-tower-depth-ninety` | G | theorem (not a hypothesis class) | `QOU.Observations.tower_depth_m_e_to_v_is_ninety` |
| `conj:ns-kummer-specialisation` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.ns_kummer_specialisation` |
| `conj:ns-obstruction-computation` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.ns_obstruction_computation` |
| `conj:ns-obstruction-tower` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.ns_obstruction_tower` |
| `conj:nuclear-word-classification` | G | theorem (not a hypothesis class) | `QOU.BraidKnot.nuclear_word_classification` |
| `conj:orbital-fourier-decomposition` | G | theorem (not a hypothesis class) | `QOU.Core.orbital_fourier_decomposition` |
| `conj:p-bandwidth-bound` | G | theorem (not a hypothesis class) | `QOU.InformationTheory.p_bandwidth_bound` |
| `conj:per-braid-mass-tower` | G | theorem (not a hypothesis class) | `QOU.BraidKnot.perBraidMassTower` |
| `conj:phi-q-aj-machinery-identification` | G | theorem (not a hypothesis class) | `QOU.BraidKnot.PhiQAJMachineryIdentification.phi_q_li2_q_unified_via_aj` |
| `conj:q-bkm` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.q_bkm_criterion` |
| `conj:q-integer-mass-formula` | G | def (not a hypothesis class) | `QOU.Interactions.binding_energy_bw` |
| `conj:q-ns-nonlinear-uniqueness` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.p1_nonlinear_uniqueness` |
| `conj:q-turbulence-spectrum` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.q_turbulence_spectrum` |
| `conj:qou-obstruction-reduction` | G | theorem (not a hypothesis class) | `QOU.BringsSurface.qou_obstruction_reduction` |
| `conj:reidemeister-mass-invariance` | G | theorem (not a hypothesis class) | `identity_preserved_by_shell_transition` |
| `conj:ring-closure-barrier` | G | def (not a hypothesis class) | `QOU.Organic.alexanderWeightDifference` |
| `conj:root-of-unity-truncation` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.root_of_unity_truncation_conditional` |
| `conj:shell-filling-cost-separation` | G | def (not a hypothesis class) | `QOU.Molecular.ShellFillingExchange.CostSeparation` |
| `conj:shell-filling-pairing-gap` | G | def (not a hypothesis class) | `QOU.Molecular.ShellFillingExchange.PairingGap` |
| `conj:single-volume-irrationality` | G | def (not a hypothesis class) | `QOU.Transcendental.Volumes.QOUVolumesIrrational` |
| `conj:six-term-per-derivation-weights` | G | def (not a hypothesis class) | `QOU.BraidKnot.SixTermPerDerivationWeights.binding_assembly` |
| `conj:tau-M-asymptotic-rep-theory` | G | theorem (not a hypothesis class) | `QOU.BraidKnot.tau_M_asymptotic_rep_theory` |
| `conj:tilting-module-rigidity` | G | lemma (not a hypothesis class) | `QOU.Archimedean.tilting_module_rigidity` |
| `conj:two-filtration-bridge-general` | G | theorem (not a hypothesis class) | `QOU.AlgebraicSubstrate.TwoFiltrationBridgeGeneral.bridge_map_general` |
| `conj:universality` | G | theorem (not a hypothesis class) | `QOU.FluidDynamics.p4_universality` |
| `conj:vertex-is-exceptional-divisor` | G | def (not a hypothesis class) | `QOU.vertex_is_exceptional_divisor` |
| `conj:vorticity-lower-bound` | G | def (not a hypothesis class) | `QOU.FluidDynamics.vorticity_lower_bound_conditional` |
