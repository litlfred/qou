import { proof } from "../../schema/builders";

export default proof({
  label: "prf:octonion-colour-triplet-complex-type",
  of: "prop:octonion-colour-triplet-complex-type",
  title: "Proof of the octonionic colour triple has no invariant bilinear pairing: Sym² of it has no singlet and it is not self-conjugate",
  lean: { ref: "qou:QOU.StandardModel.ColourTripletComplexType.eq_zero_of_T₀_T₄" },
  uses: ["prop:octonion-colour-triplet-complex-type"],
});
