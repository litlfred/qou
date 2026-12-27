import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-block-full-twist-mirror",
  of: "prop:two-block-full-twist-mirror",
  title: "Proof: Two protons and two neutrons joined by a full twist",
  uses: ["prop:two-block-full-twist-mirror"],
  lean: { ref: "qou:QOU.QBeta.PairMonodromySymmetry.fullTwist_pp_eq_nn" },
});
