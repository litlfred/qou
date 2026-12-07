import { proof } from "../../schema/builders";

export default proof({
  label: "prf:antiparticle-crossing-reversal",
  title: "Proof of crossing reversal, braid inversion and the antiparticle",
  uses: [
    "prop:antiparticle-crossing-reversal",
    "def:crossing-energy",
    "def:coulomb-charge",
    "def:antiparticle",
    "def:categorical-proton",
    "prop:t-from-trace-cyclicity",
    "conj:topological-mass-formula",
  ],
});
