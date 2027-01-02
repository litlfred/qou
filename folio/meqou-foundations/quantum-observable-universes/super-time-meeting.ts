import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:super-time-meeting",
  title: "The generator of a meeting is an anticommutator of Dirac symbols",
  lean: {
    ref: "qou:QOU.QuantumGroup.SuperTime.super_time_meeting",
    validation: "not_checked",
  },
  uses: [
    "def:super-time",
    "prop:super-time-square",
  ],
  proofs: ["prf:super-time-meeting"],
  tags: ["time", "dirac", "twist", "casimir", "braiding"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "17:41Z time-terminology cleanup: replaced prose 'super time' with 'Dirac clock generator' while preserving label prop:super-time-meeting, lean.ref QOU.QuantumGroup.SuperTime.super_time_meeting, and #def:super-time link intact.",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
  ],
});
