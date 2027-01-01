import { proof } from "../../schema/builders";

export default proof({
  label: "prf:component-chirality-gluing",
  title: "Proof: Chirality per component, and the gluing obstruction",
  lean: { ref: "qou:QOU.Core.ComponentChirality.component_chirality_gluing" },
  uses: ["prop:component-chirality-gluing"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: This is `mixed_chirality_obstruction`, with the last step `mixed_chirality_obstruction_delta_sq`." },
  ],
});
