import { proof } from "../../schema/builders";

export default proof({
  label: "prf:operator-valued-combiner-convergence",
  title: "Proof of the combiner recursion",
  uses: ["prop:operator-valued-combiner-convergence", "def:atomic-braid"],
  cites: ["jones1987"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean: QOU.Mass.CombinerRecursion.tr_atomWord_succ_colimit, from QOU.Mass.AtomTraceFactorisation.tr_atomWord (disjoint-block law: DisjointBlockTraceLaw / HeckeColimitMarkovTrace.disjointBlock_heckeColimit; bond letter: SingleCrossingChainFactorizes; offset invariance: BraidedBlockShiftTrace.tr_wordVal_shift). Owner card 22:28:45Z 2026-12-22, qou-qkev." },
  ],
});
