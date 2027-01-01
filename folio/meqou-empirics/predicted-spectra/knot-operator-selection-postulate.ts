import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:knot-operator-selection",
  label: "rem:knot-operator-selection-postulate",
  title: "Minimum-action selection (postulate)",
  uses: ["meqou-standard-model:prop:knot-operator-selection", "rem:knot-operator-selection-multichannel"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [multi-channel remark](#rem:knot-operator-selection-multichannel)" },
  ],
});
