import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cocenter-trace-and-outer-derivation-wall",
  of: "prop:cocenter-trace-and-outer-derivation-wall",
  title:
    "Proof of Hochschild cocenter factorisation, conjugation quantifier blindness, and outer-derivation criterion",
  uses: [
    "prop:cocenter-trace-and-outer-derivation-wall",
    "meqou-geometry-and-mass:prop:block-rigidity",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
  ],
  cites: ["weibel1994", "jones1987"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The vanishing of HH^1 for generic q is proved in the text with matrix units instead of cited.",
    },
  ],
});
