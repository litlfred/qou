import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-particle-correspondence",
  title: "Proof of the knot--particle correspondence",
  uses: ["prop:knot-particle-correspondence", "meqou-foundations:prop:knot-eigenbasis-complete", "meqou-foundations:thm:jones-markov-trace"],
});
