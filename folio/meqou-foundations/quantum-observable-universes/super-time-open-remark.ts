import { remark } from "../../schema/builders";

export default remark({
  label: "rem:super-time-open",
  title: "What super time leaves open",
  interprets: "def:super-time",
  uses: [
    "def:super-time",
    "prop:super-time-square",
    "prop:super-time-meeting",
    "prop:priced-least-action",
    "prop:alternating-word-degree",
    "prop:least-action-principle",
    "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
    "prop:q-kostant-square-casimir",
    "def:fixed-strand-q-ilp",
    "prop:braiding-dirac-twist-defect",
  ],
  cites: ["kostant1999"],
  tags: ["time", "dirac", "least-action", "selection-rule"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "17:41Z time-terminology cleanup: replaced prose 'super time' with 'Dirac clock generator' / 'Reeb clock' while preserving label rem:super-time-open, title, and all #def:super-time / #prop:super-time-square link anchors intact.",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
  ],
});
