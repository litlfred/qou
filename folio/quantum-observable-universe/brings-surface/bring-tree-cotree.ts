import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:brings-surface",
  label: "rem:bring-tree-cotree",
  title: "Spanning trees, cotrees and the first cohomology of the Bring map",
  lean: { ref: "qou:QOU.BringsSurface.BringH1Standard.h1Equiv" },
  uses: ["def:brings-surface", "prop:bring-discrete-sunset"],
  tags: ["brings-surface", "graph-laplacian", "cohomology"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "Owner approved (option E of the graph-theory analysis, 2026-11-29). Formal backing: `h1Equiv` (H¹ has dimension 8) in `QOU/BringsSurface/BringH1Standard.lean` and the explicit spanning tree `bring_spanning_tree_verified` in `QOU/FluidDynamics/BringTessellationNonAbelianStokes.lean`. The two spanning-tree counts are exact integer computations (`computations/probes/bring_graph_spectra/bring_graph_invariants.py`, determinants of reduced Laplacians); they are not yet proved in Lean. The (7/5)^4 observation is recorded as an open question, not a claim.",
    },
  ],
});
