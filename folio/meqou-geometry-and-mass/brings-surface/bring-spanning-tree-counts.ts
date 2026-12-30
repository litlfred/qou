import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-spanning-tree-counts",
  title: "Spanning trees of the Bring map and of its dual",
  lean: { ref: "qou:QOU.Brings.SpanningTreeCount.bring_spanningTrees" },
  cites: ["biggs1993"],
  tags: ["brings-surface", "regular-map", "spanning-trees", "matrix-tree-theorem", "graph-laplacian"],
  proofs: ["prf:bring-spanning-tree-counts"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, no axiom beyond Lean's standard three: `QOU/BringsSurface/BringSpanningTreeCount.lean` (`bring_spanningTrees`, `bringDual_spanningTrees`, `spanningTrees_ratio`, from `det_bring` and `det_bringDual`), using the matrix-tree theorem over a commutative ring `MathlibExt.Electrical.det_redLap_graphNet`. The counts are also quoted in [the tree-cotree remark](#rem:bring-tree-cotree).",
    },
  ],
});
