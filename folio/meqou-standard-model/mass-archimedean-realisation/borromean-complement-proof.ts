import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-complement",
  title: "Proof that the complement of the Borromean rings is two regular ideal octahedra",
  uses: ["thm:borromean-complement", "meqou-geometry-and-mass:prop:borromean-ideal-octahedra-volume", "meqou-geometry-and-mass:thm:ideal-tetrahedron-volume"],
});
