# Published theorems that Lean assumes as hypotheses

Bean `qou-fpjy`. Measured on `5aeaa30991` with [`scripts/lean-external-input-inventory.py`](../../scripts/lean-external-input-inventory.py), which defines the states and the limits of the textual match. Rerun it for current figures.

`#print axioms` does not show a cited theorem that is carried as a `Prop` hypothesis, so a result conditional on the literature prints the same axioms as an unconditional one. The script lists these hypotheses and what assumes them.

## Result

- 42 hypotheses name the exact cited result: 31 open, 1 reduced, 10 concluded somewhere in the corpus.
- 7 of the open or reduced ones are assumed by another declaration. No content block's `lean.ref` is among those declarations.
- 93 further classes and structures name a source but not the result, and 59 of them are assumed by some declaration. They need reading: some state a cited theorem and need the `Cited result:` link, others are a defined notion or a conjecture of this paper.
- Every citation key resolves to a reference record or a library entry.

## Linked hypotheses

| Hypothesis | Source | State | Declarations assuming it | Content blocks |
|---|---|---|---|---|
| `BostConnes.BostConnesProp18` | bost-connes1995#proposition:18 | open | 0 | none |
| `BostConnes.BostConnesProp8` | bost-connes1995#proposition:8 | open | 0 | none |
| `BostConnes.BostConnesThm5` | bost-connes1995#theorem:5 | open | 0 | none |
| `MathlibExt.CitedLattice.CuboctahedronEhrhart` | beck-robins2015#theorem:3.8 | concluded | 1 | none |
| `MathlibExt.CitedLattice.EhrhartMacdonaldReciprocity` | beck-robins2015#theorem:4.1 | open | 0 | none |
| `MathlibExt.CitedLattice.EhrhartTheorem` | beck-robins2015#theorem:3.8 | open | 0 | none |
| `MathlibExt.CitedLattice.WatsonFCC` | arxiv-1004.1435v1#display:p4-watson | open | 0 | none |
| `MathlibExt.KhesinAsymptoticLinking.KhesinTheorem25` | helicity03mmj#theorem:2.5 | proved in corrected form on every closed simply connected 3-manifold (see below), on ℝ³ (`MathlibExt.AsymptoticLinking.asymptotic_linking`) and on S³ with any volume form (`MathlibExt.ArnoldSphere.arnold_sphere_paths`), 2026-12-23; on a closed 3-manifold with a given map to S³ (`MathlibExt.ArnoldSphere.arnold_closed_manifold`). As stated it leaves the linking number free and fails for some choice (`MathlibExt.KhesinAsymptoticLinking.not_forall_setup`), 2026-12-23. Corrected statement: `MathlibExt.KhesinCorrected.KhesinTheorem25Closed`, proved 2026-12-27 on every closed simply connected 3-manifold (`MathlibExt.KhesinClosed.khesin_theorem_2_5`). 2026-12-26: the version of it that asked for linking numbers of almost all pairs of orbits closed by shortest geodesics is false (counterexample on S³ in the module docstring), and was replaced by one with a suitable system of paths | 0 | none |
| `MathlibExt.KhesinHelicityInvariance.FormsCalculus.KhesinTheorem22` | helicity03mmj#theorem:2.2 | concluded | 0 | none |
| `QOU.HyperbolicVolume.Neumann.NeumannTheorem1` (was `MathlibExt.NeumannChernSimonsRogers.NeumannTheorem1`) | cspaper#theorem:1 | concluded: proved, `QOU.HyperbolicVolume.Neumann.neumannTheorem1`, 2026-12-27 | 0 | none |
| `MathlibExt.Tetrahedron.KunibaOkado.KOQuantumTetrahedron` | arxiv-1208.1586v4#equation:2.40 | concluded | 0 | none |
| `MathlibExt.Tetrahedron.KunibaOkado.KOYGammaEqPhi` | arxiv-1302.6298v3#theorem:5 | concluded in type `A₂` (`QuantumR.koy_gamma_eq_phi`); the other types are open | 0 | none |
| `QOU.BraidsAndKnots.BarrettWestburySpherical.BarrettWestburyProp36` | arxiv-hep-th-9310164v2#proposition:3.6 | concluded | 0 | none |
| `QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA.DrinfeldKohnoCited` | none: a comparison of braidings, not Theorem A (corrected 2026-12-24) | concluded | 1 | none |
| `QOU.BraidsAndKnots.JohanssonBesselEdge.JohanssonLemma39` | arxiv-math-9906120v3#lemma:3.9 | open | 1 | none |
| `QOU.BringsSurface.ReyesCaroccaWeierstrass.ReyesCaroccaThm2` | arxiv-2211.08164v2#theorem:2 | open; as stated it leaves ℓ(nP) free and fails for some choice, given a genus 3 surface with an orbit of 24 points (`QOU.BringsSurface.ReyesCaroccaWeierstrass.not_reyesCaroccaThm2`), 2026-12-23. Corrected statement: `QOU.BringsSurface.ReyesCaroccaCorrected.ReyesCaroccaThm2`, proved as `CompactSurface.reyesCaroccaThm2`, 2026-12-24. The version for function fields of curves over an algebraically closed field of characteristic 0 is proved: `RiemannRoch.weierstrass_transitive_iff`, 2026-12-24 | 1 | none |
| `QOU.Core.YekutieliZhangReesDualizing.YekutieliZhangThm62` | arxiv-math-9804005v3#theorem:6.2 | open | 0 | none |
| `QOU.Eightfold.ButruilleNK.ButruilleThm1` | arxiv-math-0612655v1#theorem:1 | concluded (`butruilleThm1_fourModels`) | 1 | none |
| `QOU.FluidDynamics.DeTurckGluck.DeTurckGluckR3` | 0406276v1#theorem:7 | open | 0 | none |
| `QOU.FluidDynamics.DeTurckGluck.DeTurckGluckS3H3` | 0406276v1#theorem:7 | open | 0 | none |
| `QOU.FluidDynamics.KhesinHelicityR3.KhesinTheorem22` | helicity03mmj#theorem:2.2 | concluded | 0 | none |
| `QOU.Mass.AndersenMistegard.AndersenMistegardThm2` | arxiv-1811.05376v4#theorem:2 | open | 0 | none |
| `QOU.Mass.KohnoThm128.KohnoBCD` | kohno1987-aif#theorem:1.2.8 | open | 0 | none |
| `QOU.Mass.KohnoThm128.KohnoThm128TypeA` | kohno1987-aif#theorem:1.2.8 | open | 0 | none |
| `QOU.Mass.KohnoThm128.KohnoTypeA` | kohno1987-aif#theorem:1.2.8 | concluded | 0 | none |
| `QOU.Mass.KohnoThm128.KohnoUqTypeA` | kohno1987-aif#theorem:1.2.8 | open | 0 | none |
| `QOU.MassTheory.LiWangRegulatorPeriods.LiWangThm33` | arxiv-math-0604057v2#theorem:3.3 | open | 1 | none |
| `QOU.MassTheory.McSpiritRolenModularResurgence.McSpiritRolenCor16` | arxiv-2505.00799v2#corollary:1.6 | proved for the concrete notions (`mcSpirit_rolen_corollary_1_6`), which now carries the link; nothing assumes the abstract form | 0 | none |
| `QOU.MassTheory.RacahSchultenGordon.QSchultenGordon` | arxiv-math-0305113v3#proposition:4.1.1 | concluded | 3 | none |
| `QOU.MassTheory.TetrahedronDimerPacking.CEGNoOverlap` | arxiv-1001.0586v3#theorem:1 | open | 1 | none |
| `QOU.Observations.BianeConcentration.BianeTheorem1` | arxiv-math-0006111v2#theorem:1 | open | 0 | none |
| `QOU.Observations.BianeConcentration.BianeTheorem2` | arxiv-math-0006111v2#theorem:2 | open | 0 | none |
| `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17` | modularqholonomicmodules#theorem:1.7 | concluded (`QOU.QCalculus.GaroufalidisWheelerFigureEight.gwTheorem17`, 2026-12-24) | 0 | none |
| `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17a` | modularqholonomicmodules#theorem:1.7 | concluded (`QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17a_holds`, 2026-12-24) | 1 | none |
| `QOU.QCalculus.GaroufalidisWheelerFigureEight.GWTheorem17b` | modularqholonomicmodules#theorem:1.7 | concluded (`QOU.QCalculus.GaroufalidisWheelerFigureEight.gwTheorem17b`, 2026-12-24) | 1 | none |
| `QOU.QCalculus.GaroufalidisWheelerHypergeometric.GWTheorem14` | modularqholonomicmodules#theorem:1.4 | open | 0 | none |
| `QOU.QCalculus.GaroufalidisWheelerPochhammerModule.GWTheorem15` | modularqholonomicmodules#theorem:1.5 | reduced | 0 | none |
| `QOU.QCalculus.GaroufalidisWheelerPochhammerModule.GWTheorem15Monodromy` | modularqholonomicmodules#theorem:1.5 | concluded | 1 | none |
| `QOU.QCalculus.GaroufalidisWheelerPochhammerModule.OmegaSModular` | modularqholonomicmodules#theorem:1.5 | open | 1 | none |
| `QOU.Springer.SpringerThm21` | arxiv-1909.06744v1#theorem:2.1 | concluded (`QOU.Springer.springerThm21_of_pointCounts`, 2026-12-23, given the two point counts) | 0 | none |
| `VanDerPutReversat.Prop1_3_part2` | afst-2007-6-16-3-665-0#proposition:1.3 | open | 0 | none |
| `VanDerPutReversat.Prop1_3_part3` | afst-2007-6-16-3-665-0#proposition:1.3 | open | 0 | none |

## Unlinked candidates that a declaration assumes

| Hypothesis | Source | State | Declarations assuming it | Content blocks |
|---|---|---|---|---|
| `MonoidalCalcVar.HasMonoidalEOM` | kobayashi1963, wald1984 | open | 2 | none |
| `PNeqNpEquivalence.WenzlCriterion` | wenzl1988 | concluded for the Hecke algebras over every field (`SemisimpleCriterion.wenzlCriterion_hecke`) | 2 | none |
| `QOU.AlgebraicSubstrate.BlowupYekutieli` | yekutieli2010 | derived if the obstructions do not depend on the lifts (`blowupYekutieli_of_independent`) | 4 | `prop:tower-lifting-obstruction` |
| `QOU.AlgebraicSubstrate.IsTannakaKreinDual` | deligne1990, tannaka1939 | concluded | 1 | none |
| `QOU.AlgebraicSubstrate.IsWeilZeta` | milne2013, rosen2002, weil1948 | concluded | 30 | `thm:hasse-weil-bound` |
| `QOU.AlgebraicSubstrate.WignerAxiom` | wigner1960 | open | 3 | none |
| `QOU.AppendixSurreals.ArchimedeanIsStandardPart` | robinson1966 | removed 2026-12-28; the claim behind it is false near `q = 1`: `QOU.StandardPartOfUniverse.standard_part_of_universe` | 0 | `prop:standard-part-of-universe` |
| `QOU.AppendixSurreals.HahnSubstrate` | ehrlich2012 | proved 2026-12-28 for the surreal numbers and every transcendental jet: `QOU.AppendixSurreals.hahnSubstrate_surreal` | 2 | `prop:surreal-power-series` |
| `QOU.AppendixSurreals.KashaevSurreal` | kashaev1997 | open in general (the volume conjecture); proved 2026-12-28 for the expansion of the figure-eight knot: `QOU.AppendixSurreals.kashaevSurreal_figureEight` | 2 | `conj:kashaev-volume-conjecture` |
| `QOU.AppendixSurreals.OnPModularHecke` | conway1976 | refuted 2026-12-28 for every family with one cell on one strand: `QOU.AppendixSurreals.not_onPModularHecke_of_card_one` | 2 | `prop:infinitesimal-relaxations-collapse` |
| `QOU.Archimedean.BWQIndependence` | borel1974 | open | 1 | none |
| `QOU.Archimedean.BlochSuslinUniqueness` | bloch2000, suslin1991 | concluded | 1 | `conj:archimedean-functor-uniqueness` |
| `QOU.Archimedean.BringZeroModeBlochClass` | suslin1991 | concluded | 1 | `conj:em-coupling-bring-zero-mode`, `prf:em-coupling-bring-zero-mode-sketch` |
| `QOU.Archimedean.CrystalBasisCorrespondence` | brundankleshchev2009, lecouvey2007 | open | 1 | `conj:crystal-basis-resolves-mass-tower-open-problems` |
| `QOU.Archimedean.DeeperFillers.Cl_2_PentagonIdentity` | zagier1986 | concluded in corrected form (`instCl_2_PentagonIdentity`) | 2 | `prop:cl2-pentagon-unit-circle` |
| `QOU.Archimedean.SubstantiveFillers.Cl_2_PentagonHolds` | zagier1986 | concluded | 4 | none |
| `QOU.Archimedean.SymCharacterEqual` | murphy1992 | concluded | 1 | none |
| `QOU.Archimedean.UpstreamAdditions.Cl_2_DoubleAngle` | zagier1986 | concluded | 1 | none |
| `QOU.Archimedean.UpstreamAdditions.ComplexLiTwoUnitCircleClassical` | zagier1986 | concluded | 1 | none |
| `QOU.ArchimedeanUniverse.AlphaEmFixedPointNormalization` | suslin1991 | open | 1 | `prf:em-coupling-fixed-point`, `prop:em-coupling-fixed-point` |
| `QOU.ArchimedeanUniverse.ChernSimonsCorrectionConjecture` | witten1989 | open | 1 | none |
| `QOU.BraidKnot.CrystalRMatrixSubLemma` | brundankleshchev2009, hoefsmit1974, mathas1999, wenzl1988 | concluded | 2 | none |
| `QOU.BraidKnot.HasStrictComplementarity` | schrijver1986theory | concluded | 2 | none |
| `QOU.BraidKnot.Keystone.JucysMurphySpectrum` | wenzl1988 | concluded | 9 | none |
| `QOU.BraidKnot.LevelSufficient` | jones1987 | concluded | 2 | none |
| `QOU.BraidKnot.NobleGasMultiOperator` | boyd-vandenberghe-2004 | concluded | 2 | none |
| `QOU.BraidKnot.PanelRankDecomposition` | geckpfeiffer2000, hu-mathas2012graded, mathas2004mackey | concluded for a family of subspaces with nested blocks (`PanelImageStructure.toRankDecomposition`); that the panel images form such a family is open | 1 | none |
| `QOU.BraidKnot.QbetaC3StructuralFormClass` | jones1985 | open | 1 | none |
| `QOU.BraidKnot.QbetaC4StructuralFormClass` | jones1985 | open | 1 | none |
| `QOU.BraidKnot.SnWedderburnPartitionBridge.SnIsotypicSpechtSplit` | vershik-kerov1977 | concluded | 17 | none |
| `QOU.BraidsAndKnots.BorromeanBlochGroupElement` | neumann-zagier1985 | concluded | 3 | none |
| `QOU.BraidsAndKnots.CategoricalLinkingOperation` | kassel1995 | retired 2026-12-28: `linking_operation_properties` proves when each property holds | 0 | `prop:categorical-linking-operation` |
| `QOU.BraidsAndKnots.LusztigCanonicalBasisQEq1` | kazhdan-lusztig1979, lusztig1990 | open | 3 | none |
| `QOU.BraidsAndKnots.M1DescentDPPConvergence.DescentDPPMarginConvergence` | ivanov-olshanski2003, johansson2001 | retired 2026-12-28: `QOU.BraidsAndKnots.FirstOddMoment.m1_pos` proves the positivity for every `n ≥ 3` without it | 0 | none |
| `QOU.BraidsAndKnots.MarkovTraceCyclic` | jones1987 | open | 3 | none |
| `QOU.BraidsAndKnots.PoincareLefschetzBorromean` | lefschetz1926, neumann-zagier1985 | concluded | 3 | none |
| `QOU.BraidsAndKnots.TypeBFoldingCpt` | lusztig2003 | concluded in type A (`TypeBFold.instTypeBFoldingCpt`) | 7 | `prop:diagram-fold-fixed-subgroup` |
| `QOU.BraidsAndKnots.WeinbergAngleCategorical` | jones1987 | open | 1 | `conj:categorical-higgs-mechanism` |
| `QOU.BraidsAndKnots.WeinbergAngleCategorical` | jones1987 | open | 1 | none |
| `QOU.BraidsAndKnots.WenzlRecipeSpec` | wenzl1988 | open | 1 | none |
| `QOU.Brings.CategoricalLagrangianDMCubic.QDonagiMarkmanCubicCondition` | donagi-markman1994, donagi1997 | retired 2026-12-28: the criterion is proved, `QOU.DividedPowerPotential.donagi_markman_tfae` | 0 | none |
| `QOU.BringsSurface.MISWAbelianisation` | yekutieli2015 | derived for ordered products and along paths (`misw_abelianisation_path`) | 1 | `prop:mi-sw-abelianisation` |
| `QOU.Machinery.StrongAJFigureEight.TransferLemmas` | nguyen-tran-2021 | concluded over a localisation of the coefficients: `QOU.BraidsAndKnots.FigureEightJones.transferLemmas_recOp`, 2026-12-28; over the Laurent polynomials it fails for this operator (`not_transferLemmas_recOp`) | 1 | none |
| `QOU.MassTheory.NucleonSplittingLegendreCoulomb.TwoChannelNucleonSplittingHypothesis` | cottingham1963 | open | 1 | none |
| `QOU.MathlibExt.SDPRealUniqueness.SDPSlaterUniqueness` | alizadeh-haeberly-overton-1997, boyd-vandenberghe-2004 | concluded | 2 | none |
| `QOU.MathlibExt.WenzlSchurElement.SchurElementCriterion` | geckpfeiffer2000 | open | 1 | none |
| `QOU.Nuclear.CompositeBetaShapeAndBenchmarkUpgrade.CompositeBetaShapeAndBenchmarkClass` | behrens-buhring1971 | open | 1 | none |
| `QOU.Nuclear.FccGamowTellerSelection.FccGamowTellerSelectionClass` | behrens-buhring1982 | open | 1 | none |
| `QOU.Observations.NVBringAction` | bring1786 | retired 2026-12-28: replaced by `exists_traceFixing_action` | 0 | `prop:trace-fixing-symmetric-group-action` |
| `QOU.QBeta.DirectionSanityGate.DirectionSanityGateClass` | pr1850 | open | 1 | `rem:q-beta-direction-sanity-gate` |
| `QOU.QBeta.QOneShadowGate.QOneShadowGateClass` | pr1786 | open | 1 | none |
| `QOU.QBeta.RadiusOfConvergenceGate.RadiusOfConvergenceGateClass` | pr1727 | open | 1 | `conj:q-beta-radius-of-convergence-gate` |
| `QOU.QPochhammer.GeometricShape` | futer-gueritaud-angled, thurston1978 | open | 3 | `conj:shared-denominator-cusp-holonomy` |
| `QOU.QuantumSu2Relations` | kassel1995 | open | 12 | none |
| `QOU.StandardModel.ComplexSkewCayleyJarlskog.ComplexSkewCayleyJarlskogClass` | kobayashi-maskawa1973 | concluded | 1 | none |
| `QOU.StandardModel.NeutronLifetimeWeakBridgeClass` | behrens-buhring1982 | open | 3 | `prop:weak-kms-passivity-and-neutron-lifetime` |
| `QOU.StandardModel.StrongCPNearestNeighborSU3.StrongCPNearestNeighborSU3Class` | ellis-gaillard1979 | concluded | 1 | none |
| `QOU.Torsion.HasYangMillsMassGap` | jaffe2006 | concluded | 3 | none |
| `QOU.YoungIdempotent.YoungSym3Eigenvalue` | mathas1999 | open | 1 | none |

## The two instances named in the bean

`IsOcneanuWeightSystem` (Wenzl 1988) was deleted on 2026-11-15; the weights are now the theorem `SchurWeyl.JimboGL.markov_tr_blockE`. `S5bbClosure` assumes a fitted value, not a published theorem, so it is not an external input.

## Literature

No external result is used or claimed here. The marker is the existing `Cited result:` link of the skill `cited-result-escalation`, not a new one.
