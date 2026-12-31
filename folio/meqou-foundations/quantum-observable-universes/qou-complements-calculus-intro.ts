import { prose } from "../../schema/builders";

/** Opening narrative (owner 2026-12-18: every chapter and section opens with an intro giving the thread of results). */
export default prose({
  label: "prose:qou-complements-calculus-intro",
  title: "ComplÃ©ments sur l'opÃ©rateur de Dirac: Complements on the Dirac Operator",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "17:41Z time-terminology cleanup: replaced prose link text '[super time](#def:super-time)' with '[Dirac clock generator](#def:super-time)' while preserving label and link anchor intact.",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
  ],
});
