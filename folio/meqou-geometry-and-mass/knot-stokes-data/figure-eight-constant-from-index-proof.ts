import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-constant-from-index",
  renamedFrom: ["meqou-annexes:prf:figure-eight-constant-from-index"],
  of: "prop:figure-eight-constant-from-index",
  title: "Proof: The figure-eight Stokes constant 3 from two index coefficients",
  uses: ["prop:figure-eight-constant-from-index", "prop:tetrahedron-index-triality"],
  lean: { ref: "qou:QOU.QBeta.FourOneIndex.figure_eight_constant_from_index" },
});
