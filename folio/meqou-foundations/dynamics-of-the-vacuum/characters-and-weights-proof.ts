import { proof } from "../../schema/builders";

export default proof({
  of: "prop:characters-and-weights",
  label: "prf:characters-and-weights",
  title: "Proof of the characters and weights of charged strands",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqMat.characters_and_weights", validation: "leanok" },
  uses: ["prop:characters-and-weights"],
});
