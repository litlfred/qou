import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-levi-gl3-action-commutes",
  of: "prop:colour-levi-gl3-action-commutes",
  title: "Proof of under the Levi braiding hypothesis, the colour braidings on W to the n commute with the quantum gl3 generators",
  lean: { ref: "qou:QOU.StandardModel.ColourLeviA2.colourStrand_commute_raise" },
  uses: ["prop:colour-levi-gl3-action-commutes"],
});
