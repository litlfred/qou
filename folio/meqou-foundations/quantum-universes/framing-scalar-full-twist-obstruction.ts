import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:framing-scalar-full-twist-obstruction",
  title: "A framing scalar cannot remove the two-strand full twist unless $q^4 = 1$",
  lean: {
    ref: "qou:QOU.EightfoldWay.MajoranaWritheDoesNotRemoveFullTwist.no_scalar_removes_full_twist",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:framing-scalar-full-twist-obstruction"],
  tags: ["full-twist", "framing", "hecke-algebra", "no-go", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:scalar-does-not-remove-full-twist`) under bean `qou-axp1` Tranche A5a; particle-free `[CommRing R]` no-go identity backed directly by `QOU.EightfoldWay.MajoranaWritheDoesNotRemoveFullTwist.no_scalar_removes_full_twist`.",
    },
  ],
});
