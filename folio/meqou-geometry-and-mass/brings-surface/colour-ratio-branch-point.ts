import { remark } from "../../schema/builders";

export default remark({
  interprets: "lem:colour-ratio-mobius-matrix",
  label: "rem:colour-ratio-branch-point",
  title: "The colour ratio at a branch point of the colour tube cubic",
  lean: { ref: "qou:QOU.BraidKnot.ColourRatioBranch.colour_ratio_branch_every_item" },
  tags: ["brings-surface", "color-tube", "branch-point", "puiseux-expansion"],
  uses: ["lem:colour-ratio-mobius-matrix", "rem:color-tube-cubic"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elwz. Lean: BraidKnotOctonion/ColourRatioBranchPoint.lean, with the algebra in ColourRatioBranchAlgebra.lean and the irreducibility in ColourRatioBranchIrreducible.lean. The conjugacy class at the six branch points rested on a numerical evaluation; it is now proved from the exact equation of the square of varpi." },
  ],
});
