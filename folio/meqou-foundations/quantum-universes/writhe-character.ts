import { definition } from "../../schema/builders";

export default definition({
  label: "def:writhe-character",
  renamedFrom: ["def:coulomb-charge"],
  defines: ["writhe-character"],
  title: "Writhe character and crossing-parity split of a braid word",
  lean: {
    ref: "qou:QOU.Braiding.CoulombCharge",
    validation: "not_checked",
  },
  uses: ["def:gauge-action-groupoid"],
  tags: ["writhe-character", "braid-group", "crossing-asymmetry", "mirror-parity"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Generalised to Volume 0 under bean qou-axp1 (Tranche A5-prep) as the domain-agnostic upstream definition underlying Volume 2 def:coulomb-charge (Q = w/2) and Annex C framing/Koszul blocks.",
    },
  ],
});
