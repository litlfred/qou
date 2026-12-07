import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gb-residue-spectral-sum",
  title: "Proof of the residue spectral sum for the mass trace (Mittag-Leffler form)",
  uses: [
    "prop:gb-residue-spectral-sum",
    "def:cyclotomic-principal-part",
    "prop:categorical-mass-markov",
  ],
  cites: ["jones1987", "ahlfors1979", "lang2002algebra"],
});
