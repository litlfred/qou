import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-words-no-cyclic-orbit",
  of: "prop:lepton-words-no-cyclic-orbit",
  title: "Proof of at q = 1 the three charged-lepton words do not lie on one orbit of a cyclic shift",
  lean: { ref: "qou:QOU.StandardModel.LeptonWordPermutationOrbit.closurePerm_electron_ne_muon" },
  uses: ["prop:lepton-words-no-cyclic-orbit"],
});
