import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-pair-and-beta-words-separate-on-isospin-half",
  of: "prop:photon-pair-and-beta-words-separate-on-isospin-half",
  title: "Proof of on the isospin-half Hecke block the photon-pair word and every full-twist shift of the beta word differ by an operator with positive determinant",
  lean: { ref: "qou:QOU.StandardModel.BetaWordTraceSeparation.det_Ihalf_sum_of_squares" },
  uses: ["prop:photon-pair-and-beta-words-separate-on-isospin-half"],
});
