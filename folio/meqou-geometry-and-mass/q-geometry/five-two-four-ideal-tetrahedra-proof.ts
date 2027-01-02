import { proof } from "../../schema/builders";

export default proof({
  label: "prf:five-two-four-ideal-tetrahedra",
  title: "Proof that the four ideal tetrahedra triangulate the quotient by Riley's group of $5_2$",
  uses: ["prop:five-two-four-ideal-tetrahedra", "thm:five-two-complement"],
});
