import { remark } from "../../schema/builders";

export default remark({
  label: "rem:derived-mass-formula-light-isotopes-provenance",
  interprets: "def:derived-mass-formula-light-isotopes",
  title: "Provenance of the terms of the derived light-isotope mass formula",
  uses: ["def:derived-mass-formula-light-isotopes"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Witness:** `derived-only-formula.witness.json`." },
    {
      kind: "note",
      body: "The canonical evaluation is recorded in derived-only-formula.witness.json, now under fsh-guts/deprecated/computations/.",
    },
  ],
});
