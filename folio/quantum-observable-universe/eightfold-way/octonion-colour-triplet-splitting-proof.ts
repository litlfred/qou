import { proof } from "../../schema/builders";

export default proof({
  label: "prf:octonion-colour-triplet-splitting",
  of: "prop:octonion-colour-triplet-splitting",
  title: "Proof of the colour stabiliser of an imaginary octonion unit acts faithfully and complex-linearly on a six-dimensional triplet",
  lean: { ref: "qou:QOU.StandardModel.su3ToEndTriplet_bracket" },
  uses: ["prop:octonion-colour-triplet-splitting"],
});
