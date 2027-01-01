import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-nf-partial-proof",
  title: "Proof of the LP-duality steps toward confinement → NF-structure forcing",
  uses: [
    "meqou-foundations:prop:ordered-ring-farkas",
    "meqou-foundations:thm:lp-duality-ordered-ring",
    "prop:confinement-nf-partial-proof",
    "def:lp-duality-hypothesis-class",
    "prop:alpha-shift-torus-knot",
  ],
  cites: ["goldman-tucker1956", "macdonald1995"],
  citedSteps: [{ cite: "macdonald1995" }],
});
