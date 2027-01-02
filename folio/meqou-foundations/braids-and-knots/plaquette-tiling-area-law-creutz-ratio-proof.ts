import { proof } from "../../schema/builders";

export default proof({
  label: "prf:plaquette-tiling-area-law-creutz-ratio",
  renamedFrom: ["prf:plaquette-loop-area-law"],
  of: "prop:plaquette-tiling-area-law-creutz-ratio",
  title: "Proof of the plaquette area law and division-free Creutz identity",
  uses: ["prop:plaquette-tiling-area-law-creutz-ratio"],
  lean: {
    ref: "qou:QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading.plaquette_loop_every_item",
  },
});
