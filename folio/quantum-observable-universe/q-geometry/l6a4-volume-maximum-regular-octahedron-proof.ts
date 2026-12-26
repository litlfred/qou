import { proof } from "../../schema/builders";

export default proof({
  label: "prf:l6a4-volume-maximum-regular-octahedron",
  title: "Proof: the regular-octahedron point is the unique maximiser of the L6a4 volume",
  uses: [
    "prop:l6a4-volume-maximum-regular-octahedron",
    "prop:l6a4-angle-structure-symmetric-point",
    "thm:rivin-concavity-one-tetrahedron",
  ],
});
