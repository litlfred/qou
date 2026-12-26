import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:s5-no-euclidean-generating-vector",
  title: "S5 has no generating vector of Euclidean signature",
  lean: { ref: "qou:QOU.BringsSurface.S5EuclideanSignatures.no_euclidean_generating_vector" },
  cites: ["farkas-kra1992"],
  tags: ["brings-surface", "symmetric-group", "generating-vector", "euclidean-signature", "least-genus"],
  proofs: ["prf:s5-no-euclidean-generating-vector"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, no axiom beyond Lean's standard three: `QOU/BringsSurface/S5EuclideanSignatures.lean` (`no_euclidean_generating_vector`, with `not_generate_2222`, `not_generate_244`, `not_generate_236`, `not_generate_333`); the $(3,3,3)$ case is the parity lemma `BringM1bM3ProposalVet.not_generate_of_pow_three`. This is the group-theoretic half of the genus-one exclusion in [the least-genus bound](#prop:s5-free-hypermap-least-genus-four).",
    },
  ],
});
