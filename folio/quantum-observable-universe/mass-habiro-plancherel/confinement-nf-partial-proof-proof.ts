import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-nf-partial-proof",
  title: "Proof of the LP-duality steps toward confinement → NF-structure forcing",
  uses: [
    "prop:confinement-nf-partial-proof",
    "def:lp-duality-hypothesis-class",
    "prop:alpha-shift-torus-knot",
  ],
  cites: ["schrijver1986theory", "goldman-tucker1956", "macdonald1995"],
});
