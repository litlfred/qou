import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gb-residue-spectral-sum",
  title: "Proof: the residue spectral sum for the mass trace (partial-fraction form)",
  uses: [
    "prop:gb-residue-spectral-sum",
    "prop:full-pole-structure-mass-trace",
    "prop:categorical-mass-markov",
  ],
  cites: ["jones1987", "lang2002algebra"],
});
