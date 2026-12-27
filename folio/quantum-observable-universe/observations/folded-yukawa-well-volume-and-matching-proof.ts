import { proof } from "../../schema/builders";

export default proof({
  label: "prf:folded-yukawa-well-volume-and-matching",
  of: "prop:folded-yukawa-well-volume-and-matching",
  title: "Proof: The folded Yukawa well is smooth at the surface and keeps its volume",
  uses: ["prop:folded-yukawa-well-volume-and-matching"],
  lean: { ref: "qou:QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell.foldedYukawa_C1_boundary_and_greens_jump" },
});
