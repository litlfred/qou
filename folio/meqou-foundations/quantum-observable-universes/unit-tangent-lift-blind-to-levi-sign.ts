import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:unit-tangent-lift-blind-to-levi-sign",
  title: "Unit-tangent lifts preserve orientation and cannot distinguish a Levi grading from its negative",
  lean: {
    ref: "qou:QOU.StandardModel.BraidChiralityBlind.no_equivariant_hypercharge_from_lift",
    validation: "leanok",
  },
  uses: [],
  tags: ["brings-surface", "levi-grading", "orientation", "unit-tangent-bundle"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:braid-chirality-blind-to-hypercharge-sign`) under bean `qou-axp1` Tranche A4; particle-free geometric orientation statement backed directly by `QOU.StandardModel.BraidChiralityBlind.no_equivariant_hypercharge_from_lift`.",
    },
  ],
});
