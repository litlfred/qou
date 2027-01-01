import { proof } from "../../schema/builders";

export default proof({
  label: "prf:short-smoothings-volume-zero",
  title: "Proof that the first terms of the mass tower are not volumes",
  uses: [
    "prop:short-smoothings-volume-zero",
    "meqou-geometry-and-mass:thm:closed-braid-simplicial-volume",
    "meqou-geometry-and-mass:prf:closed-braid-simplicial-volume",
  ],
});
