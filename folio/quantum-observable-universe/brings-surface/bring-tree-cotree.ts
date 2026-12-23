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
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "The dual Laplace spectrum is now proved in Lean: `dual_min_poly`, `dual_min_poly_minimal`, `trace_pow` and `multiplicities_unique` in `QOU/BringsSurface/BringDualLaplacianSpectrum.lean`, on the face Laplacian `lap2` of `BringAmpereWire.lean` (standard axioms only). The step from minimal polynomial and traces to multiplicities uses the spectral theorem for a real symmetric matrix and the rationality of the characteristic polynomial, stated not re-proved. The S5 types of the dual eigenspaces are an exact computation (`docs/audits/2026-12-07-bring-tower-exact-spectrum/isotypic.py`), not yet in Lean. The matrix-tree step to the two spanning-tree counts is cited, not formalised. PR #12788.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body:
        "Both spanning-tree counts are now proved in Lean: `bring_spanningTrees`, `bringDual_spanningTrees` and `spanningTrees_ratio` in `QOU/BringsSurface/BringSpanningTreeCount.lean`, from the matrix-tree theorem over a commutative ring (`MathlibExt/Electrical/MatrixTree.lean`, `SpanningTreeCount.lean`) and an integer elimination certificate; no spectrum is used. Standard axioms only.",
    },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Matches the dimension of $H^1(\\text{Bring}; \\mathbb{R})$ proved in Lean." },
  ],
});
