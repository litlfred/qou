import { example } from "../../schema/builders";

export default example({
  interprets: "thm:aether-as-observer-colimit",
  label: "ex:truncated-jet-observer-coend",
  title:
    "Truncated polynomial jets $R_N[z]/(z^{J+1})$, Laurent scaling $R[z, z^{-1}]$, and finite machine rings",
  tags: ["coend", "coalgebra", "counting-ring", "formal-group", "worked-example"],
  lean: {
    ref: "qou:QOU.Core.ObserverCoendColimit.jetGlideFlatSpan_transport_matrixCoeff",
    validation: "leanok",
  },
  uses: [
    "thm:aether-as-observer-colimit",
    "prop:first-step-causal-glide-and-spiroid-opening",
    "def:filtered-dynamical-slice",
  ],
});
