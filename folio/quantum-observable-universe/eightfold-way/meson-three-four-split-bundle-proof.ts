import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-three-four-split-bundle",
  of: "prop:meson-three-four-split-bundle",
  title: "Proof of the readings of the kaon-to-pion core",
  uses: ["prop:meson-three-four-split-bundle"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonThreeByFourCharacterization.twelve_factorizations_cyclotomic_gapsR" },
});
