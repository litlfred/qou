import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-confinement-level-top",
  title: "Proof that every braid lies only in the top confinement level",
  uses: ["prop:braid-confinement-level-top", "prop:gs-graded-markov-trace-existence"],
});
