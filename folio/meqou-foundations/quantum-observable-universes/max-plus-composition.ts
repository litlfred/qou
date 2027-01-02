import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:max-plus-composition",
  title: "On positive matrices the degree turns composition into max-plus composition",
  lean: {
    ref: "qou:QOU.LeastAction.MaxPlusComposition.max_plus_composition",
    validation: "not_checked",
  },
  uses: ["lem:degree-max-plus-homomorphism", "def:dequantised-action"],
  proofs: ["prf:max-plus-composition"],
  tags: ["least-action", "tropical", "dequantisation", "enriched-category", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
  ],
});
