import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braiding-eigenvalue-extraction",
  title: "Proof of the extraction of $q$ from the braiding eigenvalues",
  uses: [
    "prop:braiding-eigenvalue-extraction",
    "thm:su2-emergence",
    "def:quantum-observable-universe",
    "def:aether-parameter",
    "conj:fibre-rank-naturality", "conj:fibre-polynomial-growth",
    "conj:braiding-eigenvalue-extraction-conjecture",
  ],
});
