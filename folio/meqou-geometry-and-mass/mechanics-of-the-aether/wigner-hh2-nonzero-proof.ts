import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wigner-hh2-nonzero",
  title: "Proof that the classical-limit obstruction of $\\mathcal{U}_q(\\mathfrak{sl}_2)$ is not zero",
  of: "prop:wigner-hh2-nonzero",
  uses: ["prop:wigner-hh2-nonzero"],
  cites: ["bergman1978", "gerstenhaber1964", "jantzen2003"],
});
