import { proof } from "../../schema/builders";

export default proof({
  label: "prf:derived-mass-formula-light-isotopes",
  title: "Proof of Derived-only mass formula reproduces light atomic masses to sub-percent",
  uses: ["prop:derived-mass-formula-light-isotopes"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Witness:** `derived-only-formula.witness.json`." },
    {
      kind: "note",
      body: "The canonical evaluation is recorded in derived-only-formula.witness.json, now under fsh-guts/deprecated/computations/.",
    },
  ],
});
