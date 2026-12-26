import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-strand-ladder-trace-degree",
  title: "For the two-strand ladder, the trace polynomial of the m-th power of the crossing has z-degree m, hence the Ocneanu trace has z-degree m - 1",
  lean: { ref: "qou:QOU.StandardModel.TwoStrandLadderTraceDegree.zTrace_natDegree" },
  uses: ["conj:gauge-hecke-realization"],
  tags: ["hecke-algebra", "ocneanu-trace", "homfly", "crossing-number"],
  proofs: ["prf:two-strand-ladder-trace-degree"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 1). Covers TwoStrandLadderTraceDegree. Any nontrivial commutative coefficient ring with a a unit. Sorry-free, no measured value." },
  ],
});
