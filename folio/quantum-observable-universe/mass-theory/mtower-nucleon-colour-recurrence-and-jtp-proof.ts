import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mtower-nucleon-colour-recurrence-and-jtp",
  title:
    "Proof of the symbolic coloured Jones identities, Hahn–Exton contiguity, and $q$-Askey span obstructions",
  uses: ["prop:mtower-nucleon-colour-recurrence-and-jtp"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"In Lean, `nucleon_colour_recurrence_items` (sibling `.lean`) collects the identities of both items.\"" },
  ],
});
