import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dirac-trace-identities",
  title: "From the Clifford relation and a cyclic trace alone, the two- and four-gamma trace formulas and the vanishing of anticommuting traces follow, and the Weyl matrices realise them",
  lean: { ref: "qou:QOU.QFTMath.Clifford.trace_four" },
  uses: ["prop:electron-anomalous-moment-sum-rule"],
  tags: ["clifford-algebra", "dirac-trace", "qft"],
  proofs: ["prf:dirac-trace-identities"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers CliffordTraces (namespace QOU.QFTMath.Clifford). Part I: commutative ring with 2 invertible; Part II: commutative ring with i^2 = -1. Standard reference Peskin–Schroeder §5.1 (not yet in the bibliography). Sorry-free, no measured value." },
  ],
});
