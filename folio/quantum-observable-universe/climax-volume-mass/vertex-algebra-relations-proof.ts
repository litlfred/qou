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
  lean: { ref: "qou:QOU.VertexAlgebra.descartes_genus",
    validation: "not_checked",
  },
});
