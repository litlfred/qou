import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jet-prolongation-C",
  title: "Proof of Archimedean realisation of jet prolongation",
  uses: ["cor:jet-prolongation-C"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The metric-compatibility paragraph is the narrative version of `MathlibExt.DerivationConnection.jet_prolongation_metric` and its lemmas `isCompatible_sum`, `isCompatible_tensor` and `DerivConnection.tensor` (module `MathlibExt.DerivationConnection`): one fixed vector field $X$ is a derivation of the function ring, and the argument is the same for each $X$." },
  ],
});
