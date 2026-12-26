import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:particle-words-z-degree",
  title: "On the meson, lepton, electron and Borromean words the HOMFLY z-degree count equals the number of crossings, and it drops below it on non-homogeneous words",
  lean: { ref: "qou:QOU.StandardModel.CrossingEnergyTraceDegree.borromean" },
  uses: ["prop:markov-trace-z-degree-bound", "prop:crossing-energy-word-functional"],
  tags: ["homfly", "crossing-energy", "particle-words"],
  proofs: ["prf:particle-words-z-degree"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers CrossingEnergyTraceDegree. Finite exact computation in Z[a^{\\pm1}, z^{\\pm1}] by decide. Sorry-free, no measured value." },
  ],
});
