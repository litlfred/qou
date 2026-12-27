import { proof } from "../../schema/builders";

export default proof({
  label: "prf:plaquette-loop-area-law",
  of: "prop:plaquette-loop-area-law",
  title: "Proof: A loop tiled by plaquettes obeys the area law, and the Creutz ratio removes the perimeter",
  uses: ["prop:plaquette-loop-area-law"],
  lean: { ref: "qou:QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading.wilsonRectAreaExpectation_eq_pow_area" },
});
