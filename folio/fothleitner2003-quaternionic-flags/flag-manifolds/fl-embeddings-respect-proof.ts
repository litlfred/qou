import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-embeddings-respect",
  title: "Proof of Lemma 5.5",
  of: "lem:fl-embeddings-respect",
  uses: ["lem:fl-embeddings-respect"],
  cites: ["fothleitner2003"],
});
