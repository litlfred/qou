import { proof } from "../../schema/builders";

export default proof({
  label: "prf:patch-variation-obstruction-aether-extension",
  of: "prop:patch-variation-obstruction-aether-extension",
  title: "Proof of no constant rational target pins the cleared modular equation on three patches, while the quadratic aether extension splits at every patch $q > 1$",
  uses: ["prop:patch-variation-obstruction-aether-extension"],
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.patch_variation_obstruction_and_aether_quadratic_extension",
    validation: "not_checked",
  },
});
