import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:ideal-q-tetrahedron-figure-eight",
  title: "Proof: Two ideal $q$-tetrahedra glue to the figure-eight complement only at $q = 1$",
  uses: ["thm:ideal-q-tetrahedron-figure-eight"],
});
