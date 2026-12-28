import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electroweak-carrier-word-bar-parts",
  of: "prop:electroweak-carrier-word-bar-parts",
  title: "Proof of bar odd and bar even parts of the carrier words, the triviality of the four carrier channel difference, and why no braid quantity supplies a factor one half",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakCarrierBarParts.two_not_isUnit_of_hom_int" },
  uses: ["prop:electroweak-carrier-word-bar-parts"],
});
