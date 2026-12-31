import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:odd-rank-exterior-chirality",
  title: "Chiral even-exterior space forces an odd strand count",
  lean: {
    ref: "qou:QOU.StandardModel.OddStrands.odd_strands_force_chirality",
    validation: "leanok",
  },
  uses: [],
  tags: ["exterior-algebra", "chirality", "strand-bundle", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:odd-strands-force-chirality`) under bean `qou-axp1` Tranche A4; particle-free `[CommRing K]` statement backed directly by `QOU.StandardModel.OddStrands.odd_strands_force_chirality`.",
    },
  ],
});
