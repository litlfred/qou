import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-particle-correspondence",
  title: "Proof of the knot--particle correspondence",
  uses: ["prop:knot-particle-correspondence", "prop:knot-eigenbasis-complete", "thm:jones-markov-trace"],
});
