import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-braid-three-faithful",
  of: "prop:hecke-braid-three-faithful",
  title: "Proof of the three-strand braid group embeds in the units of the Hecke algebra at generic q, and does not at a root of unity",
  lean: { ref: "qou:QOU.StandardModel.GaugeHeckeBraidThree.heckeK_not_injective" },
  uses: ["prop:hecke-braid-three-faithful"],
});
