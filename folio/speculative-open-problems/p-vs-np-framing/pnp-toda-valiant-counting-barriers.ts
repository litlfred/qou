import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pnp-toda-valiant-counting-barriers",
  title: "Logical independence from Toda's theorem, Valiant's bipartite-matching counterexample, and Temperley--Lieb Schur drop",
  interprets: "conj:p-vs-np-boundary",
  lean: {
    ref: "qou:QOU.InformationTheory.CountingDecisionBarrier",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.InformationTheory.CountingDecisionBarrier (transfer_not_entailed_by_toda, separatedCountingDecisionWorld), QOU.InformationTheory.OptionBCountingTransfer (generic_transfer_false), QOU.InformationTheory.ComplexityDictionaryOptions (trace_notInFP_of_sep; retired to fsh-guts 2026-12-26, owner card), HeckeTemperleyLieb.GCTMultiplicityObstruction, and QOU.InformationTheory.GCTPerRankObstruction (schur_obstruction_all_ranks; beans qou-0vqb, qou-2yrn).",
    },
  ],
  uses: [
    "rem:pnp-hochschild-two-axis-split",
    "quantum-observable-universe:prop:jvw-tractable-orders",
    "quantum-observable-universe:prop:skein-transseries-grade-and-counting-decision-barrier",
  ],
  cites: ["jaeger1990", "grochow2017"],
  tags: ["P-vs-NP", "counting-barrier", "permanent", "geometric-complexity-theory", "temperley-lieb", "rung-1b"],
});
