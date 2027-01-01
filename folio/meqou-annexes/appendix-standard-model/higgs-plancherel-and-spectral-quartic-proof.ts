import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-plancherel-and-spectral-quartic",
  of: "thm:higgs-plancherel-and-spectral-quartic",
  title:
    "Proof of the identities for $[3]_q$, the equal-entry power sums, the seven-term Lagrange identity and the cleared quadratic relation",
  uses: [
    "thm:higgs-plancherel-and-spectral-quartic",
    "meqou-foundations:thm:plancherel-quantum-dimension-and-spectral-quartic",
  ],
});
