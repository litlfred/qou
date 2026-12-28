import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:ideal-q-tetrahedron-six-cells",
  title: "Proof: Six ideal $q$-tetrahedra around an edge, two at each angle",
  uses: ["prop:ideal-q-tetrahedron-six-cells"],
});
