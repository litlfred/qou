import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:adjoint-triplet-quadratic-extension",
  renamedFrom: ["prop:weak-triplet-quadratic-extension"],
  title: "Adjoint triplet Lie bracket and commutant on the rank-two quadratic extension",
  proofs: ["prf:adjoint-triplet-quadratic-extension"],
  lean: {
    ref: "qou:QOU.StandardModel.QuadraticExtensionTriplet.weak_triplet_quadratic_extension", validation: "not_checked",
  },
  uses: ["prop:adjoint-triplet-two-strand-vertex"],
  tags: ["adjoint-triplet", "quadratic-extension", "bar-involution", "lie-algebra"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A5-prep) from Annex C prop:weak-triplet-quadratic-extension. Proved sorry-free over arbitrary [CommRing R] in MathlibContrib.Algebra.Regular.QuadraticExtensionTriplet:115.",
    },
  ],
});
