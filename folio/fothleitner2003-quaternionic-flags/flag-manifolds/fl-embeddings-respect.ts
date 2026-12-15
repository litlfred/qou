import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:fl-embeddings-respect",
  title: "Lemma 5.5 (The embeddings respect $\\kappa$)",
  proofs: ["prf:fl-embeddings-respect"],
  uses: ["fl-embeddings", "fl-hp1-kappa", "fl-flag-lambda"],
  cites: ["fothleitner2003"],
});
