import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:interface-band-between-isospin-weights",
  proofs: ["prf:interface-band-between-isospin-weights"],
  title:
    "The admissible interface band $[z-h,\\,z]$ lies strictly between $\\mu_-$ and $\\mu_+$",
  lean: {
    ref: "qou:QOU.Nuclear.InterfaceBandBetweenIsospinWeights.band_strictly_between",
    validation: "not_checked",
  },
  uses: ["prop:isospin-singlet-binds-more"],
  tags: [
    "isospin",
    "interface",
    "impossibility",
    "two-row-markov-trace",
    "deuteron",
    "trace-convention",
  ],
});
