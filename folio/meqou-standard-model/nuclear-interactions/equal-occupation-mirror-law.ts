import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:equal-occupation-mirror-law",
  title: "The mirror difference of a charge on sites depends only on how often each site is occupied",
  lean: { ref: "qou:QOU.Nuclear.ChargePlacementMirrorLaw.mirrorLaw_forall_iff_uniform" },
  proofs: ["prf:equal-occupation-mirror-law"],
  tags: ["coulomb", "mirror-nuclei"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Bean qou-ii93: the proved part behind `def:site-packed-charge`. Lean, sorry-free, in `MathlibContrib.Algebra.BigOperators.ChargePlacementMirrorLaw`: `mirrorLaw_forall_iff_uniform` (the equivalence), `meanMirror_eq` (the one-site form), `mirrorLaw_of_touching` (mutually touching sites). Lean sums over ordered pairs, which is twice the energy, and allows any total weight; the page takes total weight one. The form with the factor 2Z/(A(A-1)) is `MirrorLaw.mirror_eq`." },
  ],
});
