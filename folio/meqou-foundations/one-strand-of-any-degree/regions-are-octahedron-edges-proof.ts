import { proof } from "../../schema/builders";

export default proof({
  label: "prf:regions-are-octahedron-edges",
  title: "Proof that the region equations are the edge equations of octahedra",
  uses: ["prop:regions-are-octahedron-edges"],
});
