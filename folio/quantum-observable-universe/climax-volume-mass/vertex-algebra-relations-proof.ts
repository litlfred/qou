import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-algebra-relations",
  title: "Proof of QU and QUO axioms as relations on Hecke generators",
  uses: [
    "prop:vertex-algebra-relations",
    "thm:jones-markov-trace",
    "prop:categorical-dq-squared",
    "rem:hodge-laplacian-relation",
    "prop:cohomological-embedding",
    "rem:instanton-on-shell",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Moved from an inline `## Proof` section of the statement block (owner card, group B statement fixes). QUO-2 restated: conjugation-invariant elements are central (the centre of H_n(q) has dimension p(n)), scalar on each Wedderburn block by Schur's lemma; the earlier conclusion w in R·1 is false for n >= 2 (sigma_1 is central in H_2(q))." },
  ],
  lean: { ref: "qou:QOU.VertexAlgebra.descartes_genus",
    validation: "not_checked",
  },
});
