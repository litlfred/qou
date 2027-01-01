import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-loop-prefactor-provenance",
  title: "Proof of the split of the 1-loop prefactor law into an invariant exponent and a saddle-forced constant",
  uses: ["prop:one-loop-prefactor-provenance", "meqou-geometry-and-mass:thm:rivin-concavity-one-tetrahedron"],
  cites: ["dimofte-gukov-lenells-zagier-2009"],
});
