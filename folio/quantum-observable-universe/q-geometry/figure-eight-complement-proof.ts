import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-complement",
  title: "Proof that the figure-eight knot complement is two regular ideal tetrahedra",
  uses: ["thm:figure-eight-complement", "prop:gluing-criterion", "thm:ideal-tetrahedron-volume", "prop:ideal-gluing-presentation"],
});
