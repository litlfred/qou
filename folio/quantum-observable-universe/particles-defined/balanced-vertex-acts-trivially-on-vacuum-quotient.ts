import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:balanced-vertex-acts-trivially-on-vacuum-quotient",
  title: "A vertex with as many positive as negative letters acts as one on the cup-free quotient, and its first-order cup coefficient is minus one under the Markov value",
  lean: { ref: "qou:QOU.StandardModel.VacuumMagneticVertex.vac_response_eq" },
  uses: ["prop:electron-anomalous-moment-sum-rule", "def:labelled-mass-trace"],
  tags: ["magnetic-vertex", "temperley-lieb", "muon-g-2"],
  proofs: ["prf:balanced-vertex-acts-trivially-on-vacuum-quotient"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers VacuumMagneticVertex. Ring-first: commutative ring R, ring A, traces additive maps. Sorry-free, no measured value." },
  ],
});
