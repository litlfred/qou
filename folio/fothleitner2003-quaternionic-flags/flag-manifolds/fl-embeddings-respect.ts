import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:fl-embeddings-respect",
  title: "Lemma 5.5 (The embeddings respect $\\kappa$)",
  provedIn: { cite: "fothleitner2003", locator: "§5, Lemma 5.5" },
  proofs: ["prf:fl-embeddings-respect"],
  uses: ["fl-embeddings", "fl-hp1-kappa", "fl-flag-lambda"],
  cites: ["fothleitner2003"],
});
