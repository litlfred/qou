import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-labels",
  title: "Proof of Spin labels and the fundamental object",
  uses: ["prop:spin-labels"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean theorem `spin_labels` checks the dimension bookkeeping:»" },
  ],
});
