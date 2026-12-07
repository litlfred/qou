import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-precision-ladder-equivalence",
  title: "Proof of the finite integral Habiro expansion of Markov-trace numerators",
  uses: ["prop:habiro-precision-ladder-equivalence", "thm:jones-markov-trace", "rem:habiro-precision-ladder-equivalence-context"],
  cites: ["jones1987"],
});
