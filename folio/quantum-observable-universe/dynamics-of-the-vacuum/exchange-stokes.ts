import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exchange-stokes",
  title: "Non-abelian Stokes for the exchange of strands",
  tags: ["braiding", "monodromy", "pure-braid", "non-abelian-stokes", "crossed-module", "pre-transcription"],
  cites: ["artin1925", "yekutieli2015"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.ExchangeStokes.exchange_stokes",
    validation: "leanok",
  },
  uses: ["prop:braiding-dirac-twist-defect"],
  proofs: ["prf:exchange-stokes"],
});
