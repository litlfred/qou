import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedron-index-triality",
  renamedFrom: ["meqou-annexes:prf:tetrahedron-index-triality"],
  of: "prop:tetrahedron-index-triality",
  title: "Proof: The threefold symmetry of the tetrahedron index",
  uses: ["prop:tetrahedron-index-triality"],
  lean: { ref: "qou:QOU.QBeta.TetIndexModule.tetrahedron_index_triality" },
});
