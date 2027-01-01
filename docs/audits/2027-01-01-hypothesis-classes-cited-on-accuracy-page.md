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
