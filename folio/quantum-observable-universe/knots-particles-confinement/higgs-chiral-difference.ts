import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-chiral-difference",
  title: "Chiral differences factor through the skein scalar $q - q^{-1}$",
  lean: { ref: "qou:QOU.StandardModel.HiggsBraidedBundles.chiral_difference", validation: "not_checked" },
  uses: ["prop:higgs-singlet-adjoint-channels"],
  tags: ["categorical-higgs", "skein", "chirality", "exchange-sign"],
});
