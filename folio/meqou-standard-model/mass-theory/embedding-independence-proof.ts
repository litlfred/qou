import { proof } from "../../schema/builders";

export default proof({
  label: "prf:embedding-independence",
  title: "Proof that the trace does not depend on the embeddings",
  uses: ["prop:embedding-independence", "meqou-geometry-and-mass:prop:markov-trace-hecke-functional"],
  cites: ["kassel1995"],
});
