import { proof } from "../../schema/builders";

export default proof({
  label: "prf:five-two-complement",
  title: "Proof that the complement of the knot $5_2$ is three ideal tetrahedra",
  uses: [
    "thm:five-two-complement",
    "thm:figure-eight-complement",
    "prop:gluing-criterion",
    "prop:five-two-volume-constant",
    "prop:five-two-four-ideal-tetrahedra",
    "thm:ideal-tetrahedron-volume",
    "prop:ideal-gluing-presentation",
  ],
});
