import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:young-weights-not-superdimensions",
  title: "No super-dimension of a vector space gives the three-strand block weights one, zero and minus one through its supertrace",
  lean: { ref: "qou:QOU.AlphaEM.YoungTrace.no_superdim_gives_young_trace" },
  uses: ["prop:iota-odd-block-functionals"],
  tags: ["schur-weyl", "supertrace", "block-functional"],
  proofs: ["prf:young-weights-not-superdimensions"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers YoungTraceNoSuperDimension (namespace QOU.AlphaEM.YoungTrace). Characteristic-zero integral domain, at q = 1. The q-deformed and gl(1|1) cases are checked in a probe, not here. Sorry-free, no measured value." },
  ],
});
