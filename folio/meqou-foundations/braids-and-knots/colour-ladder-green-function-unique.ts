import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-ladder-green-function-unique",
  title: "The decaying Green function of the massive chain on Z is unique",
  lean: {
    ref: "qou:QOU.MassTheory.MTower.KenyonChainGreen.green_unique",
    validation: "leanok",
  },
  uses: ["prop:colour-ladder-massive-kenyon-chain"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Promoted from rem:colour-ladder-massive-kenyon-chain-geometry (bean qou-u7rv). Lean ring-first: an archimedean ordered commutative ring, q a unit with inverse qi, no field and no real numbers (QOU/MassTheory/MTower/KenyonChainGeometryCore.lean). The hypothesis is boundedness, which every decaying function satisfies, so the Lean statement is the stronger one. Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  tags: ["kenyon", "massive-laplacian", "green-function", "uniqueness"],
});
