import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-casimir-jet",
  of: "prop:meson-casimir-jet",
  title: "Proof of the Casimir jet of a product of quantum integers",
  uses: ["prop:meson-casimir-jet"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonCasimirJet.six_qn_jet" },
});
