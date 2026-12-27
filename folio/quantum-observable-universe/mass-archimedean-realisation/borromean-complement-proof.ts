import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-complement",
  title: "Proof that the complement of the Borromean rings is two regular ideal octahedra",
  uses: ["thm:borromean-complement", "prop:borromean-octahedral-tiling", "thm:ideal-tetrahedron-volume"],
});
