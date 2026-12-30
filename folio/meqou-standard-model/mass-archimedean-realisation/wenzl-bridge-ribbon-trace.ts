import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wenzl-bridge-ribbon-trace",
  title: "The ribbon trace of a Hecke-type braiding is the unique Markov trace",
  lean: {
    ref: "qou:QOU.MassTheory.WenzlBridgeRibbonTrace.wenzl_bridge_ribbon_trace",
  },
  proofs: ["prf:wenzl-bridge-ribbon-trace"],
  uses: ["prop:wenzl-bridge-jimbo-model"],
  cites: ["jones1987", "turaev1994"],
  tags: ["wenzl-bridge", "markov-trace", "uniqueness", "ribbon-category", "partial-trace", "hecke-algebra"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-25",
      body: "Split out of conj:wenzl-bridge-applicability-qou (bean qou-11n7): Steps 1-3 of its argument, proved for any linear ribbon category under the hypotheses stated. What stays in the conjecture is that the aether's fundamental object meets these hypotheses with $\\theta\\delta^{-1} = q^3/(q^2+1)$.",
    },
  ],
});
