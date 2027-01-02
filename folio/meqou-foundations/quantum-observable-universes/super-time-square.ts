import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:super-time-square",
  title: "The square of super time is the Casimir plus one",
  lean: {
    ref: "qou:QOU.QuantumGroup.SuperTime.super_time_square",
    validation: "not_checked",
  },
  uses: [
    "def:super-time",
  ],
  cites: ["kostant1999"],
  proofs: ["prf:super-time-square"],
  tags: ["time", "dirac", "twist", "casimir", "sl2"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "17:41Z time-terminology cleanup: replaced prose 'super time' with 'Dirac clock generator' while preserving label prop:super-time-square, title, lean.ref QOU.QuantumGroup.SuperTime.super_time_square, and #def:super-time link intact.",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
  ],
});
