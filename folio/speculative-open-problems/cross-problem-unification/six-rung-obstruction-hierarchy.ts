import { remark } from "../../schema/builders";

export default remark({
  label: "rem:six-rung-obstruction-hierarchy",
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  title: "The six-rung relational obstruction hierarchy from Gödel consistency reflection to continuum degeneration",
  lean: {
    ref: "qou:QOU.InformationTheory.SkeinObservationBridge",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Synthesizes the proved inter-rung arrows across QOU.Core.NoClosedCausalChains, QOU.InformationTheory.GradedGodelCompletenessAndInnerOuterCA, QOU.Core.OpenProblemQSeries, QOU.Observations.collatz_vtwo_dinf_refutation, QOU.InformationTheory.SkeinObservationBridge (haltsObserved_of_polyObservable, halts_of_len_descent), QOU.InformationTheory.CocenterTraceFactor, QOU.InformationTheory.OuterDerivationResidue, QOU.Core.TauComplexity, QOU.Transcendental.Zeta.PadicZetaKummer, BraidKnotOctonion.KummerObstruction, QOU.BraidsAndKnots.MassGapKeystone, QOU.BraidsAndKnots.FibreCoamenabilityBraided, QOU.Units.NaiveLatticeContinuum, QOU.MassTheory.MassGapGm, and MathlibExt.TowerMittagLeffler.",
    },
  ],
  uses: [
    "rem:causal-writhe-and-tarski-decidability",
    "rem:graded-godel-consistency-reflection",
    "rem:lacunary-qseries-logical-bridge",
    "rem:collatz-substrate-and-kummer-clearance",
    "rem:collatz-vtwo-dinf-refutation",
    "rem:collatz-eisenstein-backward-tree",
    "rem:collatz-q-steiner-and-height-wall",
    "rem:pnp-hochschild-two-axis-split",
    "rem:pnp-toda-valiant-counting-barriers",
    "rem:pnp-transseries-grade-vs-cancelled-surreal",
    "quantum-observable-universe:prop:cocenter-trace-and-outer-derivation-wall",
    "quantum-observable-universe:prop:skein-transseries-grade-and-counting-decision-barrier",
    "rem:rh-kummer-padic-lim1",
    "rem:rh-fibre-functor-polarisation",
    "rem:bsd-bring-h1-and-kummer-torsion-wall",
    "prop:ym-two-strand-quantum-pressure-gap",
    "rem:ym-quantum-pressure-and-bogomolny",
    "rem:ym-coamenability-and-continuum-walls",
    "rem:ym-ns-gm-torsion-coupling",
  ],
  tags: ["relational-hierarchy", "obstruction-poset", "hochschild", "lim1", "quantum-pressure"],
});
