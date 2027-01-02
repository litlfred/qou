import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:framing-scalar-full-twist-obstruction",
  renamedFrom: ["prop:scalar-does-not-remove-full-twist"],
  title: "A framing scalar cannot remove the two-strand full twist unless $q^4 = 1$",
  lean: {
    ref: "qou:QOU.EightfoldWay.MajoranaWritheDoesNotRemoveFullTwist.no_scalar_removes_full_twist",
  },
  uses: [],
  proofs: ["prf:framing-scalar-full-twist-obstruction"],
  tags: ["full-twist", "framing", "hecke-algebra", "no-go", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex C (`prop:scalar-does-not-remove-full-twist`) under bean `qou-axp1` Tranche A5a (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and source `lean` validation mark preserved.",
    },
  ],
});
