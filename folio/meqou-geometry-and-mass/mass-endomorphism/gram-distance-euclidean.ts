import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gram-distance-euclidean",
  title: "The distance read off a Gram matrix is the Euclidean distance of the realising vectors",
  lean: { ref: "qou:QOU.Optimization.GramNearness.gram_distance_euclidean",
    validation: "not_checked",
  },
  proofs: ["prf:gram-distance-euclidean"],
  uses: ["prop:gram-degeneracy-blocks-connes"],
  tags: ["gram-matrix", "euclidean-distance", "pseudometric", "inner-product-space", "sdp"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Optimization.GramNearness.gram_distance_euclidean. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/GramNearness.lean, no sorry and no axiom. Part 1 is gramDistSq_eq with gramDistSq_nonneg; part 2 is gramDist_sq (gramDist is defined as the norm, so gramDist_eq_norm holds by rfl); part 3 is gramDist_self, gramDist_comm, gramDist_triangle; part 4 is gramDist_eq_zero_iff. gram, gramDistSq, gramDist are definitions. Base ring is R (real inner product spaces). That every real PSD matrix is a Gram matrix is not formalised in this module." },
  ],
});
