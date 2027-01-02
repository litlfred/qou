import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-braid-simplicial-volume",
  title: "Proof of the invariance, additivity and first values of the simplicial volume of a closed braid",
  uses: ["thm:closed-braid-simplicial-volume", "thm:cusped-ideal-simplicial-norm", "meqou-foundations:prop:markov-theorem"],
});
