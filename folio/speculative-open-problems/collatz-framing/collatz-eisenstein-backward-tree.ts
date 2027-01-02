import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-eisenstein-backward-tree",
  title: "Cube-root Eisenstein norms and exclusion of chained odd preimages in the backward tree",
  interprets: "meqou-foundations:thm:q-affine-convergence",
  lean: {
    ref: "qou:QOU.Observations.collatz_eisenstein_norm",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.Observations.collatz_eisenstein_norm (eisNorm, branch_norm 1 + 6k + 12k^2 >= 19, branch_subtree_no_oddPreimage; bean qou-ky5e) and QOU.Observations.collatz_block_descent (reaches_of_block_descent, attractor_no_oddPreimage, evenSubtree_no_oddPreimage; beans qou-btil, qou-i5so).",
    },
  ],
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "rem:collatz-vtwo-dinf-refutation",
  ],
  tags: ["collatz", "eisenstein-integers", "backward-tree", "cyclotomic", "rung-1a"],
});
