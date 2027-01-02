import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:ideal-q-tetrahedron-shape",
  title: "Proof: The angles of the ideal $q$-tetrahedron, and its mirror image",
  uses: ["thm:ideal-q-tetrahedron-shape"],
});
