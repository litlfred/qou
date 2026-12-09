-- Quantum Observable Universe — Lean 4 Formalization
import QOU.MassTheory.LeptonBundleNahmTauR6L
import QOU.MassTheory.BorromeanNormalForm
import QOU.BraidsAndKnots.BurauB3Faithful
import QOU.MassTheory.FiveTwoOffset.Defs
import QOU.MassTheory.FiveTwoOffset.Bounds
import QOU.MassTheory.FiveTwoOffset.Perturb
import QOU.MassTheory.FiveTwoOffset.Signs
import QOU.MassTheory.LeptonBundleNahmTauSelector
--
import QOU.BringsSurface.QGenericBase
import QOU.BringsSurface.QGenericBaseReal
import QOU.BringsSurface.TwistSignTorsor
import BraidKnotOctonion.CoveringDegreeRamification
import MathlibExt.GermStabiliserCyclic
import MathlibExt.CombinatorialMapQuotient
import MathlibExt.CombinatorialMapEuler
import MathlibExt.CycleCountSwap
import MathlibExt.MapGenusNonneg
import BraidKnotOctonion.GenusFourFromEquivariantMap
import BraidKnotOctonion.A5LeastHyperbolicChi
import BraidKnotOctonion.S5StrongSymmetricGenus
import BraidKnotOctonion.A5VoltageMapChi
import QOU.BringsSurface.EquivariantSurfaceAndBranchedPullback
import QOU.BringsSurface.IcosahedralBranchedCoversG2
import QOU.BringsSurface.HurwitzBoundAndTriangleGroups
import QOU.BringsSurface.HurwitzDartWalkAndChevalleyWeilA5
import BraidKnotOctonion.GenusFourFromGermStabilisers
import QOU.EightfoldWay.AmbientInvolutionDoesNotDecideType
import QOU.EightfoldWay.CommutativeImageDegeneration
import QOU.EightfoldWay.ConnectedSumAnnihilator
import QOU.EightfoldWay.ContactDistributionRank
import QOU.EightfoldWay.HyperbolicVolumeFormType
import QOU.EightfoldWay.IndecomposableQuotientPrune
import QOU.EightfoldWay.SelfDualSectorConfinement
import BraidKnotOctonion.OctonionicSu3RankObstruction
import QOU.EightfoldWay.FlavourColourDiscriminator
import QOU.EightfoldWay.ObstructionClassForcesComplexType
import QOU.EightfoldWay.ObstructionH2
import QOU.EightfoldWay.ObstructionH2Mathlib
import QOU.EightfoldWay.GaloisOrbitTransport
import QOU.EightfoldWay.IntertwinerFromGenerators
import QOU.EightfoldWay.PointwiseAgreementOnReduced
import QOU.EightfoldWay.GaugeAnsatzNesting
import QOU.EightfoldWay.PtolemyTwist
import QOU.EightfoldWay.SubgroupExtensionObstruction
import QOU.EightfoldWay.Sym2AdjointSpinTwo
-- This project formalizes the mathematical content of the QOU manuscript.
-- Each chapter has a corresponding Lean file.
-- Status tracking:
--   - Unproved goals are marked with placeholder tactics
--   - `proof-objects.json` in the repo root tracks formalization status
--   - LeanBlueprint macros in the LaTeX source link to declarations here

-- NOTE: Leitner2005 has moved to folio/leitner2005-formal-groups/lean/
-- import Leitner2005

import QOU.Core.Basic
import QOU.Core.HeckeDiracCovarianceObstructions
import QOU.Core.NamedChoiceWave2Closures
import QOU.Core.LawvereCut
import QOU.Core.MertensEpsForm
import QOU.Core.CutApply
import QOU.Core.OddModulus
import QOU.Core.TrigStep
import QOU.Core.ArchimedeanStep
import QOU.Core.AdelicMassPlaces
import QOU.Core.SpectralDualityAndClarkResolvent
import QOU.Core.MatrixPolynomialConj
import QOU.Core.CutApplyOrder
import QOU.Core.LogCutOrder
import QOU.Core.ContactSpectralLogCuts
import QOU.Core.ExpCutAdd
import QOU.Core.ExpLogCut
import QOU.Core.LogCutAdd
import QOU.Core.LogCutMulPos
import QOU.Core.ChainTraceFactorLogCuts
import QOU.Core.MultiplicityNotExtensiveCuts
import QOU.Core.FHWExponentWindowAlgebra
import QOU.Core.IntraOrderingInvarianceConfinement
import QOU.Core.FreeEnergyReadingIsSignedBlocks
import QOU.Core.ChainTraceFactorRealAlgebra
import QOU.Core.HyperrealLimitTransferAlgebra
import QOU.Core.BranchIntegerPinningAlgebra
import QOU.Core.PhiQConvergenceAlgebra
import QOU.Core.GrothendieckPeriodDischargeAlgebra
import QOU.Core.ClosureNormalisationDefectAlgebra
import QOU.Core.FreeEnergyReadingIsSignedAlgebra
import QOU.Core.IntraOrderingInvarianceAlgebra
import QOU.Core.SegmentCollisionDatumAlgebra
import QOU.Core.SymmetricRunTailRealAlgebra
import QOU.Core.LogDetThreeBodySignAlgebra
import QOU.Core.UniversalityVolumeBlindAlgebra
import QOU.Core.EnergyBridgeLogUniquenessAlgebra
import QOU.Core.LevelWeightSignAlgebra
import QOU.Core.TriangularStripRealAlgebra
import QOU.Core.TwoRoutesProtonMassAlgebra
import QOU.Core.JetOrderIndependenceAlgebra
import QOU.Core.ContactSpectralFunctionalRealAlgebra
import QOU.Core.RegularityAlgebra
import QOU.Core.ColourFidelityRealAlgebra
import QOU.Core.KenyonChainKronRealAlgebra
import QOU.Core.A4InterfaceMagnitudeAlgebra
import QOU.Core.BarWeightAlgebra
import QOU.Core.MobiusMutualChannelAlgebra
import QOU.Core.ZagierCaseCCertificate
import QOU.Core.KashaevLevelProduct
import QOU.Core.KZLocalMonodromyAlgebra
import QOU.Core.Cech.CoefficientChange
import QOU.Core.Cech.DominantCover
import QOU.Core.Cech.CofinalCover
import QOU.Core.Cech.SimplicialCohomology
import QOU.Core.Cech.TetrahedronNerve
import QOU.Core.Cech.Genus4DegreeLinear
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCover
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra
import QOU.Core.Cech.Genus4GaussBonnet
import QOU.Core.PL.LinkShape
import QOU.Core.PL.LinkPositions
import QOU.Core.PL.PlaneCollinear
import QOU.Core.PL.PolygonIndex
import QOU.Core.Braid.StokesBoundary
import QOU.Core.Cech.SplitFamily
import QOU.Core.PL.VertexFunction
import QOU.Core.Braid.Eigenpair
import QOU.Core.EuclideanSqrt
import QOU.Core.HeckeBlockHoefsmitOrth42
import QOU.Core.HeckeBlockTLHecke32
import QOU.Core.HeckeBlockTLHecke33
import QOU.Core.HeckeBlockTLHecke41
import QOU.Core.HeckeBlockTLHecke51
import QOU.Core.HeckeBlockBondCubicY311
import QOU.Core.HeckeBlockBondCubicY2111
import QOU.Core.HeckeBlockBondCubicY221
import QOU.Core.HeckeBlockPairTraces
import QOU.Core.PolylogArgumentAlgebra
import QOU.Core.BlochWignerArgumentAlgebra
import QOU.Core.QuantumDilogTrunc
import QOU.Core.DilogArgumentMaps
import QOU.Core.FiveTwoRootVieta
import QOU.Core.FiveTwoSaddleCubic
import QOU.Core.ComplexCutDomains
import QOU.Core.BlochRigidityAlgebra
import QOU.Core.BindingLawClassInvariants
import QOU.Core.BindingScaleCandidates
import QOU.Core.RingInverse
import QOU.Core.DLadderRadiusAlgebraicity
import QOU.Core.FiveTwoSaddleSumRule
import QOU.Core.ClassicalLogBindingCycleCount
import QOU.Core.BondRuleGeneralN
import QOU.Core.ImQAnchorCarrier
import QOU.Core.BondCutSymmetryFibreTowerBound
import QOU.Core.LadderConventionLocalisation
import QOU.Core.FiveTwoArgSector
import QOU.Core.QTetFccDeficitClosedForm
import QOU.Core.SpectatorEnergyMap
import QOU.Core.FiveTwoLevelSevenBridge
import QOU.Core.E0TowerWordWeights
import QOU.Core.LeverLogDerivative
import QOU.Core.LaurentBoundedness
import QOU.Core.BraidImageEigenphaseAlgebraic
import QOU.Core.HorizontalTranslationGroup
import QOU.Core.IdealTetrahedronShapeCycle
import QOU.Core.UnitSphereInversion
import QOU.Core.MobiusDivisionRing
import QOU.Core.RileyParabolicRepresentation
import QOU.Core.IdealGluingCombinatorics
import QOU.Core.RileyIdealTriangulations
import QOU.Core.IdealGluingCycles
import QOU.Core.RileyPoincareWords
import QOU.Core.QuaternionPoincareExtension
import QOU.Core.RileyKnotGroups
import QOU.Core.StrongCPWritheCancellationAndStringTension
import QOU.Core.collatz_three_forms
import QOU.Core.collatz_contact_boundary
import QOU.Core.WholeWordRatioBound
import QOU.Core.UniformShuntPressure
import QOU.Core.TwoChannelTotalBindingFloor
import QOU.Core.TowerHeightAttack
import QOU.Core.TowerDissipativeReadings
import QOU.Core.SqueezeModulus
import QOU.Core.SDPStrongDuality
import QOU.Core.SpuriousClosureBinding
import QOU.Core.SingleCrossingAlwaysBinds
import QOU.Core.RingMassLinkingThreeStrand
import QOU.Core.RelativeReebDatum
import QOU.Core.QbetaFmapPowerClassPrune
import QOU.Core.QReebEigenphaseCompact
import QOU.Core.PressureRadiusGrowth
import QOU.Core.PhotonDiscussionChecks
import QOU.Core.OhtsukiKappaDependence
import QOU.Core.NucleonSplitGibbsEnergyAnalytic
import QOU.Core.MassiveKenyonChainReal
import QOU.Core.MassVolDensity
import QOU.Core.MassComparison
import QOU.Core.MarginalRatioExtensivity
import QOU.Core.LadderUniformBound
import QOU.Core.LadderFactorBound
import QOU.Core.LadderCosClash
import QOU.Core.InvSquareSeriesLocatedCut
import QOU.Core.GrothendieckPeriodDownstreamConjectures
import QOU.Core.GeometricDepletion
import QOU.Core.GaugeFieldFluidDynamics
import QOU.Core.GammaGammaIsospinChannel
import QOU.Core.GammaGammaVertexEigenvalues
import QOU.Core.CoordinationSurfaceDeficit
import QOU.Core.CoordinationBulkCriterion
import QOU.Core.SurfaceExponentChainAlgebra
import QOU.Core.SurfaceLawTower
import QOU.Core.PeriodPhaseAlgebra
import QOU.Core.BlochDefectCalculusAlgebra
import QOU.Core.FiveTwoHornAlgebra
import QOU.Core.FiveTwoHornGeneric
import QOU.Core.IntegerComplementIm
import QOU.Core.BringCycleCount
import QOU.Core.Fig8Li2Zeta6Motivic
import QOU.Core.B3AggSecantCharacterisation
import QOU.Core.IntegerStabilityAlgebra
import QOU.Transcendental.MassTheory.B3AggSecantExponent
import QOU.Transcendental.MassTheory.IntegerStability
import QOU.Core.GammaGammaEscapesSingleCrossing
import QOU.Core.FiveTwoFlattenedPentagon
import QOU.Core.FiveTwoExtendIdentification
import QOU.Core.FiveTwoEnvelopeWiring
import QOU.Core.FiveTwoBranchPinnedB
import QOU.Core.FccContinuumPressureRadius
import QOU.Core.EnergyScaleMap
import QOU.Core.E0ReductionWordCount
import QOU.Core.E0PlanckReading
import QOU.Core.DiprotonSecondOrder
import QOU.Core.DiprotonResponseClosedForm
import QOU.Core.DEigenphaseRealOrImaginary
import QOU.Core.CrossNucleonPairWedderburnZRemoval
import QOU.Core.ConvolutionFlowFibre
import QOU.Core.ConditionalCorollaries
import QOU.Core.BraneTowerResolvent
import QOU.Core.BondDecayRates
import QOU.Core.BindingMassRung
import QOU.Core.BarReflectionGridSelectionReal
import QOU.Core.BarEvenForcesStationarity
import QOU.Core.AlphaEmT35Linchpin
import QOU.Core.AlphaEmFormCConditionalContent
import QOU.Core.AlphaEmDysonChain
import QOU.Core.BindingIntegerWeights
import QOU.Core.FlatSunsetConnectedPeriod
import QOU.Core.BringMaassTypes
import QOU.Core.BringSpectralSunset
import QOU.Core.QExpEntire
import QOU.Core.PretzelRemainderFromPtolemy
import QOU.Core.MobiusKernel
import QOU.Core.MassComputationChainRoadmap
import QOU.Core.LinearChainBondFactorization
import QOU.Core.InterfaceVertexArity
import QOU.Core.HyperrealStandardPartAndLimitBridge
import QOU.Core.FloorRemainderFromDerivedShapeFields
import QOU.Core.ECatBlockDecomposition
import QOU.Core.BondLengthSumTail
import QOU.Core.LagrangeSpectralWeight
import QOU.Core.WeightedBorelCoeff
import QOU.Core.QPochhammerThetaTerm
import QOU.Core.QThetaPairing
import QOU.Core.BalancedThetaRecentring
import QOU.Core.CrossingDiscriminant
import QOU.Core.QHankelPochhammer
import QOU.Core.C1ConnectionAlgebraicIdentities
import QOU.Core.C1SeriesCoeffs
import QOU.Transcendental.Realisation.CutRealisation
import QOU.Core.DigitTower
import QOU.Core.OpenProblemChecks
import QOU.Core.BaezDuarteTower
import QOU.Core.TauComplexity
import QOU.Core.OpenProblemQSeries
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue
import QOU.Transcendental.Bridges.Liouville.OpenProblemDichotomies
import QOU.Transcendental.Bridges.Liouville.NavierStokesDichotomy
import QOU.Transcendental.Bridges.Periods.BaezDuarte
import QOU.Transcendental.Realisation.RealSqrt
import QOU.Core.CuspExcursion
import QOU.Core.QLiouville
import QOU.Core.LiouvilleFunctionField
import QOU.Core.LacunaryRecurrence
import QOU.Transcendental.Bridges.Liouville.CuspExcursion
import QOU.Core.ConjectureCutForms
import QOU.Transcendental.Realisation.ConjectureCutRealisation
import QOU.Core.AlternatingSeriesStep
import QOU.Core.KashaevSaddleFloor
import QOU.Core.KashaevWindow
import QOU.Core.LogSinCut
import QOU.Core.SinPiCut
import QOU.Core.CutLeOrder
import QOU.Core.PeriodConjectureCuts
import QOU.Transcendental.Bridges.Periods.Catalan
import QOU.Transcendental.Bridges.Periods.ClausenPiThird
import QOU.Core.ExpStep
import QOU.Transcendental.Bridges.Exponential.Exp
import QOU.Transcendental.Bridges.Exponential.Trig
import QOU.Core.ThetaStep
import QOU.Transcendental.Bridges.Exponential.Theta
import QOU.Core.OddPowerStep
import QOU.Core.QGammaStep
import QOU.Core.QGammaAtlas
import QOU.Core.QGammaTower
import QOU.Transcendental.Bridges.Periods.Log
import QOU.Transcendental.Bridges.Periods.Arctan
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Core.PolylogStep
import QOU.Transcendental.Bridges.Periods.Polylog
import QOU.Transcendental.Bridges.Periods.Zeta
import QOU.Core.CutAtlas
import QOU.Core.ExpAtlas
import QOU.Core.ArgAtlas
import QOU.Transcendental.Bridges.Periods.ComplexLog
import QOU.Core.TowerProfile
import QOU.Core.QExpAtlas
import QOU.Core.QExpEulerStep
import QOU.Core.QDifferenceHypertranscendence
import QOU.Core.AntitoneWeightedTail
import QOU.Core.CutAtlasCech
import QOU.Core.LiouvilleStep
import QOU.Transcendental.Bridges.Liouville.Liouville
import QOU.Core.LiouvilleGeneral
import QOU.Core.DividedPowerGrowth
import QOU.Core.CutSheaf
import QOU.Transcendental.Realisation.AgreeRealisation
import QOU.Core.GammaStep
import QOU.Transcendental.Bridges.Gamma.GammaRat
import QOU.Core.GammaAtlas
import QOU.Transcendental.Bridges.Gamma.GammaAtlas
import QOU.Core.PeriodTranscendenceCuts
import QOU.Transcendental.Bridges.Periods.PeriodTranscendence
import QOU.Core.CutArithmetic
import QOU.Transcendental.Realisation.CutArithmeticRealisation
import QOU.Core.AlgebraicRootCut
import QOU.Transcendental.Realisation.AlgebraicRootRealisation
import QOU.Core.PolynomialCut
import QOU.Transcendental.Realisation.PolynomialCutRealisation
import QOU.Core.VolumeConjectureCuts
import QOU.Transcendental.Bridges.Exponential.CosRootOfUnity
import QOU.Transcendental.Realisation.CutOrderRealisation
import QOU.Transcendental.Bridges.Periods.VolumeConjectureFourOne
import QOU.Core.MonomialAlgebraicCut
import QOU.Transcendental.Realisation.MonomialAlgebraicRealisation
import QOU.Core.GammaMonomialCuts
import QOU.Core.GammaMonomialAlgebra
import QOU.Core.BraidSpectralConjectures
import QOU.Core.PolylogTermAlgebra
import QOU.Core.PolylogCoefficientIdentities
import QOU.Transcendental.Core.PolylogBernoulliCoeff
import QOU.Transcendental.Bridges.Gamma.GammaMonomial
import QOU.Core.CutArithmeticSigned
import QOU.Transcendental.Realisation.CutArithmeticSignedRealisation
import QOU.Core.PhotonConeSpeed
import QOU.Core.QStep
import QOU.Core.TarskiSign
import QOU.Core.QStepIdentities
import QOU.Core.CharPDenominatorCountermodels
import MathlibExt.FormalWeierstrassLaurentODE
import QOU.MassTheory.MTower.KenyonLambdaDividedPower
import QOU.MassTheory.MTower.ColourTailBound
import QOU.Core.TarskiSignKashaev
import QOU.Core.KashaevHermitianCertificate
import QOU.Core.ExteriorAntisymmetryDerivation
import QOU.Core.ExteriorPivotalTraceAndWedgeDuality
import QOU.Core.TarskiSignKashaevGen
import QOU.Core.KashaevHabiroBridge
import QCalculus.HabiroDoubleTwist
import QCalculus.HabiroColoredJones
import QCalculus.HabiroTrefoil
import QCalculus.HabiroTrefoilUniversal
import QOU.Observations.FigureEightKashaevOscillation
import QOU.Core.TarskiSignUnbounded
import QOU.Core.TarskiSignBernstein
import QOU.Core.TarskiSignKashaevGen2
import QOU.Core.KashaevReflection
import MathlibExt.Core
import MathlibExt.QuadraticIrrationalBadlyApproximable
import QOU.Core.MarkovTrace
import HeckeTemperleyLieb.HeckeToTemperleyLieb
import HeckeTemperleyLieb.TraceRadicalNondegenerate
import QOU.Transcendental.MathlibExt.LocalCocycleTransport
import QOU.Transcendental.MathlibExt.LocalCocycleGenerated
import QOU.Transcendental.MathlibExt.PathLebesgue
import HeckeTemperleyLieb.TemperleyLiebSpanning
import HeckeTemperleyLieb.TemperleyLiebWedderburn
import HeckeTemperleyLieb.TemperleyLiebNormalForm
import HeckeTemperleyLieb.TemperleyLiebClosure
import HeckeTemperleyLieb.TemperleyLiebWordBlocks
import HeckeTemperleyLieb.TemperleyLiebThresholdBridge
import HeckeTemperleyLieb.TemperleyLiebDeltaRule
import HeckeTemperleyLieb.MacdonaldTelescope
import HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure
import HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality
import QCalculus.MathlibExt.QuantumDilogarithm
import QCalculus.QuantumDilogarithmInfinite
import QOU.Transcendental.Information.SingleKnotPressure
import QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.ModularDoubleShiftCocycle
import QOU.Transcendental.QCalculus.PhiBProd
import QOU.Transcendental.MathlibExt.PolylogarithmReal
import MathlibExt.YekutieliIntegration
import CompactQuantumMetrics.SDP
import CompactQuantumMetrics.SDPEmptyConstraints
import CompactQuantumMetrics.SDPRealUniqueness
-- The complex dilogarithm and its analytic continuation off the unit disc.
-- `ComplexDilogarithm` was ORPHANED from this root — `lake build` compiles only
-- `QOU.lean`'s import closure, so a module nothing imports is never checked at
-- all (bean qou-orph). Wiring the chain here puts every theorem below under CI.
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique
import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden
import QOU.Transcendental.MathlibExt.AlternatingZetaTwo
import QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary
import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion
import QOU.Transcendental.QCalculus.ComplexRogersDilog
-- Scalar implicit function theorem, and two one-variable transport lemmas
-- (a constant pinned off a single point; an integer branch index pinned by a
-- window). All Mathlib gaps; all sorry-free.
import QOU.Transcendental.MathlibExt.ImplicitScalar
import QOU.Transcendental.MathlibExt.ConstantOffOnePoint
import QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import QOU.Transcendental.MassTheory.BlochGroupComplex
import QOU.Transcendental.MassTheory.QWalkHeatKernel
import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction
import QOU.Core.NonnegSumProd
import QOU.Transcendental.MassTheory.KashaevValueCarrier
import QOU.Transcendental.MassTheory.KashaevCarrierFacts
import QOU.Transcendental.MassTheory.KashaevCarrierBridge
import QOU.Transcendental.MassTheory.HbarDerivativeCarrier
import QOU.Transcendental.MassTheory.LevelWeightSign
import QOU.MassTheory.LevelWeightEnergy
import QOU.MassTheory.MuonLevelRatio
import QOU.MassTheory.MuonLeptonRelation
import QOU.MassTheory.DeuteronConwaySkeinJet
import QOU.MassTheory.LevelWeightOrder
import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
import QOU.Transcendental.MassTheory.ElectronMassChartWeight
import QOU.Transcendental.MassTheory.ElectronRingMassReading
import QOU.Transcendental.MassTheory.RingMassLinkingNumber
import QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand
import QOU.Transcendental.MassTheory.MassComparison
import QOU.Observations.LeptonUniversalityLadder
import QOU.Observations.LeptonChargeClassTrace
import QOU.Observations.LeptonWordsCatMap
import QOU.Observations.LeptonMassAtI
import QOU.Observations.LeptonColouredBurau
import QOU.Observations.LeptonTwoColourTorus
import QOU.Observations.ColouredLadderTwist
import QOU.Observations.VolumeOrderRule
import QOU.Transcendental.MassTheory.KnotConvolutionVolume
import QOU.Transcendental.MassTheory.UniversalityVolumeBlind
import QOU.Observations.BraidNielsenThurston
import QOU.Observations.AxisConvolutionOperator
import QOU.Observations.AxisKashaevReading
import QOU.Observations.MassReadingForced
import QOU.Observations.MesonElectronMassCoincidence
import QOU.StandardModel.EvenLeptonLadderS5Equivariance
import QOU.BringsSurface.EvenLadderEssentialCurves
import QOU.BringsSurface.EvenLadderMonodromyFixedPoints
import QOU.Observations.LeptonLinkLadderReadings
import QOU.Observations.LeptonMassGrowthBound
import QOU.Transcendental.MassTheory.EnergyScaleBridge
import QOU.Observations.EnergyScaleOrientation
import QOU.MassTheory.NucleusBondValence
import QOU.MassTheory.StrandEndMergeCeiling
-- Weierstrass primary-factor estimate ‖1 - E_p(z)‖ ≤ ‖z‖^{p+1}: the Mathlib-gap
-- infrastructure that closes PI-2 of HadamardFactorization.
-- infrastructure that closes PI-2 of QOU.Mathlib.HadamardFactorization.
-- Sorry-free, so it is wired here for CI type-checking (unlike
-- HadamardFactorization itself, which still carries PI-3 / the full theorem).
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
-- Algebraic skeleton of the Dimofte-Garoufalidis 1-loop invariant: the shape
-- identity ζ+ζ'+ζ''=0, the CUSP-NUMBER-FREE degeneracy of the edge rows, the
-- lattice-basis determinant lemmas, and the proof that the per-cusp factor
-- 2^{(c-1)/2} cancels identically.  Sorry-free, so wired here for CI.
import QOU.Transcendental.StandardModel.OneLoopEdgeLattice
import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance
-- Borel-Carathéodory inequality: a one-sided bound on Re f gives a two-sided
-- bound on ‖f‖. A genuine Mathlib v4.24.0 gap and a PI-5 prerequisite for
-- HadamardFactorization. Sorry-free, so wired here for CI.
-- QOU.Mathlib.HadamardFactorization. Sorry-free, so wired here for CI.
import QOU.Transcendental.MathlibExt.BorelCaratheodory
-- Scoping check for the Hadamard chain: phiBProd is a RATIO whose denominator
-- factor vanishes at an explicit point for every b /= 0, so it is not entire and
-- IsEntireOfOrderLE cannot be assumed for it. Sorry-free.
import QOU.Transcendental.QCalculus.HadamardApplicability
-- Littlewood-Richardson coefficients c^nu_{lambda mu} as a count of LR tableaux
-- (decidable; small values by kernel `decide`). Sorry-free.
import MathlibExt.LittlewoodRichardson
-- Faddeev rigidity: the ratio of two FaddeevPhi solutions is ib- and i/b-periodic
-- (the prefactor cancels), and given an entire ratio that extends from the dense
-- complement of the prefactor zeros to everywhere. Collapses the open input
-- `hibinv` (qou-rp5f) into `hratio` (qou-cons). Sorry-free.
import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic
-- The FaddeevPhi class has NO regularity field, so its solution set absorbs any
-- doubly-periodic factor (lattice indicator included). Hence `hratio` (qou-cons)
-- is not derivable from the class — it is a fact about the analytic Phi_b.
import QCalculus.FaddeevSolutionSet
-- The hratio "reduction" is circular: given double periodicity, "ratio entire"
-- and "ratio constant" are the same statement. So qou-cons is not a sub-problem
-- of uniqueUpToScalar — it IS uniqueUpToScalar. Sorry-free.
import QOU.Transcendental.MathlibExt.RigidityReductionScope
-- Per Copilot review: `QOU.MathlibExt.SDPRankEquality` is kept
-- OUT of the top-level umbrella while it still has `sorry`
-- placeholders (rank-nullity Mathlib API + Goldman-Tucker
-- categorical axiom).  Downstream code that needs the full
-- rank-equality chain can import it directly:
--   `import QOU.MathlibExt.SDPRankEquality`
-- This keeps QOU's baseline dependency surface clean for
-- consumers who only need the closed (interior + active-empty)
-- cases via `SDPRealUniqueness`.
import CompactQuantumMetrics.PosSemidefTraceZero
import MathlibExt.PosSemidefDiagZero
import CompactQuantumMetrics.FrobeniusInnerProduct
import QOU.Transcendental.FrobeniusNorm
import QOU.Transcendental.HoefsmitSqrt
import QOU.Transcendental.RpowSqrtHelpers
import QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal
import QOU.Transcendental.BringsSurface.MetallicHierarchyReal
import QOU.Transcendental.BraidKnotOctonion.MarkovZNLegacy
import QOU.Transcendental.MathlibExt.TauRhoHodgePiIdentities
import QOU.Transcendental.BraidKnotOctonion.FigureEightKashaevHabiroReading
import MathlibExt.CauchyBinet
import MathlibExt.RankMinor
import BraidKnotOctonion.BraidedSlide
import MathlibExt.RightDualIsoUnique
import MathlibExt.Ribbon
import MathlibExt.RigidTensorDual
import BraidKnotOctonion.BraidedTensorDual
import BraidKnotOctonion.BraidedQuantumDimension
import MathlibExt.PivotalCategory
import BraidKnotOctonion.TwistedQuantumDimension
import BraidKnotOctonion.SphericalCategory
import MathlibExt.PivotalDuality
import BraidKnotOctonion.SphericalDualDimension
import MathlibExt.PivotalTrace
import MathlibExt.NegligibleMorphisms
import BraidKnotOctonion.PivotalTraceBridge
import BraidKnotOctonion.CategoricalSMatrix
import MathlibExt.GramNondegenerate
import MathlibExt.GroupAlgebraCenter
import MathlibExt.RepresentationCharacter
import HeckeTemperleyLieb.QPlancherel
import HeckeTemperleyLieb.OcneanuChainFactorisation
import BraidKnotOctonion.QPlancherelPartitionInstance
import MathlibExt.MonoidalCalcVar
import TwistedFrobeniusHopf.PairingGaugeFluctuation
import HeckeTemperleyLieb.QGaussianBinomialPascal
import QCalculus.GaussBinomSymm
import MathlibExt.SymmetricGroupPoincare
import CompactQuantumMetrics.DerivationRankNullity
import QOU.Transcendental.MathlibExt.Dolbeault
import BraidKnotOctonion.OctonionDerivations
import QOU.Core.OctonionDerivationsBound
import QOU.Core.OctonionDerivationsUpperBound
import BraidKnotOctonion.OctonionDerivationProperties
import QOU.Core.OctonionSU3RankSix
import QOU.Core.OctonionSU3Stabilizer
import QOU.Core.OctonionSU3BracketClosure
import QOU.Core.OctonionColourActionBaseModule
import QOU.Core.OctonionComplexStructure
import QOU.Core.CalculusDimensionObstruction
import QOU.Core.HeckeGoldmanIwahori
import QOU.Core.HeckeGoldmanIwahoriEquiv
import QOU.BraidsAndKnots.HeckeInfinitePresentationsEquiv
import QOU.Core.IntentHolonomy
import QOU.Core.SelfDualityDegree
import QOU.StandardModel.ColourStabilizerAction
import QOU.StandardModel.FreezeOutMuegerCentre
import QOU.StandardModel.ColourBridge
import QOU.StandardModel.Particles.Words
import QOU.StandardModel.Particles.Composites
import QOU.StandardModel.Particles.Gluon
import QOU.StandardModel.Particles.Graviton
import QOU.StandardModel.ThetaQcdFramingCp
import QOU.StandardModel.ColourSingletFramingPhase
import QOU.StandardModel.HeckeTypeColourExclusion
import QOU.StandardModel.SecondCrossingInvariant
-- Information content of the eightfold-way hypercharge battery: the RH half
-- is entailed by Q (GMN at I3=0 pins Y uniquely, so it discriminates nothing);
-- the LH half is exactly B - L. Reduces the open Y item to one condition.
import QOU.StandardModel.HyperchargeBatteryReduction
-- Lepton number cannot be a Z-grading by smoothing count: the skein relation
-- is inhomogeneous, so imposing the grading annihilates every smoothing and
-- would make L identically 0. Scope-(b); the repair is a FILTRATION
-- (QOU/KnotTheory/Vassiliev), untested. bean qou-kl39
import QOU.StandardModel.LeptonNumberGradingObstruction
-- Stronger: NO function of the unframed knot type reproduces the corpus L
-- table. The unknot is amphichiral, so the nu / nubar rows assign +1 and -1
-- to the SAME knot. The carrier must be chiral, or L must see framing.
import QOU.StandardModel.LeptonNumberCarrierChirality
import QOU.StandardModel.LeptonNumberBraidLevel
import QOU.StandardModel.TwistChargeAnomalyReduction
import QOU.StandardModel.TypeBMuonEquipartitionDischarge
import QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio
import QOU.StandardModel.ColourContentMesonProbe
import QOU.StandardModel.HiggsSelfConjugacyTest
import QOU.StandardModel.HiggsS5EquivarianceTest
import QOU.StandardModel.HiggsSplitLinkBond
-- The p/n same-Y test falsifies only an INJECTIVE writhe->Y map, not every
-- function of the writhe (Y = w^2/4 reproduces both rows). Independence needs
-- the converse pattern: equal writhe, different Y.
import QOU.StandardModel.WritheIndependenceCriterion
-- Chiral-fermion braid words from the chi=-6 torus-knot constraint: T(2,n) is the
-- closure of sigma_1^n. L = sign(writhe) matches all 6 corpus rows; the mirror
-- moves every carrier (discharging the chirality obstruction); and the derived
-- writhe-0 pair (baryon vs gluon unit) shows Y = B - L does not factor through w.
import QOU.StandardModel.ChiralFermionBraidWords
-- The strand-twist hypercharge battery reduces to the single equation T = 3Q:
-- the nucleon check is entailed by charge additivity (and states one condition
-- twice), and the '4 of 10,000 survivors' is 1x2x2x1 multiset counting.
import QOU.StandardModel.TwistBatteryVacuity
-- q-difference operator calculus (missing Mathlib infra for the q-difference D-module
-- program): q-Leibniz product rule (clean), monomial q-chain rule (q→q^m), and the
-- composition obstruction (no naive q-chain rule for non-monomial inner functions).
import QCalculus.QDifferenceOperator
-- q-character algebra e_{q,c} (Birkhoff-matrix building block, W2): q-characters multiply,
-- and the ratio of two with the same multiplier is q-invariant (elliptic) — the reason the
-- connection matrix is theta-valued.
import MathlibExt.QCharacter
-- q-Borel theta kernel t_n = q^{C(n,2)} (W2 ∞-Stokes building block): the RSZ q-Borel
-- transform kernel resolving an integral-slope singularity; recurrence t_{n+1}=q^n·t_n.
import QCalculus.QBorelKernel
-- [2]_q-adic valuation on the Laurent ring ℤ[q^{±1}] (Mathlib-gap fill, qou-4atn):
-- extends QCollatz.qTwoValuation (Polynomial-only) to the Skein module where the
-- q-Collatz fundamental cycle lives; cycle values v(q⁻¹)=0, v(1+q⁻¹)=1.
import MathlibExt.LaurentTwoValuation
-- q-Collatz corroboration (qou-4atn): v_[2] strictly descends at the fundamental
-- cycle (non-attractor 1+q⁻¹ → attractor q⁻¹, v drops 1→0) — a live D∞ descent
-- candidate on every D∞ element checked, given the out-of-cone counterexample.
import QOU.Observations.collatz_vtwo_cycle_descent
import QOU.BraidsAndKnots.HAdicDrinfeld.CasimirData
import QOU.BraidsAndKnots.HAdicDrinfeld.FourStrand
import QOU.BraidsAndKnots.HAdicDrinfeld.Hexagon
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleCategory
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleMonoidal
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleBraiding
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleHexagon
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleAssociator
import QOU.BraidsAndKnots.HAdicDrinfeld.ModulePentagon
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleUnit
import QOU.BraidsAndKnots.HAdicDrinfeld.Pentagon
import QOU.BraidsAndKnots.HAdicDrinfeld.QuasiBialgebra
import QOU.BraidsAndKnots.HAdicDrinfeld.SecondHexagon
import QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA
import QOU.BraidsAndKnots.HAdicDrinfeld.ExpTrunc
import QOU.BraidsAndKnots.HAdicDrinfeld.ExpLogTrunc
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleTwist
import QOU.BraidsAndKnots.HAdicDrinfeld.TowerBase
import QOU.BraidsAndKnots.HAdicDrinfeld.HeckeRigidity
import QOU.BraidsAndKnots.HAdicDrinfeld.DrinfeldKohnoThree
import QOU.BraidsAndKnots.HeckeAlgebra
-- `WedderburnConstruction` builds the block-diagonal embedding that
-- `QOU/HeckeAlgebra/Wedderburn.lean` had left `opaque`.  On the natural index
-- `Sigma lam, Fin (f^lam) x Fin (f^lam)` the assembly is an ordinary def and is
-- injective, with footprint [propext, Classical.choice, Quot.sound].  Only
-- landing in `Fin (n!)` needs the RSK identity, which is isolated there as the
-- explicit hypothesis `RSKDimIdentity` (bean qou-usol).  The `opaque` it
-- replaced was deleted on 2026-09-05 (bean qou-kp2z); nothing had consumed it.
import HeckeTemperleyLieb.WedderburnConstruction
-- `WedderburnTrace` compares the two traces on that embedding: the regular one
-- weights each block by `f^lam` (`blockDiagonal_trace`), the Markov one by
-- `y_lam(q_0)`, and the difference is entirely in the coefficients.  Sharp: they
-- agree on every decomposition only if the coefficients agree (bean qou-kp2z).
import QOU.BraidsAndKnots.WedderburnTrace
-- `WedderburnUnconditional` discharges the RSK hypothesis outright from
-- `QOU.Mathlib.rskBurnsideHolds` (Schensted, axiom-clean), so
-- `wedderburnEmbedTotal` is injective with no axiom and no hypothesis at all.
-- It does NOT reclaim the name `wedderburnEmbed`: the bridge probe guards that
-- no reference to the retired opaque survives (bean qou-yos9).
import BraidKnotOctonion.WedderburnUnconditional
-- `SeminormalDimSmall` computes f^lam at named partitions via the hook-length
-- formula -- (2,1) and (2,2) are 2, (1,1) is 1 -- which is what lets the
-- WedderburnTrace results be instantiated at (2,1) rather than left conditional
-- on a classical value the corpus had not written down (bean qou-v7ms).
import QOU.BraidsAndKnots.SeminormalDimSmall
import QOU.BraidsAndKnots.ShapedTetrahedraScAndNonAbelianStokes
import QOU.Core.Glossary
import QOU.Transcendental.BraidsAndKnots.QSubstrateSqrt
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import QOU.Transcendental.BraidsAndKnots.BlockResidues
import QOU.Transcendental.BraidsAndKnots.MobiusEnergyClassicalLimit
import QOU.Transcendental.BraidsAndKnots.NonSelfIntersectionDivergence
import QOU.Transcendental.BraidsAndKnots.NonSelfIntersection
import QOU.Transcendental.BraidsAndKnots.HiggsCategoricalMassFormulaReal
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Assoc
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon
import QOU.BraidsAndKnots.Drinfeld.Category
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.HAdicComparison
import QOU.BraidsAndKnots.Drinfeld.Admissible
import QOU.BraidsAndKnots.Drinfeld.Kron
import QOU.BraidsAndKnots.Drinfeld.Legs
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.Casimir
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Natural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.Reindex
import QOU.BraidsAndKnots.Drinfeld.LegBlocks
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.BraidsAndKnots.Drinfeld.DualsAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Transport
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Whisker
import QOU.Transcendental.BraidsAndKnots.Flat2D
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.BraidsAndKnots.FuchsianFormal
import QOU.Transcendental.BraidsAndKnots.FuchsianParam
import QOU.Transcendental.BraidsAndKnots.GLnKZ
import QOU.BraidsAndKnots.GLnResidues
import QOU.Transcendental.BraidsAndKnots.KZ4
import QOU.BraidsAndKnots.KZResidues
import QOU.BraidsAndKnots.BlockResiduesAlgebra
import QOU.BraidsAndKnots.GLnKZAlgebra
import QOU.Transcendental.BraidsAndKnots.KZComplex
import QOU.Transcendental.BraidsAndKnots.KZCorner
import QOU.Transcendental.BraidsAndKnots.KZEdge
import QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator
import QOU.Transcendental.BraidsAndKnots.KZFunctorial
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy
import QOU.Transcendental.BraidsAndKnots.KZHexagon
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZIntertwine
import QOU.Transcendental.BraidsAndKnots.KZPentagon
import QOU.BraidsAndKnots.KZShiftFormal
import QOU.Transcendental.BraidsAndKnots.KZShift
import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget
import QOU.BraidsAndKnots.RationalAssociator.KZTowerLowLevels
import QOU.BraidsAndKnots.NonResonantInt
import QOU.Transcendental.BraidsAndKnots.SmallHbar
import QOU.BraidsAndKnots.ZigZagAlgebra
import QOU.Transcendental.BraidsAndKnots.ZigZag
import BraidKnotOctonion.CuspShapeBarParity
import BraidKnotOctonion.FigureEightDeformedMeridianWinding
import BraidKnotOctonion.RademacherReversible
import ToricConicOpt.M004AngleStructure
import ToricConicOpt.L6a4AngleStructure
import QOU.BraidsAndKnots.FigureEightSelfDuality
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeLiterature
import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand
import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand
import QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit
import QOU.Transcendental.BraidKnotOctonion.QBinomialHornSplit
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant
import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut
import QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive
import QOU.Transcendental.MassTheory.Fig8PeriodConjecture
import QOU.Transcendental.MassTheory.Fig8Shadow
import QOU.Transcendental.MassTheory.Fig8SmallStatements
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.Fig8RamakrishnanRigidity
import QOU.Transcendental.MassTheory.KnotRateRelations
import QOU.Transcendental.MassTheory.Fig8TowerCuts
import QOU.Transcendental.MassTheory.Fig8MotivicPeriodMap
import QOU.Transcendental.MassTheory.Li2ZetaSixSeries
import BraidKnotOctonion.NeumannZagierParity
import BraidKnotOctonion.MortonFranksWilliams
import BraidKnotOctonion.HomflySkeinReference
import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient
import QOU.BraidsAndKnots.PerNeutronLadder
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumeBridge
import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumePositive
import CompactQuantumMetrics.Bicommutant
import HeckeTemperleyLieb.BraidGroup
import BraidKnotOctonion.PLPolygonalLink
import BraidKnotOctonion.PLAffineEquivariance
import BraidKnotOctonion.PLVertexSlide
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import BraidKnotOctonion.PLListPolygon
import QOU.Transcendental.BraidKnotOctonion.PLStability
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import BraidKnotOctonion.PLSubdivide
import BraidKnotOctonion.PLC1Estimates
import BraidKnotOctonion.PLInscribed
import QOU.Transcendental.BraidKnotOctonion.PLParamSample
import QOU.Transcendental.BraidKnotOctonion.PLParamBiLip
import QOU.Transcendental.BraidKnotOctonion.PLSampleGeom
import QOU.Transcendental.BraidKnotOctonion.PLSampleBuild
import QOU.Transcendental.BraidKnotOctonion.PLC1Uniform
import QOU.Transcendental.BraidKnotOctonion.PLReachAll
import QOU.Transcendental.BraidKnotOctonion.PLC1Bridge
import QOU.Transcendental.BraidKnotOctonion.PLMoiseGap
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPrismPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly
import QOU.Transcendental.BraidKnotOctonion.PLGenericSlide
import QOU.Transcendental.BraidKnotOctonion.PLRegularProjection
import QOU.Transcendental.BraidKnotOctonion.PLHomeo
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import BraidKnotOctonion.PLTriangulation
import QOU.Transcendental.BraidKnotOctonion.PLLipschitz
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import QOU.Transcendental.BraidKnotOctonion.PLScaling
import QOU.Transcendental.BraidKnotOctonion.PLMoiseAssembly
import BraidKnotOctonion.PLSlice
import QOU.Transcendental.BraidKnotOctonion.PLTies
import QOU.Transcendental.BraidKnotOctonion.PLConical
import QOU.Transcendental.BraidKnotOctonion.PLDoublePoint
import QOU.Transcendental.BraidKnotOctonion.PLDropStraight
import BraidKnotOctonion.PLCone
import BraidKnotOctonion.PLDerived
import BraidKnotOctonion.PLConeMap
import BraidKnotOctonion.PLBarycentric
import BraidKnotOctonion.PLRegularNbhd
import BraidKnotOctonion.PLStar
import BraidKnotOctonion.PLBall
import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Transcendental.BraidKnotOctonion.FiveTwoAngleSum
import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeChord
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FigureEightTriangulation
import BraidKnotOctonion.AngleStructureUniqueness
import QOU.Transcendental.BraidKnotOctonion.AngleStructureUniquenessTetVol
import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.BraidKnotOctonion.KummerDilogHalf
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import BraidKnotOctonion.SymmetricOptimum
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint
import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.KashaevAsymptotic
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Core.TwistFillingNZAlgebra
import QOU.Core.FillingContraction
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax
import QOU.Transcendental.BraidKnotOctonion.KashaevFactorSigns
import QOU.Transcendental.BraidKnotOctonion.KashaevRotationReading
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle
import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum
import BraidKnotOctonion.KashaevWindowIndex
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowAssembly
import QOU.Transcendental.BraidKnotOctonion.KashaevSaddleWindow
import QOU.Transcendental.BraidKnotOctonion.KashaevBeyondWindow
import QOU.Transcendental.BraidKnotOctonion.KashaevFullSum
import QOU.Transcendental.BraidKnotOctonion.KashaevAsymptoticBounds
import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLowerRate
import QOU.BraidsAndKnots.KnotTheory
import QOU.BraidsAndKnots.Brunnian
import QOU.BraidsAndKnots.KnotRegistry
import QOU.MassTheory.MassDerivation
import QOU.MassTheory.FeynmanHistoryVsSpectralCollapse
import QOU.Transcendental.MassTheory.MassDerivationReal
import QOU.MassTheory.LinkingWeightWedderburn
-- Also brings QOU.Mass.ChainTraceFactor under the umbrella; nothing had
-- imported it, so it was invisible to blueprint/doc-gen import walks.
import QOU.MassTheory.BondFactorClassicalFloor
import QOU.MassTheory.TwoRowTwoColumnCollision
import QOU.MassTheory.TwoTermTowerCounts
import QOU.MassTheory.TraceConventionGate
import QOU.MassTheory.NeutronProtonEMSign
import QOU.MassTheory.PhotonClaspChargeForm
import QOU.MassTheory.BarParityExclusion
import QOU.MassTheory.SU4SupermultipletGate
import QOU.MassTheory.BodyOrderCumulant
import QOU.MassTheory.CrossingCountAffine
import QOU.MassTheory.CoulombFromCrossingCounts
import QOU.MassTheory.BondChargeRule
import QOU.MassTheory.BondArcTheorems
import QOU.MassTheory.PairIsospinAssignment
import QOU.MassTheory.ReebPnMagnitude
import QOU.MassTheory.ReebLinkingCWF
import QOU.Transcendental.MassTheory.ReebLinkingCWFReal
import QOU.MassTheory.SaturationRhoCap
import QOU.MassTheory.IsospinMirrorInvariance
import QOU.MassTheory.B4CumulantBarEven
import QOU.MassTheory.ConjugationParitySplit
import QOU.MassTheory.ConjugationSymmetricDeltaExcluded
import QOU.MassTheory.PinchedOctahedronDegenerate
import QOU.MassTheory.BindingResidualAmplification
import QOU.MassTheory.FrameAmbiguitySecondOrder
import BraidKnotOctonion.MilnorWeightParityConvergence
import BraidKnotOctonion.MilnorMagnusCoefficient
import QOU.MassTheory.Mu3BaselineFragility
import QOU.MassTheory.A3PrecisionOrderSeparation
import QOU.MassTheory.A4PrecisionOrderSeparation
import QOU.MassTheory.A3UnitsConsistency
import QOU.MassTheory.BindingWeightMarkovPinning
import QOU.MassTheory.CKnotNonUniversal
import QOU.MassTheory.MixedMultibondMuBarIntegrality
import QOU.MassTheory.BindingRecurrenceSpectral
import QOU.MassTheory.BindingClassicalKernel
import QOU.MassTheory.BindingInteriorMaxObstruction
import QOU.MassTheory.GroupoidTerminalDichotomy
import QOU.MassTheory.Lever1Depth2Exclusion
import QOU.MassTheory.Lever1TauClosedForm
import HeckeTemperleyLieb.HeckeTauAssignmentTower
import HeckeTemperleyLieb.CoxeterCommutingTransversal
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle
import QOU.MassTheory.BindingTauAnchorClosure
import QCalculus.QDifferenceConfluentObstruction
import QOU.MassTheory.KeystoneBridgeC1Binding
import QOU.MassTheory.ThetaSlopeArithmetic
import QOU.MassTheory.DoorVParityNoIdentity
import QOU.MassTheory.ColorCubicPowerSums
import QOU.MassTheory.TauQuantumIntegerForm
import QOU.MassTheory.ColorSpectralCubicGeometry
-- W1 route-1 candidate base operator for the q-difference prolongation D_q: the
-- q-shift/Jackson q-derivative introduces the quantum integer [n]_q (vs classical n,
-- q-free per ColorCubicPowerSums) and degenerates to d/dz at q→1. Candidate operator
-- only — no jet-tower lift, no C1 identification (beaned qou-d8de/xufp/ailp).
import QOU.MassTheory.QDiffProlongationBaseOperator
-- W1 structural handle: the color spectral cubic is a q-integer curve —
-- C_z(X) = [1]_z X³ + [2]_z X² + [3]_z X + [4]_z (coefficients = quantum integers),
-- the reason the base q-shift acts naturally on Σ. Computed from Σ, independent of C1.
import HeckeTemperleyLieb.ColorCurveQIntegerForm
-- W1 q-partials of the color cubic + the branch-selection defect: on Σ,
-- Δ_q^z C(X,z) = C(qz,X) — the precise obstruction (X leaves Σ under z↦qz; the
-- correction to a root of C_{qz} is the branch datum D_q must choose).
import QOU.MassTheory.ColorCurveQPartials
-- W1 sheet structure: Vieta reconstruction (three sheets ↔ q-integer coefficients) and
-- the defect = product of gaps to the shifted sheets, framing branch selection as
-- breaking the S₃ sheet symmetry. The single-valued choice is the monodromy wall.
import QOU.MassTheory.ColorCurveSheets
-- W1: no single-valued algebraic branch — an irreducible cubic over the function field has
-- no root there (the permanent consequence of the witness's S₃ cover monodromy).
import QOU.MassTheory.ColorCubicNoBranch
-- Offset question (bean qou-vhv6): the colour-cubic discriminant is degree-6 (6 saddle
-- points), palindromic (q↔q⁻¹), strictly positive on ℝ (no real saddle — SOS certificate).
import QOU.MassTheory.ColorCubicDiscriminantPositive
-- Offset angle: the k-th Lagrange resolvent is an eigenvector of the C₅/S₃ cyclic shift
-- with eigenvalue ζ⁻ᵏ — the offset angle is the stabilizer root of unity.
import QOU.MassTheory.LagrangeResolventCyclicEigenvalue
-- Offset magnitude: under the q-integer-curve shift z↦qz the saddle z*↦z*/q, so the offset
-- is −ℏ_q·z*, magnitude |z*|·ℏ_q (ℏ_q=1−q⁻¹, radial; vanishes at q=1).
import QOU.MassTheory.SaddleQShiftOffset
import QOU.MassTheory.SaddleOffsetZeroCut
-- W2: C1 module local exponents at 0 — char poly t²+(q−1)t+(q−1) (= t²−tr·t+det of the
-- companion [[0,1],[1−q,1−q]]), exponent-discriminant (q−1)(q−5). Birkhoff 0-side.
import QOU.MassTheory.C1ModuleExponents
-- W2 ∞: q-Gevrey growth of the C1 formal solution at ∞ — deg_q(c_n) = ∑_{m<n}(2m+1) = n²
-- (coefficients grow like q^{n²}), the divergence that forces Stokes summation.
import QOU.MassTheory.C1FormalSolutionGrowth
-- Tube ↔ spectral coordinate bridge: certifies the color-tube-cubic block's
-- prose substitution X = c + z and derives its three Vieta rows from the
-- (q-free) spectral symmetric data. Sorry-free, generic CommRing.
import QOU.MassTheory.ColorTubeSpectralBridge
import HeckeTemperleyLieb.HeckeStokesEigenvalues
import QOU.MassTheory.NaStokesKeystone
import QOU.MassTheory.BindingHyperbolicRecurrence
import QOU.MassTheory.BindingQBesselKernel
import QOU.MassTheory.BindingJacobiAngerBridge
import MathlibExt.BindingQHermiteOscillator
import QOU.MassTheory.BindingEigenfunctionTwoTier
import QOU.MassTheory.QWeberInterpolation
import QOU.MassTheory.PaddedShapeLevelRational
import HeckeTemperleyLieb.QPlancherelSubNormalization
import QOU.MassTheory.AdditiveCorrectionConfinement
import QOU.MassTheory.QBetaProxyHReduction
import QCalculus.RogersSzegoInhabited
import QOU.MassTheory.SelectionRuleQuantumIntegerForm
import QOU.MassTheory.JetFiltrationExtensive
import QOU.MassTheory.SWPeriodSuperExponential
import BraidKnotOctonion.SumSYTEqInvolution
import HeckeTemperleyLieb.YoungLatticeUpOperator
import BraidKnotOctonion.SkewSYTMaxCorner
import BraidKnotOctonion.SkewSYTBranchingBijection
import BraidKnotOctonion.SkewBranchingSum
import BraidKnotOctonion.SkewBranchingTwoOne
import QOU.MassTheory.WStdSuperExponential
import QOU.Transcendental.MassTheory.WStdSuperExponentialReal
import HeckeTemperleyLieb.YoungLatticeExchange
import BraidKnotOctonion.YoungLatticeCornerCount
import QOU.MassTheory.LinearChainBondCount
import QOU.MassTheory.WedderburnMassFormulaCoefficients
import BraidKnotOctonion.MilnorSignRepObstruction
import BraidKnotOctonion.MilnorIndeterminacyGate
import QOU.MassTheory.BondChannelClassSelection
-- GAP-A-3 level-selection: §3b conjecture class for the super-exponential tower
-- growth (verified k≤10, faithful proof = Mathlib-gap) + the proved downstream
-- conditional theorem that logarithmic k(A) follows (k∝A / k∝bond-count excluded).
import QOU.MassTheory.LevelSelectionLogarithmic
-- 3D-realizability cap on max-contact coordination: a pairwise-equidistant family
-- has at most finrank members, so the complete contact graph K_A is realizable in
-- ℝ³ only for A ≤ 4. Replaces the EMPIRICAL premise ("saturation is observed")
-- that CoordinationSaturation's complete-graph exclusion rested on.
import QOU.MassTheory.EquidistantCoordinationCap
import QOU.MassTheory.StrandLayoutForcesChain
import QOU.MassTheory.TransportedPairBond
import QOU.MassTheory.BlockRelabelConjugation
import QOU.Observations.Calculations
import QOU.MassTheory.HadronicMass
import QOU.Transcendental.MassTheory.HadronicMassData
import QOU.MassTheory.AtomicMass
import QOU.Core.QuantumObservableUniverse
import QOU.Core.DilogPentagonAssociator
import QOU.Core.NoClosedCausalChains
import QOU.Core.HiggsVacuumResidual
import QOU.Core.NSymHostStructure
import QOU.Core.NSymSlotDerivation
import QOU.Core.NSymTraceAlgebra
import QOU.Core.QAnalysis
import QOU.Core.QBetaEnergyDictionary
import QOU.Core.QIntegralTransforms
import QOU.Core.QPochhammerHornSplit
import QOU.Core.HornAlgebraicRepack
import HeckeTemperleyLieb.QSchurWeyl
import HeckeTemperleyLieb.BurnsideSpan
import HeckeTemperleyLieb.PiBlockSeparation
import BraidKnotOctonion.HeckeProductSurjective
import BraidKnotOctonion.HeckeWedderburnGeneral
import BraidKnotOctonion.OcneanuMarkovTraceEveryZ
-- qou-alds: Ocneanu weights coherent on the whole Young graph (C_q = 0); level-n trace binding.
import QOU.MassTheory.OcneanuCoherentTower
import QOU.MassTheory.OcneanuCoherentTowerBounds
import QOU.Transcendental.MassTheory.OcneanuCoherentTowerReal
import BraidKnotOctonion.OcneanuTraceFaithful
import BraidKnotOctonion.SpinSectorMeasure
import BraidKnotOctonion.HeckeSemisimpleGeneral
import BraidKnotOctonion.HeckeSemisimpleReal
import HeckeTemperleyLieb.HeckeCarrierEquiv
import BraidKnotOctonion.HeckeCarrierSemisimple
import QOU.Transcendental.BraidKnotOctonion.HeckeCarrierSemisimpleReal
import HeckeTemperleyLieb.GenericParameter
import HeckeTemperleyLieb.GenericParameterReal
import BraidKnotOctonion.HeckeWedderburnDataGeneral
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import BraidKnotOctonion.HeckeCrossing
import BraidKnotOctonion.SkeinDatum
import BraidKnotOctonion.MarkovClosure
import BraidKnotOctonion.BraidedClosure
import BraidKnotOctonion.OS.Syntax
import BraidKnotOctonion.OS.Category
import BraidKnotOctonion.OS.Monoidal
import BraidKnotOctonion.OS.Datum
import BraidKnotOctonion.OS.Interpret
import BraidKnotOctonion.OS.Universal
import BraidKnotOctonion.OS.NonVacuity
import BraidKnotOctonion.OS.Unique
import BraidKnotOctonion.Model.GLnRMatrix
import BraidKnotOctonion.Model.GLnTrace
import BraidKnotOctonion.Model.GLnCrossCheck
import BraidKnotOctonion.Model.GLnDatum
import BraidKnotOctonion.Model.GLnLift
import BraidKnotOctonion.Model.GLnClosure
import BraidKnotOctonion.Model.GLnClosureLift
import BraidKnotOctonion.Model.GLnFaithful
import BraidKnotOctonion.Model.GLnOSFaithful
import HeckeTemperleyLieb.HeckeCoset
import HeckeTemperleyLieb.HeckeDim3
import HeckeTemperleyLieb.HeckeDim3Dim
import HeckeTemperleyLieb.HeckeDim3Indep
import HeckeTemperleyLieb.HeckeInclusion
import HeckeTemperleyLieb.HeckeMarkov3
import HeckeTemperleyLieb.HeckeWedderburn3
import HeckeTemperleyLieb.HoefsmitRep
import HeckeTemperleyLieb.SeminormalParamAnchorReal
import HeckeTemperleyLieb.HoefsmitRepGeneral
import HeckeTemperleyLieb.QJucysMurphy
import HeckeTemperleyLieb.ContentCasimir
import HeckeTemperleyLieb.QJucysMurphyEigen
import HeckeTemperleyLieb.MurphyProductTwist
import HeckeTemperleyLieb.QHeatKernelRate
import HeckeTemperleyLieb.QHeatKernelModeSet
import HeckeTemperleyLieb.QHeatKernelRecursion
import BraidKnotOctonion.SeminormalContentCasimir
import BraidKnotOctonion.QSchurMoves
import BraidKnotOctonion.QSchurUpperBound
import BraidKnotOctonion.QSchurDividedPower
import BraidKnotOctonion.QSchurWeightIdempotent
import BraidKnotOctonion.QSchurFreeBasis
import HeckeTemperleyLieb.AxialDistanceBound
import HeckeTemperleyLieb.MatRepEquiv
import HeckeTemperleyLieb.SeminormalInequivalence
import HeckeTemperleyLieb.OffDiagNonvanishing
import BraidKnotOctonion.SeminormalRangeTop
import HeckeTemperleyLieb.Irreducibility
import HeckeTemperleyLieb.SytAdmissible
-- Umbrella gap found by the sibling PR #5282 (`claude/hoefsmit-finish-2026-08-18`):
-- the general-lambda tree sat OUTSIDE the umbrella's import closure, so nothing
-- type-checked it here.  HoefsmitRepGeneral pulls SeminormalRep -> TableauCells ->
-- SeminormalParam transitively; these three are not in that cone and need naming.
import HeckeTemperleyLieb.Orbit3Braid
import HeckeTemperleyLieb.Orbit6Braid
import HeckeTemperleyLieb.HeckeWedderburnData3
import HeckeTemperleyLieb.YoungTableaux
import QOU.Core.VirtualProjection
import QOU.Core.QDifferentialGeometry
import QOU.LiftingDescent.QuantumCharClassCocycle
import QOU.LiftingDescent.QuantumCharacteristicClassDisplay
import QOU.Confinement.HadronDisplay
import QOU.Confinement.AtomKnot
import QOU.Confinement.AtomicityRankOneOrderSeparation
import QOU.Confinement.AtomicityFromSelfDuality
import QOU.Confinement.AtomicityLieRank
import QOU.Confinement.AtomicityGroupRank
import QOU.Confinement.AtomicityRankOneToSingleObject
import QOU.Confinement.AtomicitySelfDualToSymplectic
import QOU.Confinement.AtomicitySelfDualChain
import QOU.Confinement.AtomicityLieChain
import QOU.Confinement.AtomicityFormInvariance
import QOU.BraidsAndKnots.WignerSU4FromSpinIsospin
import QOU.Confinement.WeakIsospinT3Grading
import QOU.Core.Elaboration
import QOU.StandardModel.PathIntegrals
import QOU.MassTheory.MobiusEnergy
import QOU.LiftingDescent.DescendedLevelZeroTelescope
import QOU.LiftingDescent.DescentByNaturality
import QOU.LiftingDescent.RegularDimension
import QOU.LiftingDescent.Torsion
import QOU.BringsSurface.BringsSurfaceRoot
import BraidKnotOctonion.OctonionInvariantObstruction
import BraidKnotOctonion.ColourComplexStructure
import BraidKnotOctonion.PentagonTwistAssociator
import BraidKnotOctonion.OctonionCocycle
import BraidKnotOctonion.RamificationParityMonodromy
import BraidKnotOctonion.CategoricalLagrangianDMCubic
import BraidKnotOctonion.HeckeMapFaceSize
import BraidKnotOctonion.S5CharactersOnBringDeformations
import BraidKnotOctonion.WignerTargetEquivariance
import BraidKnotOctonion.BringConeLinkEulerNumber
import QOU.BringsSurface.BringCone
import QOU.BringsSurface.BringConeIcosahedral
import QOU.BringsSurface.QuaternionConjugationOrientation
import QOU.BringsSurface.BringConeTwoIAction
import QOU.BringsSurface.BringConeGauge
import QOU.BringsSurface.BringConeSplitChirality
import QOU.BringsSurface.BringLatticeSpan
import QOU.BringsSurface.BringLatticeSpanFiniteQuotient
import QOU.StandardModel.Gen1QuarkRays
import QOU.StandardModel.QuaternionicElectroweak
import QOU.MassTheory.ArchimedeanUniverse
import QOU.LiftingDescent.PAdicQuantumGroups
import QOU.Transcendental.FluidDynamics.GaugeFieldFluidDynamics
import QOU.InformationTheory.InformationTheoryRoot
-- Sorry-free P-vs-NP information-theoretic bricks.  The counting/decision
-- carrier `QouPNeqNp` is itself sorry-free and axiom-free: its open content
-- is the `faithful` class field, and **no instance is provided**, so every
-- downstream use carries `[QouPNeqNp …]` visibly in its signature.
import QOU.InformationTheory.SurrealBudgetGrade
import QOU.InformationTheory.CountingDecisionBarrier
import HeckeTemperleyLieb.GCTMultiplicityObstruction
import QOU.InformationTheory.MagnitudeAxisBoundary
import QOU.InformationTheory.CountingModuliGrade
import QOU.InformationTheory.QouPNeqNp
import QOU.InformationTheory.SkeinSurrealGrade
import QOU.InformationTheory.PolyGrowthAlgebra
import QOU.InformationTheory.MagnitudeTraceCommutator
import QOU.InformationTheory.CocenterTraceFactor
import QOU.InformationTheory.OuterDerivationResidue
import QOU.InformationTheory.WeylCentre
import QOU.InformationTheory.HochschildH1
import QOU.InformationTheory.BlockRigidity
import QOU.InformationTheory.WordEvalCost
import QOU.InformationTheory.JonesTractableOrders
import QOU.InformationTheory.SkeinGradeConnective
import QOU.InformationTheory.SkeinShadowConjInvariance
import QOU.InformationTheory.PNeqNpWallUnification
import HeckeTemperleyLieb.GCTSchurMultiplicity
import QOU.InformationTheory.GCTPerRankObstruction
import QOU.Core.LightningPath
import QOU.BraidsAndKnots.RepresentationTheory
import QOU.Core.GradedFrobeniusHopf
import QOU.Confinement.ChannelSeparation
import QOU.MassTheory.Archimedean
import QOU.Transcendental.MathlibExt.DilogReflection
import QOU.Transcendental.MassTheory.CatalanClausenBridge
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MassTheory.IdealTetrahedronShapeBridge
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum
import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity
import QOU.Transcendental.BraidKnotOctonion.BlochWignerNonneg
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure
import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion
import QOU.Transcendental.MassTheory.HyperbolicQuotient
import QOU.Transcendental.MassTheory.HyperbolicMobiusAction
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume
import QOU.Transcendental.MassTheory.KnotComplementVolume
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.KnotComplementPoincare
import QOU.MassTheory.HopfLinkComplexVolume
import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini
import QOU.Transcendental.MassTheory.IdealTetrahedronRegion
import QOU.Transcendental.MassTheory.OrthoschemePolarReduction
import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral
import QOU.Transcendental.MassTheory.OrthoschemeWedgePair
import QOU.Transcendental.MassTheory.OrthoschemeRotation
import QOU.Transcendental.MassTheory.OrthoschemeLambdaSum
import QOU.Transcendental.MassTheory.OrthoschemeTiling
import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit
import QOU.Transcendental.MassTheory.DilogPartBBranchPhase
import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum
import QOU.Transcendental.MassTheory.DilogPartBEulerTail
import QOU.Transcendental.MathlibExt.DilogPartBIteratedLimit
import QOU.Transcendental.MathlibExt.DilogPartBBoundarySeed
import QOU.Transcendental.MathlibExt.DilogPartBWP1Capstone
import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation
import QOU.Transcendental.QCalculus.DilogPartBFaddeevScaling
import QOU.Transcendental.MassTheory.DilogPartBJointAssembly
import QOU.Transcendental.MassTheory.DilogPartBBorelCantelli
import QOU.Transcendental.MassTheory.DilogPartBWindowMeasure
import QOU.Transcendental.MassTheory.DilogPartBAEAssembly
import QOU.Transcendental.MassTheory.DilogPartBAEFinal
import QOU.Transcendental.MassTheory.DilogNaStokesOrdering
import QOU.Confinement.Interactions
import QOU.Confinement.Encounter
import QOU.BraidsAndKnots.BraidKnot
-- The Specht irreducibility chain. Historically kept OUT of the umbrella
-- because `SpechtIrreducible` carried an honest `sorry`; it no longer does
-- (`specht_form_nondegenerate` and `specht_isSimple` are both proved), so it
-- belongs in the build closure where CI can see it. Its own imports
-- (`SpechtStandardBasisCore`) still carry the Garnir straightening stub —
-- that is pre-existing and now visible in the package build rather than
-- hidden outside it.
import QOU.BraidsAndKnots.MesonFusionIndexSelection
import QOU.BraidsAndKnots.ElectronWordCandidates
import QOU.BraidsAndKnots.WeakVertexElectronFactor
import QOU.Nuclear.WeakVertexTwoTerm
import QOU.Nuclear.ReebTensorSpinOrbitReading
import QOU.Nuclear.OtsukaMonopoleTensor
import QOU.BraidsAndKnots.ElectronPositronWrithe
import QOU.BraidsAndKnots.ElectronLevelWord
import QOU.BraidsAndKnots.BraidWordOnShellAndMagicReadout
import QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats
import QOU.BraidsAndKnots.LongestWordNotTwoPhoton
import QOU.BraidsAndKnots.LongestWordNotTwoPhotonHecke
import HeckeTemperleyLieb.SpechtBaseChange
import HeckeTemperleyLieb.SpechtIrreducible
import BraidKnotOctonion.GBRewriteDifferential
import HeckeTemperleyLieb.SpechtCrossDominance
import HeckeTemperleyLieb.SpechtCrossKappa
-- Absolute irreducibility (W2 of the Wedderburn epic): the commutant of every
-- simple `k[S_n]`-module is the base field. Sorry-free, so it belongs in the
-- build closure. Pulls `SpechtClassification` in transitively.
import HeckeTemperleyLieb.SpechtAbsolutelyIrreducible
-- W1+W3 brick 1: the Schur diagonal `dim Hom_G(S^μ, S^μ) = 1`, i.e. the Specht
-- characters are orthonormal over ℚ and not merely orthogonal.
import HeckeTemperleyLieb.SpechtSchurDiagonal
-- W1+W3 brick 3: `Hom_G(k[G], V) ≃ V` — the multiplicity of an irreducible in the
-- regular representation is its dimension. General; no S_n, no Specht modules.
import MathlibExt.RegularHom
-- The ofModule/asModule round-trip (bean qou-ltzf): a k[G]-module viewed as a
-- representation and back is itself, k[G]-linearly; simplicity transfers.
import MathlibExt.OfModuleAsModule
-- W1+W3 brick 4a: the two sides of the Wedderburn dimension count.
import HeckeTemperleyLieb.SpechtBlockDimension
-- W1+W3 brick 4b: the multiplicity of S^μ in the regular representation is dim S^μ.
import HeckeTemperleyLieb.SpechtRegularMultiplicity
-- W1+W3 brick 4c: the Specht action map is injective, giving n! <= sum (dim S^mu)^2.
import HeckeTemperleyLieb.SpechtActionInjective
-- W1+W3 brick 5: the whole split follows from one number, and that number is the
-- combinatorial RSK identity sum_mu (#SYT mu)^2 = n!.
import HeckeTemperleyLieb.SpechtWedderburnCriterion
-- W1+W3 brick 6: the split UNCONDITIONALLY for n <= 12, via the corpus's own
-- decide-verified RSK/Burnside count. No RSK correspondence, no axiom.
import BraidKnotOctonion.SpechtWedderburnLe12
import BraidKnotOctonion.SpechtWedderburnGeneral
import BraidKnotOctonion.CentralC2Transport
import BraidKnotOctonion.SpechtCentralC2Scalar
import BraidKnotOctonion.SnIsotypicSpechtSplitInstance
import QOU.BraidsAndKnots.WedderburnUnconditional
import HeckeTemperleyLieb.ExplicitCentralIdempotentHecke
import BraidKnotOctonion.HeckeWedderburnAnyChar
import BraidKnotOctonion.ExplicitCentralIdempotentGeneral
import BraidKnotOctonion.CentralIdempotentInvolution
import BraidKnotOctonion.CentralIdempotentSignTwist
import BraidKnotOctonion.CentralIdempotentLaurent
import BraidKnotOctonion.ContentSqSumBridge
import BraidKnotOctonion.PlancherelSnDataGeneral
import BraidKnotOctonion.KeystoneDefectGeneral
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Confinement.FlavorDressing
import QOU.MassTheory.ArchimedeanMassFormula
import QOU.Observations.CODATAChain
import QOU.Transcendental.Observations.CODATAChainReal
import QOU.Core.ClassicalLimitObstruction
import QOU.StandardModel.FeynmanPathIntegrals
import QOU.Core.MathConstants
import QOU.StandardModel.PhotonThreading
import QOU.InformationTheory.QBirchSwinnertonDyer
import QOU.InformationTheory.QGeometricLanglands
-- The four §3b conjecture-class carriers for the `conj:q-gl-*` blocks.
-- They sat outside the import graph, so `lake build` never compiled them:
-- nothing verified that the open conjectures the paper cites even
-- elaborate. They could not be added before PR #4886 renamed the
-- aggregate's four same-named theorems — importing both was a hard
-- `already declared`.
import QOU.InformationTheory.q_gl_fiber_functor
import HeckeTemperleyLieb.q_oper_hecke
import BraidKnotOctonion.q_gl_kummer_filtration
import QOU.InformationTheory.q_gl_classical_limit
import QOU.Nuclear.ProtonBorromeanAssembly
import QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice
import QOU.Observations.AppendixSurreals
import QOU.Core.AlgebraicSubstrate
import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence
import QOU.LiftingDescent.LiftingDescentRoot
import QOU.LiftingDescent.HomologicalCondensation
import QOU.LiftingDescent.BBStratification
import QOU.BringsSurface.MotivesArchimedean
import QOU.Transcendental.MassTheory.MassEndomorphism
import MathlibExt.PhiQPiece
import QOU.Transcendental.BraidKnotOctonion.Kashaev
import QOU.BraidsAndKnots.PhiQJSJ
import CompactQuantumMetrics.AlgebraicGnsEmbedding
import QOU.Observations.InhomogeneousLeptonLoopResolvent
import QOU.Transcendental.QCltNonCommutative
import QOU.Observations.QCltMarkovSecondMoment
import QOU.Observations.QCltMarkovFourthMoment
import QOU.Observations.TraceLocalityMeetsGsNonLocality
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct
import MathlibExt.GaussianWindowSum
import QOU.Transcendental.MathlibExt.RpowAlgebra
import QOU.Transcendental.Nuclear.UnitaryLineNoEnergy
import QOU.MassTheory.WeierstrassProjection
import HeckeTemperleyLieb.HnMarkovTrace
import BraidKnotOctonion.TrMHopfSigma1SqClosedForm
import BraidKnotOctonion.JonesMobiusDiagonal
import HeckeTemperleyLieb.HeckeGenPolyReduction
import QOU.InformationTheory.HeckeLogDecomposition
import QOU.InformationTheory.JetHorizon
import QOU.Transcendental.Nuclear.DeltaCouplingSubstrateForm
-- Migrated from content-tree extract
-- (`quantum-observable-universes/categorical-dq-squared-proof.lean`).
-- See `AUDIT-REPORT.md §P3` for the open non-vanishing direction.
import QOU.Core.CategoricalDqSquared
import QOU.Core.QExtDerivUniversal
import TwistedFrobeniusHopf.frobenius_relation
import QOU.Core.dq_squared
import QOU.Core.emergence_to_quantum_flat
import QOU.StandardModel.su2_emergence_dagger_unitarity
import QOU.StandardModel.su2_emergence_volume_determinant
import TwistedFrobeniusHopf.frobenius_dagger_positive_definite
import QOU.Core.volume_from_rigidity
import QOU.Core.substrate_radial_coordinate
-- Symmetry-eigenspace selection rules: bar-parity (c₃ ≠ −Vol(4₁), scope-(b)) +
-- sign-positivity (Δ_λ rows B/E). Generic base ring §7c, sorry-free. Wired so
-- CI type-checks it (not an orphan).
import QOU.Confinement.SelectionRules
import QOU.BraidsAndKnots.non_self_intersection
import HeckeTemperleyLieb.MarkovTraceClassicalLimit
-- Keystone geometric-angle fingerprint: the ℓ=1 icosahedral character on the
-- 5-fold rotation is the golden ratio (parameter-free; validates irrepToRotation).
import BraidKnotOctonion.IcosahedralCharacterGoldenRatio
import QOU.BraidsAndKnots.TFromTraceCyclicity
import QOU.BraidsAndKnots.TFromTraceCyclicityH3
import QOU.BraidsAndKnots.TFromTraceCyclicityAll
import QOU.BraidsAndKnots.TwoTimeReversals
import QOU.BraidsAndKnots.MarkovMirrorRefutation
-- D15 Pachner–Pentagon (conj:pachner-pentagon-borromean): §3b conjecture-class
-- with sorry-free consumer theorems. Wired so CI type-checks it (not an orphan).
import BraidKnotOctonion.PachnerPentagonBorromean
-- Δ_λ ℓ¹-ceiling: sign-only fixes structurally excluded (Option-E prune, PR #2925).
-- Triangle bound on the per-block binding closure; sorry-free, generic base ring.
import BraidKnotOctonion.DeltaLambdaL1Ceiling
-- Δ_λ = DT-count of Springer 𝓑_λ: the target UNDER-DETERMINES the moduli
-- (dimension forced only mod 2) — sharpens the open substrate-derivation crux
-- (bean qou-ylot); sorry-free, base ring ℤ.
import QOU.BraidsAndKnots.DeltaLambdaDTModuliUnderdetermined
-- Δ_λ = DT/3d-index Euler characteristic, general n (bean qou-bvpp): the n=5
-- anchor's dtEuler=deltaLambda lifted to ALL partitions via the single-degree
-- graded-Euler collapse; sorry-free, base ring ℤ/ℕ (combinatorial).
import QOU.BraidsAndKnots.DeltaLambdaDTIndexGeneralN
-- Borromean brane-tower convergence: the TRUE Li₂^q radius bound (|tr_M(β_Bor)|<1
-- ⇒ pair traces < q ∀q>1); sorry-free, over ℚ. Wired so CI type-checks it.
import BraidKnotOctonion.BorromeanTowerConvergence
-- Trace-convention split: convention D (TL/Jones pipeline) ≠ convention C
-- (canonical Wenzl z-trace) at β_Bor, exactly; sorry-free. Wired so CI
-- type-checks it (not an orphan).
import BraidKnotOctonion.BorromeanTraceConventionSplit
-- Canonical trC(β_Bor) derived from the Markov-forced values (rational
-- seminormal (2,1) rep + Cayley–Hamilton + unique weights); sorry-free.
import BraidKnotOctonion.BorromeanCanonicalTraceDerivation
-- qou-n1dj: re-sources the `N = 2` hypothesis of the D-forcing chain from the
-- QOU definition's own categorical volume constraint instead of from
-- thm:su2-emergence, whose lean.ref is unresolved and whose Lean carries no
-- rank content. Records both readings of the constraint and which one forces.
import BraidKnotOctonion.VolumeConstraintForcesFibreTwo
-- D6-upstream color-tube channel class (conj:inter-nucleon-channel-color-tube):
-- content-bearing §3b-cond weight-tensor class + ε rule + uniform-projection
-- satisfiability witness + T₁ fiber wiring. Wired so CI type-checks it.
import QOU.BraidsAndKnots.InterNucleonChannelColorTube
-- Color-pair isotypic decomposition T₁⊗T₁ = A⊕T₁⊕H (bean ctkw): the Sym²/Alt²
-- Z/2 grading is FORCED by dimension, and the uniform W=1/9 is the
-- isotypy-blind barycentre. Narrows open Q1; no instance. Sorry-free.
import QOU.BraidsAndKnots.ColorPairIsotypicDecomposition
-- Flavor side of W (bean 63n2): isospin selection on the color-pair
-- decomposition. CONDITIONAL on InterfaceExchangeAntisymmetry (class, NO
-- instance); consequence is charge symmetry between pp and nn. Sorry-free.
import QOU.BraidsAndKnots.ColorFlavorIsospinSelection
-- D6 charge conjugation (conj:c-from-color-flavor-swap): C-involution +
-- ε-invariance proved sorry-free; W-invariance as §3b-cond class field;
-- derived generator-data C-invariance. Wired so CI type-checks it.
import QOU.BraidsAndKnots.CFromColorFlavorSwap
-- Post-τ q-Rogers pentagon: α/β substitution algebra, the log² correction
-- term, and the q≠1 analytic-continuation conjecture-class.
import BraidKnotOctonion.QRogersPentagonArchimedean
import QOU.Transcendental.BraidKnotOctonion.QRogersPentagonArchimedeanReal
import BraidKnotOctonion.terms_2_6_higher_operations
import QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal
import QOU.Transcendental.MathlibExt.ClausenSeries
import QOU.Transcendental.BraidKnotOctonion.nonabelian_stokes_surface_boundary_stokes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal
import QOU.InformationTheory.p_bandwidth_bound
import QOU.InformationTheory.DimqRegularisationIdentities
import QOU.InformationTheory.EulerCharacteristicOfHochschild
import QOU.Core.GrothendieckChern
import QOU.Confinement.atomic_lp_stability
import QOU.Confinement.silver_ratio_beta_decay_null
import QOU.Confinement.delta_pre_archimedean
import QOU.Confinement.even_tower_continuant_harmonics
import QOU.FluidDynamics.q_bkm_criterion
import QOU.FluidDynamics.TwoVortexChannelAlgebra
import QOU.FluidDynamics.LambCalculus
import QOU.Transcendental.FluidDynamics.LambCalculusArchimedean
import QOU.Transcendental.FluidDynamics.ReebBeltramiRegularFlow
import QOU.Transcendental.FluidDynamics.DSSObstructions
import QOU.FluidDynamics.IntegerSpin
import QOU.FluidDynamics.AetherNetworkShunt
import QOU.FluidDynamics.DiscreteQuantumPressure
import QOU.FluidDynamics.RelationalQuantumPressureGradient
-- Anchor-followups cluster (beans qou-o3ta / qou-4g4a): the interface scalar,
-- the Markov-Gram signature, and the Temperley-Lieb tower. Added to the root
-- import list 2026-08-09 -- all three were ORPHANS, compiling only when named
-- explicitly on the lake command line, so a plain `lake build` never checked
-- them and no CI run would have caught a regression in any of them.
import QOU.Nuclear.InterfaceScalar
import QOU.Nuclear.EdgeIsospinChannelSymmetry
import QOU.Nuclear.IsospinCasimirTwist
import QOU.Nuclear.ChiralHolonomyChargeSymmetry
import QOU.Nuclear.TetrahedronMirrorInvariance
import QOU.Nuclear.GramSignature
import QOU.Nuclear.PairingSeesCommutator
import QOU.Nuclear.GluonVertexPsdParity
import HeckeTemperleyLieb.TemperleyLiebTower
import HeckeTemperleyLieb.WedderburnTraceDecomposition
import BraidKnotOctonion.MarkovGramDegenerate
import HeckeTemperleyLieb.MarkovTraceQuotient
import QOU.Nuclear.TLTowerRadicalDescent
import QOU.Nuclear.TraceNondegeneracyInsufficient
import HeckeTemperleyLieb.JonesNormalisation
-- 5₂ saddle sum rule lane (bean qou-0yqu). These were orphaned from the
-- library root: `lake build` only builds `QOU.lean`'s import closure, so a
-- module nothing imports is never compiled. See bean qou-orph.
import QOU.Nuclear.FiveTwoCyclotomicBloch
import MathlibExt.FiveTwoLevelSevenLadder
import MathlibExt.FiveTwoRogersExtend
import MathlibExt.FiveTwoFiveTermArguments
import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm
import QOU.Nuclear.DilogTheory
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection
import QOU.Transcendental.Nuclear.DilogTheoryArchimedean
import QOU.Nuclear.ToddDilogExpansion
import QOU.Nuclear.BarEvenJet
import QOU.Transcendental.Nuclear.BarEvenJetArchimedean
import QOU.Transcendental.QCalculus.FaddeevCompactCurve
import QOU.Transcendental.MassTheory.IdealTetVolumeRigidity
-- The Li₂-continuation / scalar-IFT chain this lane rests on is wired at the
-- top of this file (with the other MathlibExt imports), not here — it is
-- general analytic infrastructure, not 5₂ content.
import QOU.Transcendental.QCalculus.LiTwoNegOne
import QOU.Nuclear.FiveTwoDiscriminant
import QOU.Nuclear.FiveTwoCutAvoidance
import QOU.Nuclear.FiveTwoDeformedSaddle
import QOU.Transcendental.Nuclear.FiveTwoCurveDeriv
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly
import QOU.Transcendental.Nuclear.FiveTwoBranchByArgument
import QOU.Transcendental.Nuclear.FiveTwoArgSector
import QOU.Nuclear.FiveTwoUnitCubic
import QOU.Nuclear.FiveTwoRealRoot
import QOU.Nuclear.FiveTwoEnvelopeAlgebra
import QOU.Transcendental.Nuclear.FiveTwoRootStructure
import QOU.Transcendental.Nuclear.FiveTwoRootLabelling
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoPairSaddle
import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB
import QOU.Transcendental.Nuclear.FiveTwoTransport
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance
import QOU.Transcendental.Nuclear.FiveTwoCollisionExact
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenAssembly
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon
import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon
import QOU.Nuclear.FiveTwoOhtsukiCriticalPoint
import QOU.Nuclear.FiveTwoDTSpectrumSplit
import QOU.Nuclear.ChiralityGradedCount
import QOU.Nuclear.DTChiralityBarInvolutionLink
import QOU.Nuclear.QuiverMirrorAutomorphismExcluded
import QOU.Nuclear.FiveTwoSaddleCurve
import QOU.Nuclear.FiveTwoPairConj
import QOU.Nuclear.FiveTwoSaddleRoots
import QOU.Nuclear.FiveTwoVSide
import QOU.Nuclear.FiveTwoStokesMatrixIdentities
import QOU.Nuclear.FiveTwoSumRuleIntegrand
import QOU.Nuclear.FiveTwoTraceFieldArithmetic
import QOU.Transcendental.Nuclear.FiveTwoSumRuleIntegrandReal
import QCalculus.HabiroTailStar
import QCalculus.HabiroTailCorollaries
import QOU.Nuclear.LevelMixingBridge
import QOU.Nuclear.LevelMapValuation
import QOU.Nuclear.MeridianLinearBarOdd
import QOU.Nuclear.ImQDecayLinearResponse
import QOU.Nuclear.RationalCoeffRecurrence
import QOU.Nuclear.SilverAnchorGrounding
import QOU.Nuclear.ReebTowerJacobiAnger
import QOU.Nuclear.PhiBSArgumentIdentification
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal
import QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal
import QOU.Transcendental.Nuclear.PhiBProdUniquenessMeromorphic
import QOU.Nuclear.TauNormalizationChoice
import QOU.Nuclear.ModularRayDiagonalPrune
import QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale
import QOU.Transcendental.Nuclear.WindingGFTransform
import QOU.Nuclear.ThetaRealityBound
import QOU.Nuclear.AfreeThetaConstraint
import QOU.Transcendental.Nuclear.AfreeThetaConstraintReal
import QOU.Nuclear.AlphaQInheritance
import QOU.Nuclear.AlphaPreformationBound
import QOU.Nuclear.AlphaSeniorityPreformation
import QOU.Nuclear.AlphaStepLabelling
import QOU.Nuclear.ChannelMeridianIdentification
import QOU.Transcendental.Nuclear.ChannelMeridianIdentificationReal
import QOU.Nuclear.CompleteStructureExclusion
import QOU.Nuclear.ThetaLipschitzObstruction
import QOU.Nuclear.StokesSymmetryConstant
import QOU.Nuclear.StokesQZeroDTCount
import QOU.Nuclear.StokesIndexCount41
import QOU.Nuclear.StokesIndexCount52
import QOU.Nuclear.TetIndexDegree
import QOU.Nuclear.TetIndexTriality
import QOU.Nuclear.TetBlockFactorisation
import QOU.Nuclear.FiveTwoWSeries
import QOU.Nuclear.FiveTwoIndexBase
import QOU.Nuclear.FiveTwoDegree0
import QOU.Nuclear.FiveTwoDegree1
import QOU.Nuclear.FiveTwoDegree2
import QOU.Nuclear.FiveTwoStokesIndex
import QOU.Nuclear.StokesSymmetryConstantQZero
-- M2 (conditional BPS characterization) was an umbrella orphan (qou-orph
-- pattern: nothing imported it, so `lake build` never checked it). Importing
-- the M3 conjecture class below pulls the whole M2 chain under CI.
import QOU.Nuclear.AomegaM2BPSCohomology
import QOU.Nuclear.RouteCM3CategoryIdentification
import QOU.Nuclear.UDeformFamilyPruning
import QOU.Transcendental.Nuclear.NewtonRealityInvariance
import MathlibExt.QBesselContiguityRecurrence
import QOU.Nuclear.QBesselBarCovariance
import QOU.Nuclear.QBesselQuadraticActionTerm
import QOU.Nuclear.QCasoratianAbel
import QOU.Nuclear.QCasoratianBarParity
import MathlibExt.ZBarParity
import QOU.Nuclear.LadderPhaseMirrorCovariance
import QOU.Nuclear.RadicalPairingIsSignRep
import QOU.Nuclear.LadderRungAmplification
import QOU.Nuclear.QBetaZeta4ResidueRefutation
import MathlibExt.BarParityZeta4Swap
import MathlibExt.CuspShapeBarParity
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Nuclear.CAL3AnchorStructure
import QOU.Nuclear.SRigidityPrune
import QOU.Nuclear.HolonomySpectrumSignObstruction
import QOU.Nuclear.ImQCannotSupplyEllipticGenerator
import QOU.Nuclear.BringEllipticCurveJInvariant
import QOU.Nuclear.JetTowerBlindToDecay
import QOU.Nuclear.TraceRealSpectrumComplex
import QOU.Nuclear.TracelessDifferenceEllipticity
import QOU.Nuclear.DiscriminantCurveInQ
import QOU.Nuclear.TraceBlindSector
import QOU.Nuclear.TermCompleteness
import QOU.Transcendental.Nuclear.BondDecayRates
import QOU.Nuclear.DeuteronBondDrop
import QOU.Nuclear.BondWordOptions
import QOU.Nuclear.MonodromyTraceInvariance
import QOU.Nuclear.DecayFunctionalUnification
import QOU.Nuclear.DeltaSTwoRowCharacterVanishes
import QOU.Nuclear.SLeakZeroCrossing
import QOU.Nuclear.SLeakMagnitudeOffsetRatio
import QOU.Nuclear.SLeakMagnitudeTaylorRatio
import TwistedFrobeniusHopf.HopfCubicOddCarrier
import QOU.Nuclear.Zeta4DescentCarrier
-- Écalle-acceleration composition collapse: composing a single fixed-order
-- Borel–Leroy transform reaches only ℤ-multiples of its order, never an
-- incommensurate critical time — a genuine multi-level Écalle kernel is needed.
import QOU.Nuclear.DLadderAccelerationComposition
-- Bar-parity selection rule of the Ohtsuki κ-tower at the imaginary substrate
-- 2πb²=i·t: even rungs → Re 𝔙 (Vol/mass), odd rungs → Im 𝔙 (bar-odd S / CS).
import QOU.Nuclear.OhtsukiTowerBarParity
-- Even-channel arithmetic home: the 4₁ Kashaev saddle Taylor data ∈ ℚ(√3)·π^k
-- (Hessian −√3π; b₁=√3π/54). Counterpart to the odd HopfCubicOddCarrier (KC20).
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic
import HeckeTemperleyLieb.H4RouteBBranchingPrune
import QOU.Nuclear.QLommelOrderRecurrence
import HeckeTemperleyLieb.HoefsmitBBarParity
import QOU.Nuclear.StageCSigma3LiftObligation
import QOU.Nuclear.CrossingWeightAffine
import QOU.Nuclear.SelfDualLocusTargetSpec
import QOU.Nuclear.SubstratePeriodsIndependent
import HeckeTemperleyLieb.WenzlPochhammerBoundary
-- A_ω uniqueness-leg strip-growth constructor: derives `FaddeevPhiStripGrowth`
-- from the FKV eq-22 compact bound + periodicity + same-divisor. Pulls the whole
-- A_ω uniqueness cone (FaddeevStripGrowthFKV → box-reduction; FaddeevPhiStripGrowth
-- → PhiBProd) into CI so it is typechecked long-term (was orphaned).
import QOU.Transcendental.QCalculus.FaddeevStripGrowthConstructor
-- c₃ Berezinian-wall parity constraints: adjoint-scaled cross-terms are bar-EVEN
-- (all bar-even scalings, generalizing #4421), the non-self-adjoint g·γ carrier is
-- realizable + bar-ODD, and the two families disjoin off 2-torsion. Pulls the
-- BerezinianSelfAdjointCrossTerm cone into CI (was orphaned).
import QOU.Nuclear.BerezinianCrossTermParity
-- c₃ Berezinian bar-odd isolation: the mass endomorphism 𝓜 = A − t has bar-odd part
-- −(t − σt), so the bar-even diagonal mass A contributes nothing — c₃ is carried entirely
-- by the cross-term t = B·D⁻¹·C (isolates the q_cubic=C1 wall to the cross-term).
import QOU.Nuclear.BerezinianBarOddIsolation
-- A=3 magnitude r*≈1.585 is a FREE parameter of the Berezinian cross-term: the even-face
-- correction (A−t)/A with t=B·D⁻¹·C is surjective in the off-block B (crossTerm_magnitude_surjective),
-- while block-diagonal/single-trace data gives correction ≡ 1 (no lift). So the cross-term is the
-- unique lift source but its size is unconstrained — r* is a fit absent the DM-cubic derivation of
-- B,C (qou-jqof). Magnitude complement to the parity bricks (Isolation/CrossTermParity).
import QOU.Nuclear.SuperBerezinianA3Magnitude
-- A=3 off-block DERIVATION (sharpens Route 2): the transpose-eigenbasis rotation of the
-- bar-self-adjoint H₃(q) mass endomorphism PINS the off-blocks B=C=(a−b)/2, giving the
-- even-face factor 1−((a−b)/(a+b))² ≤ 1 (magnitudeFactor_le_one, invariant sq_nonneg).
-- So the branching Schur complement is a REDUCTION; the observed lift r*≈1.585>1 is
-- structurally UNREACHABLE (observed_lift_unreachable) and requires the anti-self-adjoint
-- (GGM/Stokes) off-block the branching leaves free (A3LiftFromDerivedOffBlock, no instance).
import QOU.Nuclear.A3OffBlockDerivation
-- A=3 anti-self-adjoint lift (qou-jqof): the even-face factor is AFFINE in the single
-- anti-self-adjoint amplitude E — factor = factor_sa − B·D⁻¹·E/A. A lift FORCES E ≠ 0
-- (lift_forces_nonzero_amplitude/amplitude_nonzero); E is free+unique (amplitude_surjective/
-- _injective) ⇒ scope-(a), one real DOF. Deriving E from the DM q-cubic prolongation symbol
-- is the open keystone (DerivedAmplitudeGivesLift, no instance).
import QOU.Nuclear.A3AntiSelfAdjointLift
-- DT-index / 3d-index / graded-Euler route is BAR-PARITY excluded from supplying the
-- anti-self-adjoint amplitude E (DT values bar-even integers; E bar-odd) — scope-(b).
import QOU.Nuclear.DTIndexAmplitudeE
-- WALL: the LOCAL Stokes/resurgence route cannot supply the A=3 amplitude E —
-- single-slope carrier ⇒ RSZ isoformal dim 0 ⇒ E=0 (no lift, scope-(b)); multi-slope
-- leaves E free ⇒ value lives in the GLOBAL Birkhoff matrix (open successor, no instance).
import QOU.Nuclear.StokesAmplitudeE
-- WELL-POSEDNESS of E as a functional of the GLOBAL Birkhoff matrix: (a) the cross-ratio
-- P₀₁P₁₀/(P₀₀P₁₁) is the UNIQUE gauge-invariant (frame-free target); (b) a single entry is
-- gauge-dependent (residual elliptic-unit freedom), so E = the cross-ratio, not an entry.
import QOU.Nuclear.BirkhoffAmplitudeWellPosed
-- CONSTRUCTION: the A=3 amplitude E is the frame-free Birkhoff CROSS-RATIO χ(P)
-- (not a bare entry — gauge-movable, ill-posed); cross-ratio elliptic because the exponent
-- multipliers cancel; the WALL is χ(P)'s VALUE (0-exp determined, ∞-exp/closed-form open).
import QOU.Nuclear.BirkhoffAmplitudeE
-- A=3 amplitude bar-odd/unit-modulus Pythagorean bridge: the carrier E=χ(P) is √−1
-- (bar-odd σE=−E + unit-modulus E·σE=1 ⇒ E²=−1), so the affine lift's modulus is a
-- quadrature fs²+s²; resolves the "real E vs unit phase" type tension, relocates the
-- magnitude datum to the transverse slope s (qou-prjo). Conditional §3b, no instance.
import QOU.Nuclear.BirkhoffBarOddPythagorasBridge
-- A=3 branching ↔ modulus-bridge composition: the branching reduction 1−x², the transverse
-- leg 2x, and the lift 1+x² form a Pythagorean triple (lift = 2 − factor_sa); the branching's
-- own x is too small to supply r*=1.585 (scope-(a) negative — s is genuinely transverse).
import HeckeTemperleyLieb.A3BranchingModulusReflection
-- qou-prjo: canonical discretization of the Yekutieli surface 2-form on the trefoil (genus-1)
-- Seifert surface — ∑ V_ij ⁅A_i,A_j⁆; only the skew (intersection) part of the Seifert form
-- survives, so the trefoil term = a single germ q-curvature ⁅A_a,A_b⁆, zero iff the handles
-- commute (abelian H₂ ⇒ 0; nonzero only at the non-commutative germ/interface level).
import QOU.Nuclear.YekutieliTrefoilDiscretization
-- c₃ Faddeev tetraplectic→combinatorics reduction backbone: the q²-shift functional
-- equation of the single-lattice product ∏(1+q^{2n+1}x) (telescoping), the recurrence
-- that pins the e_k = q^{k²}/(q²;q²)_k coefficients (Python witness cross-checks k≤6).
import QOU.Nuclear.TetraplecticProductRecurrence
-- Concrete H₃(q) Markov-trace functional (NF model: linearity, cyclicity,
-- Hecke σ₀²=hσ₀+1, Markov reduction tr(x·σ₁)=z·tr(x)); cross-checked vs
-- `gram.py` / `pyhecke.trace_formal`. Was an orphan under `Machinery/`.
import HeckeTemperleyLieb.MarkovTraceOnHecke
-- Lean schema for the 3-axis (knot, partition, atom) derived-χ catalogue
-- (Python: `derived_chi_catalogue.py`, PR #1952). Type-level cell record +
-- §3b-cond R-matrix-derivation provenance classes; 0 sorries. Was an
-- orphan under `Machinery/` (not imported ⇒ never built by CI).
import QOU.BraidsAndKnots.DerivedCharacterCatalogue
-- The explicit Wedderburn ladder (ranks 2-3), the tower-induction
-- interface, and the two Mathlib proof_wanted fills (PRs #4054, #4094,
-- #4095, and this branch). Were orphans (not imported ⇒ never built by
-- CI); registered here for coverage. Transitively pulls HeckeH3Characters,
-- HeckeH3BlockRep, HeckeH2Wedderburn, HeckeBraidedCategoryScaffold,
-- MatrixSemisimple.
import QOU.Transcendental.HeckeTemperleyLieb.HeckeH2WedderburnReal
import QOU.Transcendental.HeckeTemperleyLieb.QHookBoundReal
import HeckeTemperleyLieb.HeckeH3Semisimple
import HeckeTemperleyLieb.HeckeH3GramNondegeneracy
import HeckeTemperleyLieb.HeckeH4AlgebraLaws
import HeckeTemperleyLieb.HeckeH4BlockRep
import HeckeTemperleyLieb.HeckeH4Characters
import HeckeTemperleyLieb.HeckeH4BlockMap22
import HeckeTemperleyLieb.HeckeH4BlockMap31
import HeckeTemperleyLieb.HeckeH4BlockMap211
import HeckeTemperleyLieb.HeckeH4Wedderburn
import HeckeTemperleyLieb.HeckeH4Semisimple
import HeckeTemperleyLieb.HeckeTowerBasicConstruction
import MathlibExt.QuantumTorus
import QCalculus.QuantumTorusQDifference
import QOU.BraidsAndKnots.QuantumTorusAJ
import QOU.BraidsAndKnots.QuantumTorusDivision
import QOU.BraidsAndKnots.QuantumTorusSymbol
import QOU.BraidsAndKnots.StrongAJFigureEight
import QOU.BraidsAndKnots.AJTorusAnnihilation
import QOU.BraidsAndKnots.AJMinimality
import QOU.BraidsAndKnots.DepthFiltrationRewriteExclusion
import MathlibExt.EndSemisimple
import QOU.BringsSurface.zeta5_residue_monodromy
import QOU.BringsSurface.JointGaloisBraidDischarged
import QOU.BringsSurface.JointGaloisBraidFigure8

import QOU.MassTheory.BorromeanQuark
import QOU.MassTheory.SkeinMassLinkingCommRing
import QOU.MassTheory.EmCouplingBringZeroMode
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeBloch
import QOU.Transcendental.MassTheory.BringZeroModeClausenWitness
import QOU.Transcendental.MassTheory.ArchimedeanLimitDomain
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative
import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints
import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne
import QOU.Transcendental.MassTheory.ArchimedeanLimitBand
import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.MassTheory.BlochRigidity.Algebra
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative
import QOU.Transcendental.MassTheory.BlochRigidity.Growth
import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic
import QOU.Transcendental.MassTheory.BlochRigidity.Instance
import QOU.Transcendental.MassTheory.BlochWignerLobachevskyLowerHalf
import QOU.MassTheory.BlochRigidity.IntegrationBridge
import QOU.MassTheory.BlochRigidity.LinearSections
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Rigidity
import QOU.Transcendental.MassTheory.BlochRigidity.Smooth
import QOU.Transcendental.MassTheory.BlochRigidity.Vanishing
import BraidKnotOctonion.BringEllipticFactor
import QOU.MassTheory.SigmaJGeometricCarrier
import QOU.MassTheory.HodgeWeilRealStructure
-- B2-lift AUTOMATIC (moduli-independent) ingredients, Lean-locked (bean qou-8mbd):
-- Brick 1 nome exponent-group equivariance (τ↦−τ ↔ q↦q⁻¹; τ↦½−τ ↔ q↦−q⁻¹, Z4→GInt units);
-- Brick 2 Weil∘Galois = conj + complete Fix(c)/Fix(F) characterization. No MOC instance (open).
import QOU.MassTheory.B2LiftAutomaticIngredients
import QOU.MassTheory.CanonicalTitsIso
import QOU.MassTheory.TauRhoHodgeShadow
import QOU.MassTheory.TauS5EquivarianceReduction
import QOU.MassTheory.PerLoopMeasureShadowAssembly
import MathlibExt.TauRhoHodgeLiftInterface
-- B2-lift interface SHARPENING (bean qou-demm): collapses the 2-field TauRhoHodgeLift
-- to a single open field PeriodMapWeight (the MOC), deriving equal-split + doubled-total
-- and recording the involution-match + nome-equivariance as automatic. No instance (open).
import QOU.MassTheory.PeriodMapWeightReduction
import QOU.MassTheory.VertexLocalTauModel
import QOU.MassTheory.LiftFromReality
import QOU.MassTheory.TauFunctorTargetSpec
import QOU.MassTheory.DeckRealityEquivariance
import QOU.MassTheory.BorelProperTimeMoment
import QOU.Transcendental.MassTheory.BorelProperTimeMomentAnalytic
import QOU.Transcendental.FrechetShohat
import QOU.Transcendental.StieltjesCompactDeterminacy
import QOU.MassTheory.BalancedMomentConfluence
import QOU.MassTheory.BalancedCarrierJacobi
import QOU.MassTheory.SWJacksonMomentFactorization
import QOU.MassTheory.SWCoreJacobi
import QOU.MassTheory.TropicalClassTransport
import QOU.MassTheory.AwZeroLocalization
import QOU.BringsSurface.SubstrateClockUniqueness
import QOU.BringsSurface.PlanckStepAtomicity
import QOU.BringsSurface.AtomicityJetIndependence
import QOU.BringsSurface.BarReflectionGridSelection
import QOU.BringsSurface.DualFrameGaussianExponents
import QOU.Transcendental.MassTheory.BarReflectionGridSelectionReal
import MathlibExt.LoopWeightRealSymmReduction
import HeckeTemperleyLieb.MarkovGramRealSymm
import HeckeTemperleyLieb.MatrixSchurCommutant
import HeckeTemperleyLieb.SchurInvariantFormProportional
import QOU.MassTheory.InvariantFormTransport
import QOU.MassTheory.GaugeGroupThreeScale
import QOU.MassTheory.GramDetRatioCongruence
import QOU.Observations.KnotConvolutedTensor
import QOU.Observations.PalindromicityOrbitalType
import QOU.Observations.ShellCapacitySelfSquare
import QOU.Observations.RydbergContentLadder
import QOU.Observations.ShellClosureNfTermCount

import QOU.Core.ShellTransitionKnot
import HeckeTemperleyLieb.KnotFactor
import HeckeTemperleyLieb.KnotFactorFrobeniusPairing
import QOU.Core.WeakSpectralCompleteness
import QOU.Core.MagicNumbersBring
import QOU.Core.QuantumLanglandsDual

-- q-Gevrey / Newton-polygon Mathlib infra (epic qou-7b7v, brick MI-1).
import QOU.Transcendental.MathlibExt.QGevreyOrder
-- Elliptic divisor-degree scaffold (epic qou-lbth / bean qou-toqt, brick PI-2):
-- Liouville's third theorem (Σ ord = 0) stated open; f'/f-periodicity + divisor-
-- lattice-periodicity bricks proved sorry-free.
import QOU.Transcendental.MathlibExt.EllipticDivisorDegree
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent
import QOU.Transcendental.MathlibExt.ArgumentPrincipleAnnulus
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.LiouvilleThird
import QOU.Transcendental.MathlibExt.HadamardFactorization
import QOU.Transcendental.MathlibExt.JensenZeroCounting
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.QCalculus.HadamardQuotient
import QOU.Transcendental.QCalculus.HadamardMinimumModulus
import QOU.Transcendental.QCalculus.HadamardAssembly
-- Argument-principle scaffold (epic qou-lbth / bean qou-bmyx, brick PI-3):
-- (1/2πi)∮ f'/f = #zeros − #poles stated open (residue-of-logDeriv = order is the
-- Mathlib gap); #zeros−#poles=Σ ord counting brick + 2πi≠0 proved sorry-free.
-- lean-direct exit 0 (3 intended sorries on the deep theorems); lake build QOU is CI gate.
import QOU.Transcendental.MathlibExt.ArgumentPrinciple
-- Identity-I / RSK infrastructure (verified library files; wired in for CI build coverage).
import HeckeTemperleyLieb.PartitionListBridge
import BraidKnotOctonion.PartitionsOfBridge
import HeckeTemperleyLieb.Mathlib.StandardYoungTableau
import HeckeTemperleyLieb.RSKBurnsideTarget
import HeckeTemperleyLieb.StandardYoungTableauBot
import BraidKnotOctonion.HookLengthFormula
import BraidKnotOctonion.ColLenRowLensBridge
import BraidKnotOctonion.QHookProduct
import BraidKnotOctonion.RSKSubstrateInstances
import BraidKnotOctonion.IdentityIHLFBridge
import MathlibExt.SchenstedInsertion
import HeckeTemperleyLieb.SchenstedTableau
import MathlibExt.SchenstedRecording
import HeckeTemperleyLieb.SchenstedRecordingShift
import HeckeTemperleyLieb.SchenstedCellsBridge
import HeckeTemperleyLieb.SchenstedStandardTableau
import HeckeTemperleyLieb.SchenstedStandardGeneric
import HeckeTemperleyLieb.SchenstedPairingMap
-- RSK inverse, brick 1: reverse row insertion and the inversion law.
import MathlibExt.SchenstedReverseRow
-- RSK inverse, brick 9: the row-level RIGHT inverse (redoing an undoing).
import MathlibExt.SchenstedRowRightInverse
-- RSK inverse, brick 2: the reverse cascade and its inversion law.
import MathlibExt.SchenstedReverseCascade
-- RSK inverse, brick 3: word recovery from the tableau plus the row-index record.
import MathlibExt.SchenstedWordRecovery
-- RSK inverse, brick 4: the recording tableau IS the row-index record.
import MathlibExt.SchenstedRecordingIndex
-- RSK inverse, brick 5: reading the row index back off the recording tableau.
import MathlibExt.SchenstedReadback
-- RSK inverse, brick 6: the whole index list, read back off Q.
import MathlibExt.SchenstedReadbackFold
-- RSK inverse, brick 7: the RSK map is injective on words of fixed length.
import MathlibExt.SchenstedRSKInjective
-- RSK inverse, brick 8: RSK separates permutations.
import HeckeTemperleyLieb.SchenstedPermInjective
-- RSK inverse, brick 10: the cascade-level RIGHT inverse (non-deleting branch).
import MathlibExt.SchenstedCascadeRightInverse
-- RSK inverse, brick 11: what the reverse cascade preserves (and what needs a corner).
import MathlibExt.SchenstedUninsertInvariants
-- RSK inverse, brick 12a: where reverse row insertion writes (the reverse of rowInsert_bump_eq_set).
import MathlibExt.SchenstedReverseRowIndex
-- RSK inverse, brick 13: the reverse cascade keeps columns strict, at a corner.
import BraidKnotOctonion.SchenstedCascadeColStrict
-- RSK inverse, brick 14: the recovered word rebuilds the tableau (word-level surjectivity).
import BraidKnotOctonion.SchenstedWordSurjectivity
-- RSK inverse, brick 15: insertion always creates a corner; brick 14's hypotheses are satisfiable.
import BraidKnotOctonion.SchenstedCornersAlong
-- RSK inverse, brick 16: a row holding a maximum entry is a corner (the Q-side keystone).
import BraidKnotOctonion.SchenstedMaxCorner
-- RSK inverse, brick 18: CornersAlong reduces to a condition on shapes alone.
import BraidKnotOctonion.SchenstedShapeRun
-- RSK inverse, brick 20: addable-cell sequences peel back as corners.
import BraidKnotOctonion.SchenstedAddable
-- RSK inverse, brick 23: the counting bridge from column-strictness.
import BraidKnotOctonion.SchenstedStandardCount
import BraidKnotOctonion.SchenstedReinsertRow
import BraidKnotOctonion.SchenstedRecordingTrunc
import BraidKnotOctonion.SchenstedRSKSurjective
import BraidKnotOctonion.SchenstedListOfSYT
import BraidKnotOctonion.SchenstedRecordingOfSYT
import BraidKnotOctonion.SchenstedSYTRoundTrip
import BraidKnotOctonion.SchenstedWordOfPermSurj
import BraidKnotOctonion.SchenstedShapeOfPositions
import BraidKnotOctonion.SchenstedRSKPairSurjective
import BraidKnotOctonion.SchenstedRSKPairInjective
import BraidKnotOctonion.SchenstedRSKEquiv
import BraidKnotOctonion.SchenstedPartitionShape
import BraidKnotOctonion.SchenstedRSKBurnside
import BraidKnotOctonion.SYTEnumeration
import BraidKnotOctonion.SYTEnumerationBridge
import BraidKnotOctonion.SYTEnumerationFintype
import BraidKnotOctonion.SYTHookFormula
import HeckeTemperleyLieb.SYTHookFormulaBeta
import BraidKnotOctonion.SYTHookFormulaBetaProd
import BraidKnotOctonion.SYTHookFormulaRows
-- Bean qou-7gei: the >= 3-row corner-removal fact, which discharges the
-- combinatorial hypothesis of QOU.QBeta.TemperleyLiebTower.vanishing_step.
-- Pulls in QOU.Mathlib.YoungDiagramCorner (IsCornerCell / eraseCorner), which
-- the SYT cluster also uses.
import HeckeTemperleyLieb.YoungDiagramThreeRowCorner
-- Bean qou-wtny (SW-3): addable cells, and #addable = #removable + 1 -- the
-- diagonal of DU - UD = I on the Young lattice. One input to the remaining
-- `hup` hypothesis of QOU.Mathlib.BurnsideViaBranching.
import HeckeTemperleyLieb.YoungDiagramAddable
-- Ballot numbers m_j(n) = C(n,j) - C(n,j-1): the Mathlib-gap engine shared by
-- the q-Clebsch-Gordan normalisation (qou-0cyu G2) and the Catalan sum (G5).
import HeckeTemperleyLieb.BallotNumbers
import QOU.Nuclear.QDimNormalisation
import QOU.Nuclear.BlockSimilarityInvariants
import QOU.Nuclear.TwoRowSpinDuality
import QOU.Nuclear.SpectralDualityTransfer
import QOU.Nuclear.SpectralDualityTransferThree
import QOU.Nuclear.JimboEveryN
import QOU.Nuclear.JimboEveryNMinPoly
import QOU.Nuclear.TwoRowContentSum
import QOU.MassTheory.MirrorPairBondScaling
import QOU.Nuclear.CubicSaddleDiscriminant
import QOU.Nuclear.G3RealnessConjugationBrick
import QOU.Nuclear.SixOneShapeDiscriminant
import QOU.MassTheory.BarParityClusterObstruction
-- A=4 Brunnian deficit: derived leading data (exact order 6, coeff -96)
-- replacing the MEASURED A=4 leg of MilnorParitySignLaw. Sorry-free.
import BraidKnotOctonion.BrunnianDeficitLeadingOrderDerived
-- A=4 interface-operator magnitude: the derived -ln det(I+G) form (spectrum {±√5,±1})
-- is surjective onto (0,∞) in its one free scalar m ⇒ WALL(scope-(a)); naive z scope-(b)
-- excluded. Formalize-first, 0-fit, sorry-free.
import QOU.MassTheory.BindingSaturationCapA4
import QOU.MassTheory.BraneGeometricResummation
-- front-1: the radial handle C_knot = Vol(K)·ρ(K)/ℏ_q² with ρ = tr_M is refuted
-- under every volume reading — Vol ≡ 0 for the literal mass-braid H₉ closures, and
-- a 2.37× anti-correlated residual for the corpus-canonical binding links.
import QOU.MassTheory.VolTHe3RadialHandle
-- prjo: q₀-free ≥3-row extensive cumulant, forward from the proved Δ_λ. Feeds the
-- C(A,k) cluster basis the combinatorial ≥3-row signed-Springer-dim content s_k;
-- re-derives μ₂=0 combinatorially (0-fit match) but gives the (−,+) sign order vs
-- the derived (+,−) window and ratio 2 vs ~9.75. Scope-(a) negative, q₀-free.
import QOU.MassTheory.ThreeRowExtensiveCumulant
-- qou-prjo LEAD-2 (geometric route): transverse NA-Stokes surface-curvature
-- structure + THE WALL (nonzero pairing needs position-dependent transport =
-- the missing surface-2-form data). Forward geometric, sorry-free, magnitude
-- NOT derived.
import QOU.MassTheory.TransverseSurfaceCurvature
-- qou-prjo: a two-block dominance exchange forces a zero (IVT), and "block B
-- overtook block A" and "the total went negative" are the same statement. The
-- per-block dominance data are HYPOTHESES — the f64 numbers are not certified,
-- and the two-block mechanism is realised at n=6 ONLY (n=9 is multi-block
-- cancellation, n=12's total exceeds its largest term). Sorry-free.
import BraidKnotOctonion.ThreeRowSignCrossing
-- qou-prjo: the Wenzl-level stratum degeneracy — s_λ = 0 at integer level r=k for
-- every ℓ(λ) > k. Since r → 2⁺ as q → 1⁺, the whole ℓ≥3 stratum degenerates at
-- q=1, which is WHY the ≥3-row trace is O(10⁻⁵) near q=1. Sorry-free, generic
-- Field K.
import HeckeTemperleyLieb.WenzlLevelStratum
-- 1-dim Hecke block characters are writhe monomials (chi_triv=q^writhe,
-- chi_sign=(-q⁻¹)^writhe); writhe-0 baryon ⟹ both collapse to 1. Prunes the
-- charm-mass Frobenius block-projection route (block ratio O(1) at balanced
-- writhe). docs/audits/2026-08-02-charm-mass-frobenius-block-projection-negative.md
import QOU.MassTheory.TrivialBlockWrithe
import BraidKnotOctonion.ColoredJonesRecurrence
import BraidKnotOctonion.KnotOperatorRecurrence
-- Resurgent-bridge tranche (Δ_λ sign/magnitude → DT/3d-index unification):
-- descent scaffold, both horns, fgte κ-tower, dri7 bar-odd ladder, DT capstone.
import QOU.StandardModel.Resurgence
import QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude
import QOU.Nuclear.BarOddLadderEdgeSuppression
import QOU.BraidsAndKnots.DeltaLambdaDTIndex
import BraidKnotOctonion.RossmannCCBridge
import QOU.BraidsAndKnots.DeltaLambdaTopDegreeConcentration
import QOU.BraidsAndKnots.DeltaLambdaJetOrderDegreeSelection
import QOU.BraidsAndKnots.DeltaLambdaGradedConcentration
import QOU.BraidsAndKnots.NStatConjugateGeneral
import QOU.BraidsAndKnots.DeltaLambdaGeneralNUnconditional
-- qou-48is: the Φ_q transfer factors T(d) = S + d·1 all commute, so the chain
-- product — and the readout V̂ = z·M₁₀ + M₁₁ — depends on the crossing
-- coefficients ONLY as a multiset. Consequence: the two ³He arrangements ppn
-- and pnp are EXACTLY degenerate on the bare nucleon chain, so rule (iii) of
-- prop:ground-state-ordering is a tie there, not a strict win. Sorry-free,
-- generic CommRing; derives no binding energy and no ordering.
import QOU.MassTheory.TransferFactorCommute
-- qou-48is (doc-currency, PR #4854): PR #4851's two ordering Lean files were
-- never registered here, so nothing built them. Both verify lean-direct exit 0.
import QOU.MassTheory.CanonicalOrderingSaddle
import QOU.MassTheory.NucleonOrderingSymmetry
-- qou-48is (PR #4855): the A>=4 clause of prop:ground-state-ordering is FALSE —
-- explicit strictly-better arrangement at A=5 (sorted pnnnn beats the prescribed
-- npnnn on BOTH readouts), proved for an interval of q containing the anchor.
import QOU.MassTheory.GroundStateOrderingRefutation
import QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal
-- qou-prjo (PR: germ gauge covariance): the germ q-curvature F_q = [dq_i, dq_j]
-- is NOT gauge-covariant (connection law, concrete nonzero defect witness), so
-- the transverse NA-Stokes Omega_2 has no basis-independent value; the covariant
-- second-order object (the cup square) is identically a coboundary.
import QOU.MassTheory.GermConnectionGaugeCovariance
-- qou-prjo (doc-currency): PR #4848 / #4849's Lean files were never registered
-- here, so nothing built them. Both verify lean-direct exit 0.
import QOU.MassTheory.GermRootVectorGaugeFixing
import QOU.MassTheory.TransversePairingClusterDecomposition

-- ═══ qou-glnl / qou-glhi / qou-fr7j — the gluing-equation lane ═══
-- Every module of this lane was ORPHANED until now: nothing imported them, so
-- `lake build` (whose default target is `QOU` plus its transitive import closure)
-- never compiled them and no gate would have noticed them breaking.  Caught by
-- `lean-orphan-audit.ts --diff`, which exits 1 on all eleven.  Each was verified
-- per-module by name during development, which is exactly the check that hides
-- this defect: naming a module builds it whether or not anything imports it.
import BraidKnotOctonion.GluingBridge
import BraidKnotOctonion.SixOneCertified
import BraidKnotOctonion.GeneratedCusp
import BraidKnotOctonion.GeneratedCertified
import BraidKnotOctonion.GeneratedGluingHigh
import BraidKnotOctonion.GeneratedCertifiedHigh
-- ═══ qou-hypr / qou-bday — the surreal birthday lane ═══
-- Same defect, same cause.  DiophantineBirthday itself was already in the tree and
-- also orphaned, so registering it here is a fix to pre-existing state rather than
-- to this arc's additions.
import QOU.Observations.BirthdayFaithful
import QOU.Observations.GenuineDyadicBirthday
import QOU.Observations.DyadicBirthdayHyperreal
import QOU.Observations.DiophantineBirthday
import QOU.Observations.DiophantineBirthdayScope
import QOU.Observations.DiophantineBirthdayTrajectory
import QOU.Transcendental.Observations.DiophantineBirthdayTrajectory
import QOU.Observations.GonshorConvergence
import QOU.Transcendental.BirthdayAxiomAudit
-- qou-oc4v (§7c split, PR #5113): the depth-stratified FR module was split into
-- an algebraic half ({R : Type*} [Field R]) and an archimedean sibling holding
-- the empirical decimal variance records. Registering the sibling puts BOTH
-- under the build — it imports the algebraic module — so the split does not
-- grow the qou-orph orphan set (lean-orphan-gate). Verifies lean-direct ok=1.
import QOU.BraidsAndKnots.DepthStratifiedFrobeniusReciprocityVariance
-- qou-e4ri (§7c adjudication, PR #5113): ψ_q's ℝ is legitimately archimedean
-- (its Λ_q summands are a Real.rpow weight; the cut-off `N m ≤ X` is an
-- ordering), now recorded in a §7c banner. Was orphaned from this root, so
-- nothing built it. Verifies lean-direct ok=1.
import QOU.BringsSurface.QChebyshevFunction
-- qou-q7cm (§7c split): MassComputationChainRoadmap was never registered here,
-- so nothing built it. Registering it also pulls in QOU.TypedCrossingsEncoding
-- (the generic [Field A] theorem split out of it), since the roadmap imports
-- that module. Both verify lean-direct ok=1.
import QOU.Transcendental.MassTheory.MassComputationChainRoadmap
-- qou-br3w — staged for upstream Mathlib: the index of a multivariate polynomial at a
-- point, the first missing Thue-Siegel-Roth prerequisite.  Depends on nothing from QOU
-- (Mathlib imports only), so it lifts out verbatim when a Mathlib PR is possible; it is
-- registered here so the orphan gate covers it in the meantime.
import MathlibExt.RothIndex
-- qou-br3w — staged for upstream Mathlib: generalized (m x m) Wronskians.  Mathlib has the
-- two-polynomial case only; genWronskian_two pins the generalisation to it.
import MathlibExt.GenWronskian
-- qou-br3w — staged for upstream Mathlib: the same in SEVERAL variables, which is what
-- Roth's lemma actually consumes (its auxiliary polynomial is multivariate).  The operator
-- family is an explicit parameter because in several variables there is no canonical row.
import MathlibExt.MvGenWronskian
-- qou-sq3h -- staged for upstream Mathlib: restriction of a multivariate polynomial to a
-- line, with the chain rule d/dt f(a+tc) = (D^c f)(a+tc).  The bridge for the generic-line
-- route to BOUNDED-ORDER generalized Wronskians, which MvGenWronskian's converse cannot
-- reach (it argues from the origin, and bounded-order Wronskians can vanish there).
import MathlibExt.LineRestriction
-- qou-sq3h -- staged for upstream Mathlib: the directional generalized Wronskian
-- det((D^c)^i f_j), whose rows carry order 0..m-1 by construction, and its equivalence with
-- independence of line restrictions.  Reduces the bounded-order problem to a question about
-- the DIRECTION alone; the base point drops out.
import MathlibExt.DirectionalWronskian
-- qou-sq3h -- staged for upstream Mathlib: the BOUNDED-ORDER generalized Wronskian
-- criterion, the form Roth's lemma consumes, proved at m = 2 (operator family (id, d_k),
-- orders 0 and 1).  Mirrors the univariate m = 2 converse, with totalDegree for natDegree
-- and IsRelPrime for Bezout coprimality.
import MathlibExt.BoundedOrderWronskian
-- qou-4lbh -- staged for upstream Mathlib: Wronskians of SEPARATED polynomials.  For
-- P = sum_k phi_k(x) psi_k(y) with the variable groups disjoint, the mixed generalized
-- Wronskian factors into an x-Wronskian times a y-Wronskian -- the engine of Roth's lemma's
-- induction on the number of variables.
import MathlibExt.SeparatedWronskian
-- qou-4lbh -- staged for upstream Mathlib: the m = 1 height bound for Roth's lemma.
-- Elementary: lead((qX-p)^k) = q^k and a divisor's leading coefficient divides, so
-- q^k <= |lead P|.  Corrects the recorded assessment that the base case needed Mahler
-- measure -- that is required for bounding heights of FACTORS in the induction step, which
-- goes the other way.
import MathlibExt.RothHeightBound
-- qou-4lbh -- staged for upstream Mathlib: M(X - a) = max(1, |a|), Jensen's formula for a
-- single root, connecting Mathlib's circleAverage_log_norm_sub_const_eq_posLog to
-- mahlerMeasure.  Cornerstone of the Jensen form, and the measurement that reversed this
-- arc's recommendation from "bare-hands Gelfond" to "fill the bridge upstream".
import QOU.Transcendental.MathlibExt.MahlerJensen
-- Heights of a disjoint-variable product.  For separated variables the coefficients of a
-- product ARE the products of the coefficients, so the height is exactly multiplicative —
-- which makes the height half of Roth's induction step elementary rather than a Gelfond
-- application, correcting bean qou-4lbh's third prediction of where the cost sits.
import MathlibExt.SeparatedHeight
-- Heights of products and determinants of multivariate polynomials over ℤ.  A product
-- costs a factor of the SUPPORT SIZE, not only the heights, and the determinant bound
-- m!·(S·B)^m is what turns a height bound on an auxiliary polynomial into one on its
-- generalized Wronskian.  All of it is the easy direction; Gelfond is the other one.
import MathlibExt.MvPolynomialHeight
-- The height of a generalized Wronskian, composed end to end:
--   H(mvGenWronskian D f) ≤ m!·(S·(d^L·B))^m.
-- Not Mathlib-only: it needs mvGenWronskian.  Its two dependencies are, so the three
-- lift together.
import MathlibExt.WronskianHeight
-- The index across a disjoint-variable product: index (U(x)·V(y)) = index U + index V,
-- exactly.  The index analogue of SeparatedHeight, and what Roth's induction on the
-- number of variables splits on.  The ≤ direction is the half that needs IsDomain.
import MathlibExt.SeparatedIndex
-- The m = 1 case of Roth's lemma stated against `index`, which is what the induction
-- consumes.  RothHeightBound proved the corresponding statement about Taylor
-- coefficients; nothing connected the two, because index lives on MvPolynomial and the
-- height bound on Polynomial.  This module is that connection.
import MathlibExt.RothBaseCase
-- The index of a generalized Wronskian, composed end to end:
--   ∑ᵢ index (f i) ≤ index (mvGenWronskian D f) + m·C.
-- The index counterpart of WronskianHeight.  index_det_ge alone does NOT give this —
-- it bounds a determinant by its entries, not by the f.
import MathlibExt.WronskianIndex
-- The interface of Roth's induction step, composed and CHECKED in Lean rather than
-- asserted in prose: the separated Wronskian's index splits exactly, and each factor's
-- height is bounded by the whole's.  Both compositions are one-liners — which is the
-- point: if the claimed interface were wrong they would not typecheck.
import MathlibExt.RothInductionStep
-- The STATEMENT of Roth's lemma (a def, not a theorem — only m = 1 is proved), plus the
-- m = 1 case.  Settles the indexing question: keep the variable type general and carry
-- the ordering as an Equiv σ (Fin m), so the base case lands at Unit with no transport.
import MathlibExt.RothLemmaStatement
-- Separated representations: every polynomial in two variable groups is a finite sum
-- ∑ₖ φₖ(x)·ψₖ(y).  The audit against the statement found this missing — every piece of
-- the separated machinery TAKES such a representation and nothing produced one.
import MathlibExt.SeparatedRepresentation
-- The arithmetic core of Roth's-lemma recursion: Mahler §13's case split, isolated from
-- the polynomial content.  The induction step is NOT linear — it extracts a square-root
-- bound — which is what the arc's linear form was missing.
import MathlibExt.RothRecursionArith
-- §13's operator family, CONSTRUCTED: row μ contributes a fixed list, column ν contributes
-- ν copies of the distinguished variable, so the cost is uniform in the row and grows in the
-- column — exactly what sum_max_le_index_det's permutation step needs.  This closes the COST
-- half of the recursion's missing input; the determinant's non-vanishing is still open.
import MathlibExt.RothOperatorFamily
-- The variable split σ ≃ Fin n ⊕ Unit induced by an ordering σ ≃ Fin (n+1), and the transport
-- of index, RothGrowth and degreeOf across it.  Connects Roth's lemma's STATEMENT (one degree
-- vector, one ordering) to the split form every operator-family result is written for.
import MathlibExt.RothVariableSplit
import MathlibExt.RothRealLadder
import MathlibExt.RothGammaProducer
import MathlibExt.RothAuxiliaryPolynomial
import MathlibExt.RothHouseBound
import MathlibExt.RothAuxiliaryConstruction
import QOU.Transcendental.MathlibExt.RothAuxiliary
-- Roth's theorem step 2, arithmetic half: a translated coefficient at a rational
-- point has denominator dividing prod q_h^{r_h}, so any bound below its reciprocal
-- forces it to vanish -- which is a lower bound on the index there, the statement
-- Roth's Lemma (step 3) contradicts.  The analytic half (Taylor expansion about
-- alpha) is deliberately left as a hypothesis; see the module header.
import MathlibExt.RothRationalIndex
-- The two facts step 2's smallness hypothesis is built from: Taylor's theorem in
-- the form Roth needs (translating by alpha then gamma is translating by alpha+gamma,
-- so the index at alpha deletes the low-weight terms of the expansion at alpha+gamma),
-- and a translateMatrix bound that TRACKS the power of gamma the entry carries.
-- RothAuxiliaryPolynomial's (2B)^{|n|} is the wrong shape here: step 2's whole content
-- is that gamma = beta - alpha is tiny, and that bound throws it away.
import MathlibExt.RothTaylorBound
-- Produces the constant S the Taylor bound was left waiting on, and closes step 2.
-- Two weightings meet here: the index gap is weighted by 1/r_h, the sizes by log q_h,
-- and r_h * T_h >= K is exactly what converts one into the other.  That is Roth's
-- normalisation r_h log q_h ~ L in the only form the estimate needs -- the same fact
-- RothGammaProducer discharges for Gamma_m's growth clause.
-- Step 4: steps 2 and 3 collide.  Both bound the SAME number -- the index of the
-- auxiliary polynomial at the rational point -- one from below, one from above, and
-- Roth's theorem is that for the right parameters they cannot both hold.  Nothing was
-- mathematically missing; what was missing is that the two had never been written in
-- one place, so nothing forced their interfaces to agree (algebraMap vs Int.castRingHom,
-- and Gamma_m's p,q against the numerators and denominators of the approximations, which
-- are unrelated despite the shared letters).
-- The two-sided normalisation step 4's inequality needs -- and the finding that
-- rothDegrees already satisfies it.  r_h = log_{H_h} N puts r_h log H_h within
-- log H_h of log N on BOTH sides, so Gamma_m's growth clause (which consumes the
-- lower half) and step 4's inequality (which needs both) were never using different
-- normalisations.  The worry that opened qou-ujl8 was unfounded; recording that they
-- coincide is the fix, not a record reconciling them.
-- O_K's replacement for "a non-zero integer has absolute value at least one".
-- Over Z smallness at the one place forces vanishing; over O_K it does not -- an
-- algebraic integer can be tiny at one place and enormous elsewhere with |N(x)| >= 1
-- intact.  Vanishing needs smallness at phi_0 AND a bound at every other conjugate,
-- so the O_K case has an input the Z case does not.  Not a generalisation: a
-- different theorem with different hypotheses.
import MathlibExt.RothAlgebraicInteger
-- Step 2 over O_K, assembled: the Taylor bound at phi_0 and the height budget at
-- the other d-1 conjugates meet the vanishing criterion.  The two enter the final
-- inequality DIFFERENTLY -- phi_0 linearly, the conjugate bound raised to the d-1 --
-- so slack in conjBound costs d-1 times as much, which is why it is named.  Over Z
-- the asymmetry vanishes because d = 1; that is a fact about the shape, not a route
-- from one vanishing criterion to the other.
import MathlibExt.RothAssembly
-- ROUTE A: the auxiliary polynomial over Z, so that step 1 can reach step 3 at all.
-- RothAuxiliary builds it over O_K (that is what Mathlib's number-field Siegel lemma
-- produces) while Roth's Lemma requires MvPolynomial sigma Z through InRothPolySet, so
-- those two never composed.  The join is made here on the Z side, which is cheaper:
-- Siegel over Z is in Mathlib and everything from step 2 onward already works over Z.
-- One O_K-linear vanishing condition is finrank Q K integer ones, so deg(alpha) comes
-- back into the count and "take m large" becomes m > deg(alpha)/(4 eps^2).
import QOU.Transcendental.MathlibExt.RothAuxiliaryInt
-- THE CHAIN CLOSES: steps 1 -> 2 -> 3 -> 4 with the coefficient rings agreeing.
-- Two pieces of glue, both small enough to be invisible and large enough to be wrong:
-- Siegel states its height bound over R while InRothPolySet wants an integer, so the
-- ceiling is taken (the only direction that is a consequence rather than an assertion);
-- and step 1 proves the index over K while step 2 consumes it over R, so it transports
-- along a real embedding -- which is a real hypothesis, being the statement that the
-- alpha_h are REAL algebraic numbers, and the composition refuses to typecheck without one.
-- THE PARAMETER SELECTION -- the one piece of the arc that CONSTRUCTS data rather
-- than composing supplied hypotheses, and the only place the "infinitely many
-- solutions" assumption is consumed.  Greedy recursion: pick a denominator past a
-- threshold, raise it to a power, pick another past THAT.  The max against a floor is
-- load-bearing -- without it a later height could land below the floor and Gamma_m's
-- two_le would fail on every index but the first.  At floor 2^F it discharges clause 3
-- as well, which is the clause that bites hardest (m = 2 needed H = 1024 for it).
import MathlibExt.RothSelection
-- The two size estimates hbound's non-circularity rests on, and which RothSelection
-- could only state: #box <= 2^{sum r_h} and ||auxMatrixInt|| <= c(K) (2B)^{sum r_h}.
-- Both constants are inert in r, so log b is LINEAR in sum r_h -- which is what lets
-- the log N on the two sides of b^{mq} <= H_0^{r_0 p} cancel.  The coordinate-vs-house
-- comparison is Mathlib's basis_repr_norm_le_const_mul_house, so the arc assumes nothing.
import QOU.Core.RothArithmetic
import QOU.Transcendental.MathlibExt.RothSiegelBound
-- The exchange between the two currencies the chain is stated in.  The selection produces
-- heights and a threshold N; roth_contradiction_of_normalisation consumes real constants
-- cH, theta, L' and one inequality.  Every conversion turns out to be a FLOOR on the heights
-- or a POWER of them below N -- exactly the selection's own parameters.  The normalisation
-- slack eta is 1/k from (H h)^k <= N, and height_le_mul_den is what makes a floor on the
-- heights serve as a floor on the DENOMINATORS, which is what hpt actually constrains.
-- Multivariate content over ℤ and the primitive part — Mathlib has Polynomial.content and
-- IsPrimitive for ONE variable only.  Half of Mahler §6's Gauss step, which is what lets the
-- induction hypothesis (about INTEGER polynomials) reach the factors of a minimum separated
-- representation (which lives over ℚ, because shortening divides by a coefficient).
import MathlibExt.SeparatedGauss
-- Applying the induction hypothesis to the x-factor: §6's Gauss makes the rational Wronskian
-- integral, RothLemmaUniform at m−1 applies to THAT, and index_C_mul carries the bound back
-- because the scaling does not move the index.  Discharges the x half of RothOperatorFamily's
-- `hres`.
import MathlibExt.RothInductionHypothesis
import HeckeTemperleyLieb.KazhdanLusztigBasis
import MathlibExt.ConcentratedColumnCollapse
import BraidKnotOctonion.StandardYoungCountInstance
import MathlibExt.LieValuedForms
import QOU.Transcendental.MathlibExt.ManifoldForms
import QOU.Transcendental.MathlibExt.ManifoldFormsPullback
import MathlibExt.ContactForms

-- The p-n interface bar structure, in three files.  `ClosedFormInterfaceFactors`
-- carries the convention-D factors f_pp = z, f_nn = z - h, f_pn and their q-bar
-- behaviour in the square-root variable; `PnInterfaceBarStructure` proves the
-- criterion (the weighted p-n factor is bar-even iff the offset is bar-odd);
-- `PnOffsetBarOddClass` measures what that criterion does and does not select.
-- All three were orphans -- outside QOU.lean's import closure, so invisible to
-- blueprint, doc-gen and every dependency walk, though still compiled by the
-- lakefile glob.  The first two predate this commit (bean qou-kljb).
import QOU.BraidsAndKnots.ClosedFormInterfaceFactors
import HeckeTemperleyLieb.RowCap
import HeckeTemperleyLieb.CrossingConvexity
import HeckeTemperleyLieb.BindingExtensivity
import QOU.BraidsAndKnots.LayoutConflict
-- `ContiguousCouplingGraph` asks `LayoutConflict`'s neighbouring question — not
-- how many couplings ONE interface admits, but which nucleon PAIRS a contiguous
-- `3A` layout can couple at all.  The answer is the path `P_A`: a generator
-- crosses two adjacent strands and blocks are three wide, so only consecutive
-- nucleons are reachable.  The binding producer needs the complete graph `K_A`
-- (one inter-nucleon letter per pair), so its word re-embeds on `3A` strands
-- only at `A <= 2`.  Bean `qou-w6x3`; measurement in
-- `computations/probes/binding_word_3A_reembedding_probe.py`.
import QOU.BraidsAndKnots.ContiguousCouplingGraph
-- `GeometricTailBound` answers "why only the leading order?" for the flavour
-- split: `(1 + h_q^3)` is the first two terms of `1/(1 - h_q^3)`, and summing
-- the whole tail moves the value by `x^2/(1-x)` -- 323x smaller than the gap it
-- would have to close.  Pure ordered-field algebra; the measurement enters only
-- as the hypothesis `K > 1`.
import HeckeTemperleyLieb.GeometricTailBound
-- `BoundedDegreeCoulomb` generalises the chain result: by the degree-sum
-- formula a graph with max degree `d` has at most `dn/2` edges, so its share of
-- the `n(n-1)/2` pairs is at most `d/(n-1)`.  Coulomb is quadratic in Z; every
-- edge set the corpus has built (chain d=2, max-contact deltahedra d=5, close
-- packing d=12) is degree-bounded, so none of them can carry it.
import QOU.BraidsAndKnots.BoundedDegreeCoulomb
-- `SymmetrySignAmGm`: a bond sum is additive in `L = -log b`, so its symmetry
-- term compares `b_pn` against the GEOMETRIC mean of `b_pp`, `b_nn` -- while the
-- construction delivers an ARITHMETIC (convex) one.  AM >= GM, so the sign is
-- backwards structurally.  The crossing weight is `1/(q^2+1)`, which is `1/2`
-- only at `q = 1`; the corpus sits at `1/2 + delta_flavour/4`, 11.7 % above it.
import HeckeTemperleyLieb.SymmetrySignAmGm
-- `ChannelRangeGrowthClass`: adding a bond MULTIPLIES the trace by `b < 1`, so
-- the native falloff is `b^d(i,j) = exp(-mu.d(i,j))` -- Yukawa in graph
-- distance.  That puts weak / strong / EM on one axis (the mediator mass) and
-- separates them by GROWTH CLASS: every `mu > 0` gives an extensive pair sum,
-- only `mu = 0` gives `Theta(n^2)`.  Also `L_pp + L_nn = 2 log [2]_q`, so the
-- three rates carry one constraint and one free parameter.
import HeckeTemperleyLieb.ChannelRangeGrowthClass
-- `BarWeightFamily`: bar invariance of the p-n interface reduces to
-- `wbar = 1 - w`, ONE equation -- and the family `w_k = q^-k/[2]_{q^k}` meets it
-- for every `k`.  The corpus's averaging rule is the `k = 0` member, pinned only
-- by the unstated assumption that `w` carries no `q`.  `w_1` is the geometric
-- mean (zero symmetry term); `k > 1` is the SEMF-signed region.
import QOU.Transcendental.HeckeTemperleyLieb.BarWeightFamily
-- `SelfConjugateRowCap`: self-conjugacy forces `ell(lambda) = lambda_1`, so the
-- fibre-dimension cap `ell <= 2` leaves exactly THREE self-conjugate shapes --
-- (1), (2,1), (2,2), all of size <= 4, and none at any level >= 5.  Relevant
-- because `mass-theory`'s Wigner energy `-Delta_W . T(T+1)/A` is built from
-- self-conjugate shadow prices at k = 4 and k = 5.
import HeckeTemperleyLieb.SelfConjugateRowCap
-- `IsospinClassSingleton`: `mass-coefficient-shadow-price-proof`'s own rule makes
-- `c(lambda) = 0` the ISOSPIN-type scaling class.  At the quartet level `n = 4`
-- that class has exactly ONE member, `(2,2)` -- so the Wigner coefficient is
-- selected rather than drawn from a menu, which is the one row of
-- `mass-formula-regime-switching-table1-data` its fit-shape QA note does not bite.
import QOU.BraidsAndKnots.IsospinClassSingleton
import QOU.MassTheory.PnInterfaceBarStructure
import QOU.MassTheory.PnOffsetBarOddClass

-- The two modules created to break the cross-sibling blocker (bean qou-lsib,
-- PR #5505): content-block `.lean` siblings live outside the package globs, so
-- they cannot import one another, and six particle files were each re-declaring
-- the same structures while `positron-knot` could not reach `Electron` at all.
-- Moving the shared declarations into the library tree fixed that -- but the
-- tree is not the build.  Nothing inside QOU.lean's closure imports either
-- module, so `lake build QOU` never compiled them and they sat in the qou-orph
-- orphan population (986 of 2257 modules); their only type-check was the
-- lean-direct run in that PR.  Wiring them here is the other half of the fix.
import QOU.BringsSurface.LocalQZetaFunction
import QOU.BringsSurface.WignerAxiom
import QOU.MassTheory.ParticleKnots

-- Same fix, same reason, a third module (bean qou-aemx follow-on).
-- `QOU/Observations/centered_hecke_variance_positive.lean` is the canonical
-- declaration for `prop:centered-hecke-variance-positive`, and nothing imported
-- it, so `lake build QOU` never compiled it.  Its block's `.md` was corrected
-- from convention C to convention D on 2026-08-09 -- withdrawing the figure
-- `Var ≈ 0.855` -- and the Lean sibling was not: it kept the C parameter, the
-- withdrawn number, and a pair of positivity axioms that under D hold only on
-- `q ∈ (1, ψ)`.  Nineteen days of drift that a compile would not have caught
-- either, since the old file type-checked fine; but an uncompiled module is one
-- nobody has reason to open.  Wiring it in at least puts it in the build.
import QOU.Observations.centered_hecke_variance_positive

-- Hook-sum / balanced-twist cluster (bean qou-si7d). Four modules that nothing
-- imported, so nothing that WALKS imports -- blueprint, doc-gen, dependency
-- analysis, an import cone rooted at `QOU` -- could see them. They were still
-- compiled: `globs = ["QOU", "QOU.+"]` (bean qou-rc7b) covers the whole tree,
-- and qou-kljb closed on exactly that finding. So this buys visibility, not
-- coverage; do not cite it as the latter.
-- `TwistUnconditional` is the one that matters. It discharges a previously
-- HYPOTHESISED hook-sum exponent in the balanced-quantum-twist result using
-- `HookSumComplete.hookSum_eq` -- a real theorem consuming a real dependency,
-- invisible to every import-walking tool until now. Importing it also reaches
-- `QOU.Common.BalancedQuantumTwist`, which nothing else imported either.
-- `HookSumGeneral` (the arm half, predecessor of `HookSumComplete`) and
-- `HookSumIdentity` (`decide`-checked small shapes) are kept rather than
-- deleted: the `decide` cases are a cheap INDEPENDENT check of an identity now
-- proved twice in general -- once over `List ℕ` and once over `YoungDiagram`
-- (`QOU.BraidKnot.HookSum`), with `HookSumRegisterBridge` proving the two equal.
-- All four verified to compile standalone before wiring (`lean` direct, EXIT=0).
import HeckeTemperleyLieb.TwistUnconditional
import HeckeTemperleyLieb.HookSumGeneral
import HeckeTemperleyLieb.HookSumIdentity
import HeckeTemperleyLieb.H2KaehlerDegrees
import QOU.MassTheory.FormalityBridgeF1
import HeckeTemperleyLieb.InterleavedWordClosures
import CompactQuantumMetrics.UniversalDifferentials
import QOU.MassTheory.CrossTermFixedPointCount
import QOU.LiftingDescent.CrossedModuleSurfaceHolonomy
import QOU.MassTheory.CrossTermOrderZeroComponentCount
import HeckeTemperleyLieb.HeckeQuadraticClassicalShadow
import HeckeTemperleyLieb.HeckeMonodromy
import QOU.MassTheory.BraidedStrands
import MathlibExt.ColourCubicDiscriminant
import QOU.MassTheory.ColourCubicDiscriminantReal
import QOU.MassTheory.FigureEightGluingFromMonodromy
import QOU.MassTheory.FiveTwoGluingFromFareyWord
import QOU.MassTheory.AffineCumulantSecondDifference
import QOU.MassTheory.FiveTwoAPolynomialFromFareyWord
import QOU.Transcendental.Nuclear.FloorRemainderFromDerivedShapeFields
import QOU.Transcendental.Nuclear.PretzelRemainderFromPtolemy
import QOU.Nuclear.PretzelLevelTwoBlockFactorization
import QOU.Nuclear.PretzelLevelTwoOrthogonality
import QOU.Transcendental.MassTheory.VolumeTranscendental
import TwistedFrobeniusHopf.BlockMeasureFromFrobeniusPairing
import HeckeTemperleyLieb.BranchingPushforwardMultiplicativity
import QOU.MassTheory.InterfaceLetterCrossingMixture
import QOU.MassTheory.CompositionFeasibilityProgram
import QOU.MassTheory.ConvolutionFlowParity
import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy
import QOU.MassTheory.DeuteronKappaThreeSixteenthsReconciliation
import QOU.MassTheory.DeuteronDescentSplit
import QOU.MassTheory.XbotBottomEdgeLemmas
import BraidKnotOctonion.DepthOneHookClassification
import BraidKnotOctonion.BringConjugationChirality
import BraidKnotOctonion.BringCoverTower
import BraidKnotOctonion.BringDescendingTower
import QOU.MassTheory.YangMillsVacuumFlat
import QOU.MassTheory.InfinitesimalPureBraid
import QOU.MassTheory.LagrangianKZIdentification
import QOU.MassTheory.KZPullbackHypothesis
import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ
import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands
import QOU.MassTheory.LagrangianKZInputs
import QOU.MassTheory.TripleCollisionResidueConstant
import QOU.MassTheory.LogPoleAtInfinityPolynomialForm
import QOU.MassTheory.BridgeADeligneGauge
import QOU.MassTheory.BridgeAHeckeFromLocalResidue
import QOU.Nuclear.NucleonSplitScale
import QOU.Transcendental.MassTheory.BridgeADeligneKZ
import QOU.Transcendental.MassTheory.BridgeAMultiplicativeIntegral
import QOU.Transcendental.MassTheory.BridgeAStokesNBody
import QOU.Transcendental.MassTheory.BridgeAColourSplit
import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import QOU.Transcendental.MassTheory.BridgeAStokesAlgebraic
import QOU.Transcendental.MassTheory.BridgeAP2Regular
import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle
import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge
import QOU.Transcendental.MassTheory.KZHolonomy.ODETransport
import QOU.Transcendental.MassTheory.KZHolonomy.SmoothGauge
import QOU.Transcendental.MassTheory.KZHolonomy.ConfConnected
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration
import MathlibExt.KZHolonomy.AlgebraicCurvatureAndBraidPerm
import QOU.MassTheory.KZHolonomy.HAdicHolonomyCutBridge
import BraidKnotOctonion.BorromeanThreeCuspNZHessian
import QOU.Nuclear.McPhailSnyderBridgeExclusion
import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
import QOU.BraidsAndKnots.NucleonWeightSpaceQTrace
import QOU.BraidsAndKnots.NucleonIdempotentModifiedTrace
import QOU.BraidsAndKnots.StrangeStrandOctet
import QOU.BraidsAndKnots.IsospinMurphyOctet
import QOU.Core.CategoricalLagrangianTwoTermBridge
import QOU.Core.CategoricalHamiltonianLegendre
import QOU.Core.ReebHamiltonianChartBridge
import QOU.Transcendental.Core.ReebHamiltonianChartBridgeReal
import QOU.Core.AffineCausalityCone
import QOU.Core.ReebWorldlineSignature
import QOU.Core.BondCubic
import QOU.Core.BoostCovarianceRigidity
import QOU.MassTheory.GPMTThreeRowCumulantBridge
import QOU.MassTheory.ThreeRowSpringerSYTDerivation
import QOU.MassTheory.H4GPMTModifiedDimensionCumulants
import QOU.EightfoldWay.USpinColemanGlashowLambdaSigma
import QOU.EightfoldWay.AlternatingChannelRowCap
import QOU.EightfoldWay.HyperchargeUniqueness
import QOU.EightfoldWay.NeutralLeptonFixesCharges
import QOU.EightfoldWay.FermiPairWedge
import QOU.EightfoldWay.HeckeSignChannelIsFermi
import QOU.EightfoldWay.MarkovTraceKeepsBothChannels
import QOU.EightfoldWay.StrandSlotSeparatesGen1
import QOU.EightfoldWay.SlotFromEvenShape
import QOU.EightfoldWay.ChiralitySignIsHyperchargeSign
import QOU.EightfoldWay.LinkingDoesNotFixCharge
import QOU.EightfoldWay.ColourSingletSelectionRule
import QOU.StandardModel.OctonionColourTripletSplitting
import QOU.StandardModel.ColourOnSingleFibreThreeStrands
import QOU.StandardModel.OctonionColourTripletComplexType
import QOU.StandardModel.GaugeHeckeCanonicalFaithfulness
import QOU.StandardModel.GaugeHeckeHookExteriorBurau
import QOU.Core.FlavouredQuantumObservableUniverse
import QOU.Core.FlavourCentralPhase
import QOU.Core.FlavourLabelCarrier
import QOU.Core.FlavourVolumeForcesDimThree
import QOU.Core.HopfTraceFormula
import QOU.Core.ExteriorQuotientNormalisation
import QOU.StandardModel.OctonionCubeRootPhase
import QOU.StandardModel.ColourTripletCommutant
import QOU.StandardModel.ColourKazhdanWenzlTwist
import QOU.StandardModel.ColourLeviA2
import QOU.StandardModel.ColourLeviGl3Action
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.StandardModel.ElectroweakSweedlerScaleAndRGThresholds
import QOU.StandardModel.ElectroweakVevFixedPointDecomposition
import QOU.StandardModel.ElectroweakVevGaps
import QOU.Transcendental.StandardModel.ElectroweakVevGapsReal
import QOU.StandardModel.NeutrinoUnknotSweedlerMassLift
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import QOU.Nuclear.CoshHolonomyAndGPMTBaseBridge
import QOU.Nuclear.SelectorPrune
import QOU.Nuclear.BringLatticeRanks
import QOU.Nuclear.CoefficientPurity
import QOU.Nuclear.GammaGammaAtom
import HeckeTemperleyLieb.HeckeBraidedCategoryScaffoldInstances
import HeckeTemperleyLieb.HeckeTowerBasicConstructionInstances
import QOU.BraidsAndKnots.KashiwaraCrystalBasicInstances
import HeckeTemperleyLieb.MarkovTraceOnHeckeInstances
import QOU.BraidsAndKnots.SpectralSequenceBasicInstances
import QOU.BraidsAndKnots.LengthSpectralSequenceH2Obstruction
import QOU.BraidsAndKnots.LengthSpectralSequenceH3
import QOU.BraidsAndKnots.LengthSpectralSequenceH4
import QOU.BraidsAndKnots.LengthSpectralSequenceH4Table
import QOU.BraidsAndKnots.LengthSpectralSequenceH4Survival
import QOU.BraidsAndKnots.LengthSpectralSequenceH3Degree2
import QOU.BraidsAndKnots.StrongAJFigureEightInstances
import MathlibExt.RSZIsoformalInterfaceInstances
import HeckeTemperleyLieb.WenzlSchurElementInstances
import BraidKnotOctonion.BringRiemannHurwitzRozanskyOhtsukiLoopTripleLinkingHopfSeifertBorelPolesTransseriesPartialConvergenceBridge
import BraidKnotOctonion.RationalStateIntegralCuspTorsionBringHomologyGoldenDilogCostinTransseriesBridge
import HeckeTemperleyLieb.R2TwistTower
import QOU.StandardModel.CliffordTraces
import QOU.StandardModel.SpinorMinkowski
import QOU.StandardModel.Su3StructureConstants
import QOU.StandardModel.SpinFlavourAxialCharge
import QOU.StandardModel.InfinitesimalPureBraid
import QOU.StandardModel.AnomalyFreeHyperchargeUniqueness
import QOU.StandardModel.HyperchargeFermatCubic
import QOU.Lichnerowicz.DolbeaultDiracSquare
import QOU.BringsSurface.BringSymmetryCharacterTable
import QOU.BringsSurface.BringDualLaplacianSpectrum
import QOU.BringsSurface.BringFirstEigenvalueCuts
import QOU.StandardModel.HopfFramingAndHirzebruchDefect
import QOU.StandardModel.DrinfeldKohnoAlgebra
import QOU.StandardModel.OddExteriorAnomalyFreedom
import QOU.StandardModel.OddStrandsForceChirality
import QOU.StandardModel.StrandCountFromBring
import QOU.StandardModel.StrandChargesAreHolomorphicDifferentials
import QOU.StandardModel.BringTwistFlipsHypercharge
import QOU.StandardModel.HyperchargeSignIsBringOrientation
import QOU.StandardModel.BraidChiralityBlindToHyperchargeSign
import QOU.StandardModel.HyperchargeWittClass
import QOU.StandardModel.HyperchargeZ16Count
import QOU.StandardModel.AnomalyInvertibleClassLeptonNumber
import QOU.MassTheory.AnnularLabelStrandCount
import QOU.QuantumGroup.FormalProjectiveCayleyTower
import QOU.QuantumGroup.CayleyBranchCuts
import QOU.QuantumGroup.PodlesStrongGrading
import QOU.QuantumGroup.PodlesSpinorModule
import QOU.QuantumGroup.PodlesSpinorDirac
import QOU.QuantumGroup.GaloisOuterSwap
import QOU.QuantumGroup.CayleyArgWrap
import QOU.Transcendental.QuantumGroup.ArgLikeArg
import QOU.QuantumGroup.QuantumPlaneFrobenius
import QOU.QuantumGroup.GreitherPareigisDegreeThree
import QOU.StandardModel.QuarkHyperchargeFromDeterminant
import QOU.StandardModel.CharacterCompletenessTable
import QOU.StandardModel.Sl5BrokenRoots
import QOU.StandardModel.MatterHalfFromParity
import QOU.StandardModel.NeutralVLineSearch
import QOU.StandardModel.HyperchargeWittOrientation
import QOU.StandardModel.StrandsAreBringEllipticQuotients
import QOU.StandardModel.BringConjugationOnGm
import QOU.StandardModel.ColourStrandCount
import QOU.StandardModel.OrderTwentyFourSubgroupsArePointStabilisers
import QOU.StandardModel.ComplexVolumeSignPlacement
import QOU.StandardModel.QuarkWordMassDeterminant
import QOU.StandardModel.QuarkTopRowFromWeightSymmetry
import QOU.Confinement.HopfElectronTwoTermMass
import QOU.Nuclear.LeptonTwoTermStokesCovariance
import QOU.BraidsAndKnots.HeckeWeightSpaceSymmetry
import QOU.Transcendental.Nuclear.CrossNucleonPairWedderburnZRemoval
import QOU.Nuclear.EntangledLeptonPairTrace
import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy
import QOU.Nuclear.ChargeSectorWeights
import QOU.Nuclear.ChargeSectorLogEnergy
import QOU.Nuclear.ElectronChargeSectorTrace
import QOU.Nuclear.NormalFormLengthInvariants
import QOU.Nuclear.ParityMapCandidates
import QOU.Confinement.BetaEntangledSectorTrace
import QOU.Confinement.CartanEnergyTransport
import QOU.Confinement.ChargedCurrentW
import QOU.Confinement.DecayGammaGammaFourStrand
import QOU.Confinement.PhotonPairPolygon
import QOU.Confinement.ChainTransfer
import QOU.Confinement.ChainLocalDP
import QOU.Transcendental.Confinement.BondRuleGeneralN
import QOU.Confinement.ChainILPOptimum
import QOU.Confinement.ThreeStrandLadderCharacter
import QOU.Confinement.KIndependenceNearOne
import QOU.Confinement.PhotonVertexCubic
import QOU.Confinement.PhotonVertexSiteRule
import QOU.Confinement.ElectronHalfTwistDressing
import QOU.Confinement.GamowTellerSpin
import QOU.Confinement.HyperchargeGradingNoGo
import QOU.Confinement.IsospinRaisingRoundTrip
import QOU.Confinement.LeptonStrandPremise
import QOU.Confinement.NucleonStateWeightedSelection
import QOU.Confinement.PhotonColourWeightConstraints
import QOU.Confinement.T35WeakVertexTrace
import QOU.Confinement.TPlusChargedCurrentElement
import QOU.Confinement.WeakScaleFactorisation
import QOU.Confinement.YukawaStrandOrder
import QOU.Confinement.YukawaTypeStrength
import MathlibExt.SL2ChebyshevTrace
import QCalculus.ThomaeJacksonCalculus
import MathlibExt.LorentzBoostPhase
import TwistedFrobeniusHopf.TwistedAmbidextrousAdjunction
import CompactQuantumMetrics.OqSU2ModularNakayama
import QOU.BringsSurface.DescentComptonOrthogonalSplit
import TwistedFrobeniusHopf.FrobeniusSchurExpectationCancellation
import QOU.StandardModel.SixStrandClusterChargeGellMannNishijima
import QOU.Nuclear.BorromeanFlavourPivotalUnification
import QOU.Nuclear.ThomaeJacksonCoulombAndAlphaTunneling
import QOU.Transcendental.Nuclear.ThomaeJacksonCoulombAndAlphaTunnelingReal
import QOU.Nuclear.ChargedCurrentChiralitySelection
import QOU.StandardModel.TorusLinkElectroweakSchurRatio
import QOU.StandardModel.BringPrymRiemannRochGenerations
import QOU.MassTheory.ComptonHarmonicOscillatorSlaterRatios
import QOU.StandardModel.BringGenerationSplitAndCKMTexture
import QOU.StandardModel.S3CirculantKoideTraceIdentity
import QOU.StandardModel.BringThreeGenerationsAndTauSatellite
import QOU.StandardModel.KoideSingletDoubletEquipartition
import QOU.EightfoldWay.AmphichiralHolonomyIsSelfDual
import QOU.EightfoldWay.AnsatzContentDichotomy
import QOU.EightfoldWay.CircleBundleBettiObstruction
import QOU.EightfoldWay.DecupletEqualSpacing
import QOU.EightfoldWay.DualityIntertwinerIsHermitianForm
import QOU.EightfoldWay.FibreFunctorDimensionNotCategorical
import BraidKnotOctonion.G2FrameDimensions
import QOU.EightfoldWay.GellMannOkuboIdentity
import QOU.EightfoldWay.GellMannOkuboSecondOrder
import QOU.EightfoldWay.FlavourFundamentalMultiplets
import QOU.EightfoldWay.MurphyOctetQDeformedGmo
import QOU.EightfoldWay.SpinMultiplicityThreeUnique
import QOU.EightfoldWay.BraidAbelianGradings
import QOU.EightfoldWay.FiniteFlavourCandidates
import HeckeTemperleyLieb.HeckeBraidingNonSymmetric
import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit
import QOU.EightfoldWay.MesonRatioSelectionStatus
import QOU.EightfoldWay.ParabolicPairFamily
import QOU.EightfoldWay.TorusGenusIndexReading
import QOU.EightfoldWay.MesonEmEndpointNotQDim
import QOU.EightfoldWay.MesonTwelveDimChannels
import QOU.EightfoldWay.MesonLabelEmbeddings
import QOU.EightfoldWay.MesonJonesTraceUnitRatio
import QOU.EightfoldWay.MesonFusionReadingNotSelected
import QOU.EightfoldWay.MirrorSwapCompatibility
import QOU.EightfoldWay.NonetMixingUnconstrained
import QOU.EightfoldWay.ObstructionArithmeticCore
import HeckeTemperleyLieb.OcneanuTwoThreeNotProportional
import QOU.EightfoldWay.Sym2GateComplexType
import QOU.EightfoldWay.Sym2GateMultiplicity
import QOU.EightfoldWay.SymSquareHolonomyIsRealType
import QOU.EightfoldWay.TraceSplitting
import QOU.EightfoldWay.WeylInvarianceQDeformation
import QOU.EightfoldWay.MesonOctetTracelessSplit
import QOU.EightfoldWay.SymmetricChannelDimension
import QOU.Nuclear.CoulombIsospinChannel
import QOU.Nuclear.CoulombRingLedger
import QOU.Nuclear.CoulombRingMu
import QOU.Nuclear.CoulombBlockSize
import QOU.Nuclear.T3BondCountStrandReuse
import QOU.Nuclear.ClosedShellOscillatorIdentity
import QOU.Nuclear.IsospinCountLogShape
import QOU.Nuclear.CoulombPairCountRho
import QOU.Nuclear.TransferMatrixNoSurfaceTerm
import QOU.Nuclear.BondH4Additivity
import QOU.Nuclear.IsobaricBetaWritheCoulombStep
import QOU.Nuclear.TransferMatrixGroebnerAndValleyDemand
import QOU.StandardModel.ElectroweakConditionalDischarge
import QOU.StandardModel.AlphaEmConditionalReduction
import QOU.StandardModel.AlphaEmBlochCatalanConditionalDischarge
import QOU.Transcendental.StandardModel.AlphaEmBlochSuslinRealBridge
import QOU.Transcendental.StandardModel.AlphaEmDysonChain
import QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive
import QOU.Transcendental.StandardModel.AlphaEmFormCDefectPositivity
import QOU.Transcendental.StandardModel.AlphaEmFormBIsZeroDefectFormC
import QOU.Transcendental.StandardModel.AlphaEmFormBQedTwoLoopComparison
import QOU.Core.AlphaEmFormBFormCAlgebra
import QOU.Core.InnerRadiativeBoxAlgebra
import QOU.Core.TwoStageFunctionalAdd
import QOU.Transcendental.MassTheory.DeltaB3DilogIntegral
import QOU.MassTheory.PhysicsProofGapsClosure
import QOU.Observations.NVTowerDepthNinetyBridge
import QOU.Core.QFaithfulObservableUniverseWitness
import QOU.BraidsAndKnots.AdjointTorsionSaddlePrefactors
import QOU.FluidDynamics.DECYekutieliStokes
import QOU.FluidDynamics.BringTessellationNonAbelianStokes
import QOU.BraidsAndKnots.LayeredFlipPtolemyStokes
import QOU.StandardModel.OqSU2HaarYukawaAndPodlesHiggs
import QOU.BraidsAndKnots.FigureEightPachnerAndJetTranscendence
import BraidKnotOctonion.HeckeJucysMurphySymmetricCenter
import QOU.StandardModel.LeptonFramedGNSAndStrainOrder
import QOU.Observations.LeptonTwoColourHabiroRatio
import QOU.StandardModel.KoideFiniteQSectorDriftExclusion
import BraidKnotOctonion.IntegralSeminormalJucysMurphy
import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.Core.GradedVolumeTowerFiltration
import HeckeTemperleyLieb.SchurElementQFactorialProduct
import QOU.Core.StagedSurrealLawvereCut
import QOU.Core.SternBrocotCut
import QOU.Core.HomogeneousLawvereEudoxusSurreal
import QOU.Core.YoungDiagramCellsBridges
import QOU.Core.HookLengthAndContentCompleteBridges
import QOU.Nuclear.QBetaCosResummationAndBoostD
import QOU.Core.AllOrdersSaddleAndGenericKnotCuts
import MathlibExt.CategoricalPolyJets
import QOU.Core.QBesselAndQJacobiPerturbationJets
import QOU.Nuclear.URungCasoratianAndH4Leakage
import QOU.Nuclear.TwoRowFrobeniusPullbackWeights
import QOU.BringsSurface.BringFourValentUqLatticeGauge
import QCalculus.CyclicFaddeevZeta4RingBridge
import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
import BraidKnotOctonion.FourOneQZeilbergerBarParity
import QOU.MassTheory.RingEnergyDlogJetPairCancellation
import QOU.Transcendental.MassTheory.DilogPartBAECapstone
import QOU.Core.CatalanConstantTermPeriodResidues
import QOU.MassTheory.GradedBindingFunctionalPairTerm
import QOU.MassTheory.UICPerBlockLogPairTerm
import QOU.EightfoldWay.MesonH4StrandPairAndUvGate
import QOU.Transcendental.StandardModel.ElectroweakGmPeriodZeroModeScaleReal
import QOU.Transcendental.EightfoldWay.MesonTwoGateConditionalBridgeReal
import QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge
import MathlibExt.MotivicPeriodFiltration
import QOU.Core.GrothendieckPeriodConjecture
import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
import QOU.Core.UqSl2HochschildComplex
import QOU.BraidsAndKnots.StateIntegralResidueHolomorphicBlocks
import QOU.Core.HuygensTautochroneAndAbelCatalanBridge
import QOU.Nuclear.QBetaSixStrandHaarCatalanSynthesis
import QOU.Core.GaroufalidisZagierTorsionDenominators
import QOU.Core.FigureEightBorelDividedPower
import QOU.Core.FigureEightFormalSaddleSeries
import QOU.Core.FigureEightFormalSaddleChecks
import QOU.Core.FigureEightCriticalPoints
import QOU.Core.FigureEightGevreyMajorants
import QOU.Core.FigureEightGevreyVertices
import QOU.Core.FigureEightGevreyExponential
import QOU.Core.FigureEightGevreyInduction
import QOU.Core.FigureEightGevreyBound
import BraidKnotOctonion.jet_convergence_classical_limit
import QOU.BraidsAndKnots.FourOneAJSaddleParityAndConvDRung
import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal
import QOU.Transcendental.MassTheory.GrothendieckPeriodDownstreamConjectures
import QOU.EightfoldWay.HeckeMarkovWenzlConjectureBridges
import QOU.Transcendental.Confinement.WedderburnCatalanConfinementBridge
import QOU.InformationTheory.QGLPolyJetAndBringGaugeBridges
import QOU.BringsSurface.QRHExplicitFormulaAndReebPeriodicity
import QOU.Transcendental.BringsSurface.QRHReebPeriodicityAndExplicitTail
import QOU.Core.SurrealInfinitesimalTautochroneAndDyadicCuts
import QOU.Observations.QBirchSwinnertonDyer
import QOU.BringsSurface.HqBiFiltration.BiFiltration
import QOU.FluidDynamics.kelvin_dispersion_derivation
import QOU.BraidsAndKnots.HabiroJetGsFiltrationBridge
import QOU.Core.HyperbolicVolumeAndPeriodConjectureBridge
import QOU.BringsSurface.BringTetraplecticMotivicBridge
import MathlibExt.DividedPowerHurwitzRing
import MathlibExt.HurwitzBessel
import QOU.Core.DenominatorFreeCommRingFormulations
import QOU.InformationTheory.QGameOfLife
import HeckeTemperleyLieb.BeasleyWittenHeckeModularCorroboration
import QOU.Confinement.lp_dual_stability
import QOU.Confinement.AtomicAndHadronicLpStabilityCommRing
import QOU.Core.AtomicLpStabilityRealBridge
import QOU.BraidsAndKnots.SkeinResolutionObstruction
import QOU.BraidsAndKnots.FrobeniusSelfDualityForcesLPDualExtraction
import QOU.BraidsAndKnots.SpinInvolutionLPDualInvariance
import QOU.Core.ObservableSubcategory
import QOU.BraidsAndKnots.CompoundBetaShellCalibration
import QOU.MassTheory.BreitWheelerPairProduction
import QOU.InformationTheory.HorizonFunctor
import QOU.InformationTheory.CMBFunctor
import QOU.Observations.BlowupCalculus
import QOU.MassTheory.CategoricalMassMarkov
import QOU.BraidsAndKnots.BraidTwistFlip
import QOU.Confinement.ColorTubeFibers
import QOU.BraidsAndKnots.MagicShellCouplingKappa
import QOU.BraidsAndKnots.MuPGZDescendantConditional
import QOU.StandardModel.NeutronInnerCharges
import QOU.Core.LatticeBasisChange
import QOU.Core.BinomialProductDiv
import QOU.MassTheory.QMomentum
import QOU.BraidsAndKnots.IsotopeKnot
import QOU.StandardModel.Su2Generators
import QOU.MassTheory.TypedGarsideElement
import QOU.MassTheory.QValueTransition
import QOU.MassTheory.TransferMatrixOperator
import QOU.MassTheory.QuarkAntiquarkProduction
import QOU.BraidsAndKnots.InterfaceComposition
import QOU.Core.Intent
import QOU.StandardModel.QuaternionicSpectralResolvents
import QOU.Observations.ElectronShellCapacity
import QOU.BringsSurface.QVonMangoldtFunction
import QOU.Nuclear.DilogarithmSaddleOscillatorScaleAndStokesK4
import QOU.BringsSurface.BringLiftingObstructionRoutes
import QOU.BraidsAndKnots.ConfinementLevelFiltration
import QOU.MassTheory.ClassicalTraceFloor
import QOU.MassTheory.ClassicalTraceFloorParity
import QOU.InformationTheory.GeometryOfIncompleteness
import QOU.Confinement.RungSelection
import QOU.BraidsAndKnots.HeckeAnyonicSubstrate
import QOU.Confinement.operator_selection_lp
import QOU.Confinement.ConfinementLPHomogeneity
import BraidKnotOctonion.LevelLocalPathSumSupport
import QOU.BraidsAndKnots.ConfinementLevel
import QOU.BraidsAndKnots.DressedParticle
import QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical
import QOU.MassTheory.AlphaEmTwoLoopC2InvariantSet
import QOU.Confinement.demand_stability
import BraidKnotOctonion.Vassiliev.BraidSingularSetup
import BraidKnotOctonion.Vassiliev.DrinfeldKohnoBraidToChordJet
import QOU.Transcendental.MathlibExt.SerreCubePairBridge
import QOU.Transcendental.MassTheory.JetOrderColumnExtensionAndAlgDep
import QOU.FluidDynamics.CrowInstabilityDispersion
import QOU.Core.QCltQBesselAndLittleQJacobiBridge
import MathlibExt.GerbeCentralExtensionAndCocycleComparison
import QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge
import QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal
import QOU.Molecular.AtomicBraidTraceFactorization
import QOU.StandardModel.FramedBraidRibbonTwistHypercharge
import QOU.InformationTheory.GradedGodelCompletenessAndInnerOuterCA
import QOU.Core.OntologicalTranscriptionAndCountingTower
import QOU.Observations.LocalInfinitesimalJetAndHaloRigidity
import QOU.QGeometricLanglands.QOperHeckeCommRingAndSkyscraper
import QOU.Transcendental.Observations.HyperrealStandardPartAndLimitBridge
import QOU.Confinement.NucleonConventionDPositivity
import QOU.InformationTheory.AdiabaticBoundaryObservationalUncertainty
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity
import QOU.Core.QIntegerConventionBridge
import QOU.Nuclear.TetrahedralAlphaSimplexCoordination
import MathlibExt.CechH2ColimitAndBundleClassification
import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift
import MathlibExt.HbarQCanonical
import HeckeTemperleyLieb.MalcevQuillenAndJucysMurphyDeformation
import QOU.Nuclear.NucleusFlavourRankOneLedger
import MathlibExt.StackGerbeCentralExtensionTheorem417
import MathlibExt.MagnusChenAndAssociatorConjugation
import HeckeTemperleyLieb.HookSquareContentAndMayaPolynomial
import HeckeTemperleyLieb.HeckeBraidedMonoidalCategory
import HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter
import MathlibExt.BlochSuslinAndGoncharovB3
import QOU.BringsSurface.BringNewtonIdealAndConductor50Arithmetic
import QOU.Transcendental.BringsSurface.LogTraceCharacterisation
import QOU.Transcendental.BringsSurface.LogUniquenessContinuous
import QOU.Transcendental.BringsSurface.LogUniquenessMonotone
import QOU.Transcendental.BringsSurface.LogUniquenessNeedsRegularity
import QOU.QBeta.ClaspTrace
import QOU.Nuclear.ProjectorBridgeTraces
import QOU.Nuclear.PivotVertexCommutation
import QOU.Transcendental.QBeta.EigenphaseAlgebraicNoGo
import QOU.Transcendental.Nuclear.ProjectorBridgeOrdering
import QOU.Nuclear.WeightSpaceWordIsospin
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
import QCalculus.FigureEightRotated3DIndexConvention
import MathlibExt.HochschildChainComplexAndHKR
import HeckeTemperleyLieb.FramedTangleAndReshetikhinTuraevFunctor
import QOU.Nuclear.EpCanonicalB3HeckeObstruction
import QOU.AppendixSurreals
import QOU.GrothendieckChern
import QOU.Interactions
import QOU.MathlibExt.OctonionDerivations
import QOU.MathlibExt.PL
import QOU.MathlibInfra.ConfinementLayerTower
import QOU.Photon
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
import HeckeTemperleyLieb.DeterminantalMayaBesselDepoissonization
import QOU.BraidsAndKnots.HookEvenPowerContentAndA2Bounds
import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification
import QOU.MassTheory.H4GPMTCumulantRatio
import QOU.MassTheory.ThreeRowSpringerFintypeAndBraidTwist
import QOU.EightfoldWay.BaryonOctetDiquarkGmoDerivation
import QOU.Nuclear.SecondOrderGPMTCabledAlphaAndCarbon12
import QOU.MassTheory.GeneralKGPMTGeneratingFunctionAndPadeResummation
import QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis
import QOU.Transcendental.MassTheory.NZVolumeInteriorMax
import HeckeTemperleyLieb.DominanceIsBruhat
import HeckeTemperleyLieb.Mathas37TranspositionSelectionRule
import MathlibExt.HochschildCochainCupAndGerstenhaber
import QOU.FluidDynamics.q_ns_peter_weyl_haar_complete
import QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal
import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville
import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge
import QOU.Transcendental.MassTheory.BranchIntegerPinning
import QOU.Transcendental.MassTheory.MarginalRatioExtensivity
import QOU.Transcendental.MassTheory.MassVolDensity
import QOU.Transcendental.MassTheory.SaddleOffsetZeroCut
import QOU.Transcendental.MassTheory.FiveTwoOffset.ESum
import QOU.Transcendental.MassTheory.FiveTwoOffset.Tower
import QOU.Transcendental.MassTheory.FiveTwoOffset.Zero
import QOU.Transcendental.MassTheory.LeptonBundleNahmTauSelector
import QOU.MassTheory.InteractionFactorAlgebraicCore
import QOU.MassTheory.TorusInflection
import QOU.Transcendental.MassTheory.TorusInflectionReal
import QOU.MassTheory.tau_leptonic_universality
import QOU.Transcendental.MassTheory.TauLeptonicUniversalityReal
import QOU.Transcendental.MassTheory.KappaWritheAsymptote
import QOU.Transcendental.MassTheory.LinearChainBondFactorization
import QOU.Transcendental.MassTheory.BalancedKernelConfluence
import QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal
import QOU.Transcendental.MassTheory.BalancedKernelTightness
import QOU.Transcendental.MassTheory.KZUnitModulusPrune
import QOU.Transcendental.MassTheory.ConvolutionFlowFibre
import HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge
import QOU.Transcendental.Nuclear.BarOddLadderShape
import QOU.Transcendental.Nuclear.LeverLogDerivative
import QOU.Transcendental.Nuclear.EigenphaseCarrierClassicalLimit
import QOU.Transcendental.Nuclear.CosineParametrisationUnfalsifiable
import QOU.Nuclear.ToroidalHarmonicsBasis
import QOU.Transcendental.Nuclear.InterfaceScalarReal
import QOU.Transcendental.Nuclear.ToroidalHarmonicsBasisReal
import QOU.Transcendental.Nuclear.WeightSpaceNucleonReal
import QOU.Transcendental.Nuclear.E0WeightCandidatesReal
import QOU.Transcendental.MathlibExt.GaussianThetaSum
import QOU.Transcendental.MathlibExt.GaussianShearIntegral
import QOU.Transcendental.MathlibExt.StirlingRobbins
import QOU.Transcendental.MathlibExt.TrapezoidRule
import QOU.Transcendental.MathlibExt.CorrectedTrapezoid
import QOU.Transcendental.MathlibExt.CompositeEulerMaclaurin
import QOU.Transcendental.MathlibExt.SinCubeBounds
import QOU.Transcendental.MathlibExt.TaylorRemainder
import QOU.Transcendental.MathlibExt.GaussianSumBounds
import QOU.Transcendental.MathlibExt.GaussianSumBound
import QOU.Transcendental.MathlibExt.GaussianThetaBound
import QOU.Transcendental.MathlibExt.GaussianTiltedSum
import QOU.Transcendental.MathlibExt.GaussianTailBound
import QOU.Transcendental.MathlibExt.RothIndexGap
import QOU.Transcendental.MathlibExt.RothContradiction
import QOU.Transcendental.MathlibExt.RothNormalisation
import QOU.Transcendental.MathlibExt.RothIntegerChain
import QOU.Transcendental.MathlibExt.RothFinalAssembly
import MathlibExt.H4VertexEnergy
import QOU.Transcendental.MathlibExt.H4VertexEnergyReal
import QOU.Transcendental.MathlibExt.GaussianWindowSumReal
import QOU.Transcendental.MathlibExt.ComplexGaussianSumNonCancellation
import QOU.Transcendental.MathlibExt.StirlingUpperBound
import QOU.Transcendental.MathlibExt.CoshCosSeparation
import QOU.Transcendental.MathlibExt.ExponentialGrowthRate
import QOU.Transcendental.BringsSurface.ChartStep
import QOU.Transcendental.BringsSurface.IdentityTheorem
import QOU.Transcendental.StandardModel.StrongCPWritheCancellationAndStringTension
import QOU.Transcendental.BringsSurface.BringLatticeSpanReal
import QOU.Transcendental.StandardModel.QuaternionicElectroweakReal
import QOU.Core.Infra
import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.Transcendental.MassTheory.SchwingerMeasureShape
import QOU.Transcendental.MassTheory.SegmentCollisionDatum
import QOU.Transcendental.MassTheory.SlotSinhHornSplit
import QOU.Transcendental.MassTheory.HornRepackReal
import QOU.Transcendental.MassTheory.SlotRealEvaluation
import QOU.Core.SlotCoeffBounds
import QOU.Transcendental.BringsSurface.BringUTContactChirality
import QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant
import QOU.Transcendental.StandardModel.Su3Su2U1Z6ComplexGroupIso
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal
import QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal
import QOU.Transcendental.EightfoldWay.MesonKaonPionSchwingerBridge
import QOU.Transcendental.StandardModel.QuaternionicSpectralResolventsReal
import QOU.BraidsAndKnots.HAdicDrinfeld.Sl2HeckeAndMassTrace
import QOU.Transcendental.MassTheory.IntraOrderingInvariance
import QOU.Transcendental.MassTheory.FreeEnergyReadingIsSigned
import QOU.Transcendental.MassTheory.A4InterfaceMagnitude
import QOU.Transcendental.MassTheory.BlockMeasureBindingFormArchimedean
import QOU.Transcendental.MassTheory.RelativeReebDatum
import QOU.Transcendental.MassTheory.KohnoTwoPoint

-- Batch W3b QOU/BraidsAndKnots transcendental strangulation (qou-dk7p)
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.KeystoneN5LevelSixSuffices
import QOU.Transcendental.BraidKnotOctonion.BringTrilogImaginaryTateRational
import QOU.MassTheory.HahnExtonSecondOrder
import QOU.MassTheory.BindingGenfunQDifference
import QOU.Transcendental.BraidKnotOctonion.BringTrilogImaginarySineSeries
import QOU.Transcendental.BraidKnotOctonion.Cl3Zeta5HalfOrbitReal
import QOU.BraidsAndKnots.QBetaPerBlockChiClosedForms
import QOU.BraidsAndKnots.QBetaCanonicalMarkovWeightsInstance
import QOU.BraidsAndKnots.QBetaDeltaTauSurrogateOrder2
import QOU.BraidsAndKnots.SubstrateEWHypotheses
import QOU.BraidsAndKnots.HiggsCategoricalMassFormula
import QOU.BraidsAndKnots.mobius_frobenius_kernel
import QOU.BraidsAndKnots.nsi_q_deformed_kernel
import QOU.BraidsAndKnots.eigenvalue_product_expansion
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryFibreTowerBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound
import QOU.Transcendental.BraidsAndKnots.BringFiberActionInstance
import QOU.Transcendental.BraidsAndKnots.BarSymmetricBarAntiSymmetricIdentities
import QOU.Transcendental.BraidsAndKnots.BindingScaleCandidates
import QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation
import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading
import QOU.Transcendental.BraidsAndKnots.QBetaQStarClosedFormExclusion
import QOU.Transcendental.BraidsAndKnots.TwoRoutesProtonMass
import QOU.Transcendental.BraidsAndKnots.WeakVertexCouplingNormalisationArchimedean
import QOU.Transcendental.BraidsAndKnots.YoungDiagramKernelA2MomentSkeleton
import QOU.Transcendental.BraidsAndKnots.RationalAssociator.ZetaCoefficients
import QOU.Transcendental.BraidsAndKnots.DeltaLambdaSignRuleReal
import QOU.Transcendental.BraidsAndKnots.InterNucleonChannelColorTubeReal
import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal
import QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal
import QOU.Transcendental.BraidsAndKnots.WignerSU4FromSpinIsospinReal
import QOU.Transcendental.BraidsAndKnots.MobiusFrobeniusKernelReal
import QOU.Transcendental.BraidsAndKnots.NsiQDeformedKernelReal
import QOU.Transcendental.BraidsAndKnots.EigenvalueProductExpansionReal
import QOU.Transcendental.QCalculus.PhiBFibreExtension
import QOU.Transcendental.MassTheory.SWGaussianLogNormalMoments
import QOU.Transcendental.MassTheory.TropicalClassTransportReal
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison
import QOU.Transcendental.MassTheory.TwoBodyInterfaceBondReal

-- Batch W3d Nuclear / Confinement / ToricConicOpt transcendental strangulation (qou-dk7p)
import QOU.Nuclear.MBetaV21Spectrum
import QOU.Nuclear.OptionELevelAcceptanceTest
import QOU.Nuclear.StrandWeightSplit
import QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal
import QOU.Transcendental.ToricConicOpt.EDMultiplierReal
import QOU.Transcendental.Confinement.FigureEightVolumeBridgeReal
import QOU.Transcendental.Confinement.MostowRigidityReal
import QOU.Transcendental.Confinement.WeakChiralityRootLabelReal
import QOU.Transcendental.Confinement.WedderburnMassFormulaReal
import QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal
import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal
import QOU.Transcendental.Nuclear.NucleonSplitSingleElementReal
import QOU.Transcendental.Nuclear.E0WeightAllWordsReal
import QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal
import QOU.Transcendental.Nuclear.MBetaV21SpectrumReal
import QOU.Transcendental.Nuclear.OptionELevelAcceptanceTestReal
import QOU.Transcendental.Nuclear.StrandWeightSplitReal
import QOU.Transcendental.Nuclear.LogFormUniqueness
import QOU.Transcendental.Nuclear.MeromorphicSameOrder
import QOU.Transcendental.Nuclear.N1FactorUniqueness
import QOU.Transcendental.Nuclear.NucleonSplitGibbsCoulomb
import QOU.Transcendental.Nuclear.TwoChannelTotalBindingFloor
import QOU.Core.UniversalRMatrixPentagonBridge
import QOU.BraidsAndKnots.HabiroAdicCutAndHahnTransseriesError
import QOU.Observations.QCltTouchardRiordanMarkovTower
import QOU.MassTheory.MTower.ChebyshevStates
import QOU.MassTheory.MTower.ColourFidelity
import QOU.MassTheory.MTower.ChainChartRecursion
import QOU.MassTheory.MTower.ChainChartFactorisation
import QOU.MassTheory.MTower.FilteredLocality
import QOU.MassTheory.MTower.CableCut
import QOU.MassTheory.MTower.CableSymmetriser
import QOU.MassTheory.MTower.CableSymmetriserTrace
import QOU.MassTheory.MTower.CableSymmetriserEq
import QOU.MassTheory.MTower.CableSymmetriserWeight
import QOU.MassTheory.MTower.ColourAntisymmetriser
import QOU.MassTheory.MTower.LocalityRenewal
import QOU.MassTheory.MTower.PressureDepth
import QOU.MassTheory.MTower.TwoRowDepth
import QOU.MassTheory.MTower.RenewalTail
import QOU.MassTheory.MTower.TruncationRenewal
import QOU.MassTheory.MTower.ColourWalkSortedWords
import QOU.MassTheory.MTower.ColourWeightFromTrace
import QOU.MassTheory.MTower.CentreChartVsTrace
import QOU.MassTheory.MTower.CentreTraceChart
import QOU.MassTheory.MTower.ClassCutChart
import QOU.MassTheory.MTower.ColourWeightWenzl
import QOU.MassTheory.MTower.CableTransferCut
import QOU.MassTheory.MTower.SlotDividedPower
import QOU.MassTheory.MTower.ContactSpectralFunctional
import QOU.MassTheory.MTower.LogDetSubmodular
import QOU.MassTheory.MTower.FaceTerms
import QOU.MassTheory.MTower.FramingLevels
import QOU.MassTheory.MTower.HalfRatioState
import QOU.MassTheory.MTower.SlotBarCovariance
import QOU.MassTheory.MTower.SlotOrigin
import QOU.MassTheory.MTower.SlotStatisticTAdic
import QOU.MassTheory.MTower.SplayDefect
import QOU.MassTheory.MTower.SuqHaar
import QOU.MassTheory.MTower.SuqStatesUpstream
import QOU.MassTheory.MTower.SymmetricRunTail
import QOU.Transcendental.Core.QExpEntire
import QOU.Transcendental.LiftingDescent.tm_dilogarithm_evaluation
import QOU.Transcendental.QCalculus.QuantumDilogarithmReal
import QOU.Transcendental.QCalculus.TowerUrsellConnectedReal
import QOU.Transcendental.QCalculus.MTowerPrefactorReal
import QOU.Transcendental.QCalculus.QDilogCoeffHasSumReal
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal
import QOU.Transcendental.MassTheory.MTower.ColourTailBoundReal
import QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal
import QOU.Transcendental.MassTheory.MTower.PressureDepth
import QOU.Transcendental.MassTheory.MTower.TruncationRenewal
import QOU.Transcendental.MassTheory.MTower.TwoRowDepth
import QOU.Transcendental.MassTheory.MTower.LogDetSubmodularReal
import QOU.Transcendental.MassTheory.MTower.FaceTermsReal
import QOU.Transcendental.MassTheory.MTower.FramingLevelsReal
import QOU.Transcendental.MassTheory.MTower.HalfRatioStateReal
import QOU.Transcendental.MassTheory.MTower.SlotOriginReal
import QOU.Transcendental.MassTheory.MTower.SuqHaarReal
import QOU.Transcendental.MassTheory.MTower.SuqStatesReal
import QOU.Transcendental.MassTheory.MTower.SymmetricRunTailReal
import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal
import QOU.Transcendental.MassTheory.MTower.MassiveKenyonChainReal
import QOU.Transcendental.MassTheory.MTower.TriangularStripReal
import QOU.Transcendental.BraidKnotOctonion.GenusFourFromGermStabilisersReal
import QOU.Transcendental.MathlibExt.AlternatingZetaTwoReal
import QOU.Transcendental.MathlibExt.CechChernClassReal
import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal
import QOU.Transcendental.MathlibExt.EDCoherentLocalityReal
import QOU.Transcendental.MathlibExt.GermStabiliserCyclicReal
import QOU.Transcendental.MathlibExt.MeromorphicPuncturedBoundedReal
import QOU.Transcendental.MathlibExt.PeriodicDenseReal
import QOU.Transcendental.InformationTheory.QCollatz
import QOU.Transcendental.Core.KnotFactorFrobeniusPairing
import QOU.Transcendental.CompactQuantumMetrics.SDPStrongDuality
import QOU.Transcendental.Observations.DeBroglieBoostedReebPhase
import QOU.Core.ProtonMassEMSignBlock
import QOU.Core.QAnalysisUniquenessCounterexamples
import QOU.Core.observation_energy
import QOU.Observations.h2_lp_dual_binding
import QOU.Transcendental.CompactQuantumMetrics.AlgebraicGnsEmbeddingReal
import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal
import QOU.Transcendental.Core.QBetaEnergyDictionaryReal
import QOU.Transcendental.Core.observation_energyReal
import QOU.Transcendental.InformationTheory.ComputationalHorizonReal
import QOU.Transcendental.InformationTheory.HeckeLogDecompositionReal
import QOU.Transcendental.LiftingDescent.MultiplicativeIntegralCurvature
import QOU.Transcendental.Observations.CasimirEpsilonVacuumReal
import QOU.Transcendental.Observations.ConjecturesReal
import QOU.Transcendental.Observations.CrossingDiscriminantThetaFree
import QOU.Transcendental.Observations.DiophantineBirthdayReal
import QOU.Transcendental.Observations.EnergyScaleMap
import QOU.Transcendental.Observations.QVolumeCarrier
import QOU.Transcendental.Observations.collatz_three_forms
import QOU.Transcendental.Observations.collatz_three_forms_bridge
import QOU.Transcendental.Observations.h2_lp_dual_bindingReal
import QOU.MassTheory.MTower.H4Octet
import QOU.Core.FunctorialQOUModelsAndNaturality
import MathlibExt.Electrical.CartanMaxwellContinuumLimit
-- Child Bean C (qou-h8wz / epic qou-ijm3): Kron-Groebner elimination & SU_q(2) electrodynamics
import MathlibExt.Electrical.KronGroebnerElimination
import QOU.Core.Suq2NetworkElectrodynamics
import ToricConicOpt.ElectricalCollisionSaddle
import ToricConicOpt.FusionResonance
import ToricConicOpt.BovierKramersResistanceAndCanonicalPenalty
import QOU.BraidsAndKnots.GammaGammaEndpointSelection
import QOU.MassTheory.MTower.SpectralLoopCurrentBridge
import QCalculus.GGMFigureEightWronskian
import QCalculus.GaroufalidisWheelerSlash
import QCalculus.GaroufalidisWheelerPochhammerModule
import QOU.BringsSurface.BringH1Standard
import QOU.BringsSurface.BringM1bM3ProposalVet
import QOU.FluidDynamics.KhesinHelicityAlgebraic
import QOU.MassTheory.MTower.MassStatesDownstream
import QOU.StandardModel.KoideQVersion
import QOU.Transcendental.FluidDynamics.DeTurckGluckHelicityBound
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3
import QOU.Transcendental.MassTheory.MTower.MassStatesDownstreamReal
import QOU.Transcendental.QCalculus.GaroufalidisWheelerSlashReal
import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometric
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight
import QOU.Transcendental.StandardModel.KoideQVersionReal
-- Unified milestone qou-ifwe (qou-6rl2) & MathlibExt 8->0 transcendental sweep:
import MathlibExt.Electrical.ConstructiveStrataClassification
import MathlibExt.BesselAiry
import MathlibExt.MultipleZeta
import QOU.Transcendental.MathlibExt.BesselAiryReal
import QOU.Transcendental.MathlibExt.CitedLatticeCountsReal
import QOU.Transcendental.MathlibExt.KhesinAsymptoticLinking
import QOU.Transcendental.MathlibExt.NeumannChernSimonsRogers
import QOU.Transcendental.MathlibExt.MultipleZetaSum
-- Child Bean H (qou-mpzw / epic qou-ijm3): q-tetrahedron hinge folding, Yekutieli Stokes cost, & stiffened rebound
import MathlibExt.Electrical.TopologicalFoldingRebound
import QOU.Core.ElectricalFoldingRebound
import QOU.LiftingDescent.GmFormalExp
import QOU.Transcendental.Observations.ConnectorVol41ChainReal
import QOU.Transcendental.Observations.ConnectorStokesJacobianReal
import QOU.Transcendental.Observations.QCltMarkovJonesFaithfulReal
import QOU.Transcendental.Observations.QCltEsseenSharpMarkov
import QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge
import QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation
import QOU.Nuclear.SeniorityAlphaPreformation
import QOU.Nuclear.SimplicialRegimeBoundary
import QOU.StandardModel.BringA4SeesawPMNS
import MathlibExt.FormalBorelDividedPower
import QOU.Transcendental.MassTheory.BaseilhacBenedettiSurgeryReal
import QOU.Transcendental.MassTheory.BondRecurrenceReal
import QOU.Transcendental.MassTheory.CategoricalMassAtOneReal
import QOU.Transcendental.MassTheory.HeckePairTracesReal
import QOU.Transcendental.MassTheory.PairOddBoundReal
import QOU.Transcendental.MassTheory.PairOddWindowReal
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence
import QOU.Nuclear.TetrahedronPlaquetteAndSpectralBindingBridge
-- Unified milestone qou-ifwe Wave 4c (QOU/Nuclear 5->0 & BraidKnotOctonion/Topology/PL 4->0) + DP-4/DP-5:
import BraidKnotOctonion.Topology.PL.GeneralPosition
import BraidKnotOctonion.Topology.PL.LinkingWellDefined
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.BraidClosureUnknot
import QCalculus.BindingQGaussianHabiro
import QCalculus.QHeatKernelHabiroExpansion
import QOU.Transcendental.Nuclear.T3BondCountStrandReuseReal
import QOU.Transcendental.Nuclear.DeuteronBondDropReal
import QOU.Transcendental.Nuclear.IsospinCountLogShapeReal
import QOU.Transcendental.Nuclear.BondWordOptionsReal
import QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant
import QOU.Transcendental.BraidKnotOctonion.LinkingCount
import QOU.Transcendental.BraidKnotOctonion.SeifertSystem
import QOU.Transcendental.BraidKnotOctonion.UnknotReal
import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal
import QOU.Nuclear.TetrahedronEdgeQWeylBridge
import QOU.MassTheory.QTetrahedronAlgebraBridge
import QOU.MassTheory.RacahSumIntegrality
import QOU.MassTheory.ReadingThreeChebyshevPeriod
import QOU.MassTheory.ReadingThreeCrystalSign
import QOU.MassTheory.QEhrhartSegment
import QOU.MassTheory.RacahSchultenGordon
import QOU.MassTheory.RacahSchultenGordonProof
import QOU.MassTheory.RacahSchultenGordonHalf
import QOU.MassTheory.RacahSchultenGordonBoundary
import QOU.MassTheory.RacahSchultenGordonRing
import QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge
import QOU.Nuclear.QBetaConventionDBarParity
import QOU.Core.KinematicInertiaDispersion
import QOU.Nuclear.LightNucleiV3BondDeficitClosedForm
import QOU.Nuclear.FramingSpinOrbitBeltScaleBridge
import QOU.StandardModel.ProtonQCGSpinFlavourState
import QOU.StandardModel.WeakDecayKMSPassivityAndCouplings
import QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment
import QOU.MassTheory.DiagonalInsertionExpansionCommRing
import QOU.Nuclear.NeutronProtonIsospinTwoRowBridge
import QOU.BraidsAndKnots.BlockMultiplicativityVFree
import QOU.Nuclear.KirchhoffTellegenLightBinding
import QOU.Nuclear.CoulombMirrorCartanLinear
import QOU.Nuclear.CKMWebPortCapAndModeSum
import QOU.StandardModel.ElectroweakTriangleAndWeinbergRG
import QOU.Nuclear.ConfinementBlockDecomposition
import QOU.Nuclear.StrandRoutingMergeCount
import QOU.Nuclear.StrandRoutingVertexBound
import QOU.Nuclear.BondLetterPositiveBasisNoGo
import QOU.Nuclear.StrandRoutingReductionBound
import QOU.Nuclear.ReadingThreeTraceFloor
import QOU.Nuclear.ReadingThreeCapParity
import QOU.Nuclear.ContactDependentBudgetConjecture
import QOU.Nuclear.EdgeLinkClosureShare
import QOU.Nuclear.EdgeLinkArcFactor
import QOU.Nuclear.EdgeShareGluing
import QOU.Core.EdgeShareTraceAlgebra
import QOU.Transcendental.Nuclear.EdgeShare.TraceNoGo
import QOU.Transcendental.Nuclear.EdgeShare.MarkovPowerNotTrace
import QOU.Transcendental.Nuclear.EdgeShare.CountHalfNotTrace
import QOU.Transcendental.Nuclear.EdgeShare.CountMirrorRational
import QOU.Nuclear.ClosedLinkMirrorShare
import QOU.Nuclear.OctahedralCellTerm
import QOU.Nuclear.OctahedralWeightRules
import QOU.Nuclear.OctahedralShelling
import QOU.Nuclear.ColorTubeExtensiveChannelAndSpectralPairWeight
import QOU.Nuclear.UnifiedHamiltonianDifferenceLaws
import QOU.StandardModel.AlphaEmSpechtHookExclusion90
import QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop
import QOU.StandardModel.TwoStageWeinbergThresholdRG
import QOU.Core.ConcaveHermiteHadamardStagedCut
import QOU.Core.TwistFillingQuadratic
import QOU.Core.WhiteheadDeformationCurve
import QOU.Core.NivenDividedPowerCore
import QOU.Core.FourOneShapeDilogJet
import QOU.Core.OctahedralShapeDilogJet
import QOU.Core.FiveTwoShapeDilogJet
import QOU.Core.WeightTwoMotivicLayer
import QOU.Core.WeightTwoPeriodEval
import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze
import QOU.Nuclear.NineStrandConditionalDischarge
import QOU.MassTheory.TriangulationBlochClass
import QOU.DiscussionReview.FormalGroupTraceAdditive
import QOU.DiscussionReview.H3SchurElementsBalanced
import QOU.DiscussionReview.EnergyChartRatio
import QOU.Transcendental.FluidDynamics.LogMeanChainRule
-- Receiver-unit counting for the sequential-capture defect (issue #11186): same-receiver pairs
-- and triangles number C(A,3) on the complete graph, at most A*C(d,2) at in-degree <= d.
import QOU.MassTheory.ReceiverUnitCount
import QOU.MassTheory.ReceiverUnitClusterBound
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation
import QOU.Audit.ConjectureAuditChunkC
import QOU.MassTheory.CayleyMengerGram
import QOU.MassTheory.TetrahedronDimerPacking
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.DilogBridge
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareRateLocatedCut
import QOU.Transcendental.Core.PolylogLocatedCut
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import QOU.Transcendental.MathlibExt.Polylog.FiveTerm
import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn
import QOU.Core.BlochDefectJet
import QOU.Transcendental.Core.HasseControl
import QOU.Transcendental.Core.EulerTransform
import QOU.Transcendental.Zeta.SondowIdentity
import QOU.Transcendental.Zeta.HasseDifferenceNonneg
import QOU.Transcendental.Zeta.HasseGeometricCut
import QOU.Transcendental.Zeta.BoxIntegralBound
import QOU.Transcendental.Zeta.SondowBound
import QOU.Transcendental.Core.HasseControlTsum
import QOU.Transcendental.Core.HasseControlSummable
import QOU.Transcendental.Core.HasseControlMajorant
import QOU.Transcendental.Core.HasseControlShift
import QOU.Transcendental.Core.HasseControlDef
import QOU.Core.NewtonDifference
import QOU.Core.PadicNatDensity
import QOU.Transcendental.Core.GammaLocatedCut
import QOU.Transcendental.Core.BlochDefectJetTaylor
import QOU.Transcendental.Core.BlochDefectJet
import QOU.Transcendental.MassTheory.BlochDefectExactJet
import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian
import QOU.Core.HeatKernelDividedPower
import QOU.Transcendental.MassTheory.BernoulliInvExpSeries
import QOU.Transcendental.MassTheory.BlochDefectJetAssembly
import QOU.Transcendental.MassTheory.BlochDefectCalculus
import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance
import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet
import QOU.Transcendental.MassTheory.GaussMassLatticeTheta
import QOU.Transcendental.MassTheory.GaussMassPolarSplit
import QOU.Transcendental.MassTheory.PhiKohnoNormalisation
import QOU.Core.QWalkHeatFactor
import QOU.StandardModel.QWalkNeutrinoStabilisation
import QOU.Transcendental.MassTheory.HeatKernelQDeformations
import QOU.Core.QWalkDoobTransform
import QOU.Core.QWalkKernelFactor
import QOU.Transcendental.MassTheory.PerLoopPlaneReeb
import QOU.Core.DiracHorizontalVerticalWeights
import QOU.MassTheory.PerLoopMeasureBettiRoute
import QOU.Transcendental.MassTheory.PerLoopPlaneFromPhi
import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod
import QOU.MassTheory.BringMaximalDegeneration
import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.MassTheory.BringTwoAdicReduction
import QOU.Transcendental.MassTheory.BringTwoAdicVanishingPeriods
import QOU.MassTheory.BringS4LegendreFamily
import QOU.Transcendental.MassTheory.BringS4FamilyVanishingPeriods
import QOU.Transcendental.MassTheory.FormBMeasureBettiBridge
import QOU.Transcendental.MassTheory.FormCThermalCharge
import QOU.MassTheory.FormCTwoLoopPaths
import QOU.Transcendental.MassTheory.FormCTwoLoopStructure
import QOU.Transcendental.MassTheory.FormCMellinOrder
import QOU.Transcendental.MassTheory.FormCQWalkLocatedCuts
import QOU.MassTheory.FormCTwoLoopChannelShare
import QOU.Transcendental.MassTheory.FormCTwoLoopNormalisation
import QOU.MassTheory.CentreFusionDataProcessing
import QOU.MassTheory.CouplerChartCancellation
import QOU.Core.KowalskiWeylIndependence
import QOU.Transcendental.Zeta.KowalskiWeylAngles
import QOU.Transcendental.Zeta.KowalskiWeylBeta
import QOU.Transcendental.Zeta.KowalskiWeylAnglesOfWeyl
import QOU.Transcendental.Zeta.KowalskiFamilyLimit
import QOU.Transcendental.Zeta.KowalskiFamilyLimitHigherGenus
import QOU.MassTheory.MayerPenroseFourSite
import QOU.Nuclear.BetaAnalogIsospinSplit
import QOU.Nuclear.BetaAverageVsArranged
import QOU.Nuclear.FccGamowTellerSelection
import QOU.Nuclear.FujitaMiyazawaThreeBodyAndBbnQValues
import QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay
import QOU.Nuclear.Level3ATwoRowIsobaricParabola
import QOU.Transcendental.Nuclear.FccPauliKineticSymReal
import QOU.Nuclear.TypeBHiggsPoleSplit
import QOU.Core.ObserverCoendColimit
import QOU.Core.CausalGlideAndSpiroidOpening
import QOU.Nuclear.JucysMurphyFourRowWigner
import QOU.QuantumGroup.Woronowicz3DKostantSpinor
import QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit
import QOU.PreTranscription.T0RingFree
import QOU.PreTranscription.T1ObservableQuotient
import QOU.PreTranscription.T2BraidedPreFibre
import QOU.Core.WoronowiczHeckeWedge
import QOU.Core.HabiroPochhammerCountingTower
import QOU.MassTheory.MuonN5ConnectorAndFrechet
import QOU.PreTranscription.FoldedWalkJetCutoff
import QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge
import QOU.Transcendental.FluidDynamics.EquatorialPolarViscosityRatioReal
import QOU.PreTranscription.BarInvolutionCosymmetryFolding
import QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb
import QOU.Nuclear.AlphaClusterDumbBellAndHaloGeometry
import QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift
import QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder
import QOU.Transcendental.Nuclear.HalfTwistDihedralFramingReal
import QOU.PreTranscription.MolecularHybridizationAndBlochB3Jet
import QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb
import QOU.Nuclear.TritonAxialMecAndRow2BondEnergy
import QOU.Spacetime.OpenInterfaceClosures
import QOU.Nuclear.CompositeBetaShapeAndBenchmarkUpgrade
import QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel
import QOU.Transcendental.StandardModel.WeinbergAngleRgRunningReal
import QOU.EightfoldWay.beta4_hook
import QOU.EightfoldWay.NonetAnnularSingletAndBorromeanDischarge
import QOU.StandardModel.StrongCPNearestNeighborSU3
import QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity
import QOU.Transcendental.EightfoldWay.CottinghamElasticBornReal
import QOU.StandardModel.PostLandingSmClassDischarges
import QOU.Nuclear.DeuteronAndHallPostThreeBody
import QOU.Chemistry.CoulsonBentRow2Hybridization
import QOU.StandardModel.StrongCouplingBetaCascade
import QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal
import QOU.StandardModel.HiggsPlancherelAndSpectralTrace
import QOU.EightfoldWay.CottinghamInelasticAndBreitDarwin
import QOU.Transcendental.EightfoldWay.CottinghamInelasticPolarizabilityReal
import QOU.StandardModel.ComplexSkewCayleyJarlskog
import QOU.StandardModel.HeavyQuarkGeorgiJarlskogClebsch
import QOU.Nuclear.DropletIsobaricAndSlopeLaws
import QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement
import QOU.Nuclear.NilssonDeformedShellAndOddOddPairing
import QOU.BraidsAndKnots.FibreRankTwoAndE0Closure












import QOU.Nuclear.PhibSaddleA1CommRing
import QOU.BraidsAndKnots.ForcedLinkNormalisationAlgebraic
import QOU.Transcendental.HeckeTemperleyLieb.ForcedLinkBondCounting
import QOU.BraidsAndKnots.YoungChannelVertexAlgebraic
import QOU.Transcendental.HeckeTemperleyLieb.YoungChannelLogRatioPos
import QOU.Transcendental.HeckeTemperleyLieb.YoungChannelLogRatioLtCell
import QOU.Transcendental.HeckeTemperleyLieb.YoungChannelLogRatioLe
import QOU.Transcendental.HeckeTemperleyLieb.YoungChannelVertexLtCell
import QOU.Nuclear.DEigenphaseConventionDAlgebraic
import QOU.Transcendental.Nuclear.DEigenphaseRealFactorLeOne
import QOU.Transcendental.Nuclear.DEigenphaseImaginaryCosh
import QOU.Transcendental.Nuclear.DEigenphaseRealOfDiscNonpos
import QOU.Transcendental.Nuclear.DEigenphaseLeCoshLogTwoMul
import QOU.Transcendental.Nuclear.DEigenphaseCosBarOddCircle
import QOU.Transcendental.Nuclear.DEigenphaseLadderFactorLeOne
import QOU.Observations.BirthdayAxiomAuditAlgebraic
import QOU.Observations.GabrielsHornDifferentialRedshift
import QOU.BraidsAndKnots.NonKoszulLengthFiltrationStabilization
import QOU.Core.CategoricalBraKet
import QOU.MassTheory.Backing.AlphaBasisKnotDeltaQ
import QOU.MassTheory.Backing.BirthdayAxiomsUnderdetermine
import QOU.MassTheory.Backing.BorromeanH4CategoricalDerivation
import QOU.MassTheory.Backing.ChiLambdaW0SignWeighting
import QOU.MassTheory.Backing.ChiralityDualSpaceDerivation
import QOU.MassTheory.Backing.DeuteronFusionFrame
import QOU.MassTheory.Backing.DtSpectrumBarEigenspace
import QOU.MassTheory.Backing.ExplicitAlphaKH3
import QOU.MassTheory.Backing.FiniteConnesForcesTrivialKernel
import QOU.MassTheory.Backing.Gen3MesonPhiHeckeSeifert
import QOU.MassTheory.Backing.GramDegeneracyBlocksConnes
import QOU.MassTheory.Backing.H3MarkovWenzlWeights
import QOU.MassTheory.Backing.HuygensAbelCatalanPeriodBridge
import QOU.MassTheory.Backing.LambdaScaleSubstrateForm
import QOU.MassTheory.Backing.MarkovBranchingThreeTerm
import QOU.MassTheory.Backing.MarkovTraceRatioExact
import QOU.MassTheory.Backing.MassElementNF
import QOU.MassTheory.Backing.MesonKaonPionHeckeSeifert
import QOU.MassTheory.Backing.MtowerJacobiTripleProductRothe
import QOU.MassTheory.Backing.ProlongedPeriodsFixedDepth
import QOU.MassTheory.Backing.QBetaBarEvenKernelInvariant
import QOU.MassTheory.Backing.QBetaC8C10SilverRationals
import QOU.MassTheory.Backing.ReebPnMagnitudeCriticality
import QOU.MassTheory.Backing.Sl2ProlongationRecurrence
import QOU.MassTheory.Backing.StaircaseCornerHook
import QOU.MassTheory.Backing.ToroidalHarmonicsDeltaLambda
import QOU.MassTheory.Backing.VhatPairCommutationTrace
import QOU.MassTheory.Backing.WedderburnAsNoncommFourier
import QOU.MassTheory.Backing.WedderburnWeightCanonical
import QOU.BraidsAndKnots.BorromeanPairwiseLinking
import QOU.BraidsAndKnots.ColourTubeMirrorReading
import QOU.BraidsAndKnots.GapA4MuonBranching
import QOU.BraidsAndKnots.HeckeKZGauge
import QOU.BraidsAndKnots.KLRAlgebraBasic
import QOU.BraidsAndKnots.KeystoneCanonicalAngleMap
import QOU.BraidsAndKnots.KeystoneFiveFoldStructure
import QOU.BraidsAndKnots.OneGeneratorHeckeCollapse
import QOU.BraidsAndKnots.PachnerInvariantCounts
import QOU.BraidsAndKnots.PhotonSixJ
import QOU.BraidsAndKnots.PlancherelViaRecipe
import QOU.BraidsAndKnots.StellarTetrahedron
import QOU.BraidsAndKnots.Su2SchurWeylForeclosure
import QOU.BraidsAndKnots.ew_interface_knot
import QOU.BringsSurface.BringE8A4Pair
import QOU.BringsSurface.BringFrobeniusTraces
import QOU.BringsSurface.BringSystoleTorusSkein
import QOU.BringsSurface.ChartAlgebraCommRing
import QOU.BringsSurface.ChiralProjectorsMirror
import QOU.BringsSurface.ColourNeutralityGrading
import QOU.BringsSurface.IcosahedralExtensions
import QOU.BringsSurface.NonabelianStokesTrace
import QOU.BringsSurface.PatchLocality
import QOU.BringsSurface.RealQNotRootOfUnity
import QOU.BringsSurface.TanhChartGroupLaw
import QOU.BringsSurface.TorusEvaluationBlockRank
import QOU.Core.AetherParameterAlgebra
import QOU.Core.BianeTransitionMeasure
import QOU.Core.ConjPoly
import QOU.Core.EdgeEvaluationState
import QOU.Core.GrowthExponentTrichotomy
import QOU.Core.KauffmanCrossingHeckeQuadratic
import QOU.Core.MultiplicativeFormalGroupDomain
import QOU.Core.ReesFiltration
import QOU.Core.SchurWeylCasimirContent
import QOU.Core.WedderburnBlockDecomposition
import QOU.Core.exists_axiom_1_frobenius
import QOU.Core.exists_axiom_2_observability
import QOU.Core.exists_axiom_3_chern
import QOU.Core.exists_axiom_4_volume
import QOU.Core.fibre_functor_atlas
import QOU.Core.ofWeightDecomposition
import QOU.LiftingDescent.FrobeniusNormRoute
import QOU.LiftingDescent.KnotParticleGeneration
import QOU.LiftingDescent.MotivicCharacterNonvanishing
import QOU.LiftingDescent.algebraic_filter_classification
import QOU.LiftingDescent.ccg_cosimplicial_identities
import QOU.LiftingDescent.ccg_crossed_module_structure
import QOU.LiftingDescent.descended_level_zero
import QOU.LiftingDescent.descent_cocycle_deviation
import QOU.LiftingDescent.tm_descended_is_holonomy
import QOU.LiftingDescent.tm_eigenspace_decomp
import QOU.LiftingDescent.tm_transient_localisation
import QOU.LiftingDescent.weak_equiv_invariance
