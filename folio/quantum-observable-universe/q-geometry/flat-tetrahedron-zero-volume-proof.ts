import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flat-tetrahedron-zero-volume",
  title: "Proof that a flat ideal tetrahedron has zero volume",
  uses: ["thm:flat-tetrahedron-zero-volume"],
  cites: ["milnor1982", "zagier1986"],
});
