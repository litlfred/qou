import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dolbeault-reading-square",
  title: "Proof that the degree-zero block of the Dolbeault–Dirac square is the Laplacian",
  uses: ["prop:dolbeault-reading-square"],
  cites: ["huybrechts2005-complex-geometry"],
});
