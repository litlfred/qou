import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedron-index-degree",
  of: "prop:tetrahedron-index-degree",
  title: "Proof: The lowest degree of the tetrahedron index",
  uses: ["prop:tetrahedron-index-degree"],
  lean: { ref: "qou:QOU.QBeta.TetIndexTriality.tet_degree_bound_proved" },
});
