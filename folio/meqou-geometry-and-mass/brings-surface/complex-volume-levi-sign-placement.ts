import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:complex-volume-levi-sign-placement",
  title: "Chiral knot complements versus the unit tangent bundle for the Levi grading sign",
  uses: ["prop:levi-grading-sign-is-bring-orientation"],
  lean: {
    ref: "qou:QOU.StandardModel.ComplexVolumeSign.complex_volume_sign_placement",
  },
  proofs: ["prf:complex-volume-levi-sign-placement"],
  tags: ["brings-surface", "chirality", "complex-volume", "levi-grading"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:complex-volume-sign-placement`) under bean `qou-axp1` Tranche A3. Machine-checked sorry-free in `QOU/StandardModel/ComplexVolumeSignPlacement.lean` (`complex_volume_sign_placement`) over any linearly ordered abelian group `A` (`[AddCommGroup A] [LinearOrder A] [IsOrderedAddMonoid A]`).",
    },
  ],
});
