import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:adjoint-triplet-two-strand-vertex",
  renamedFrom: ["prop:weak-triplet-vertex"],
  title: "The two-strand symmetric-channel adjoint triplet admits a unique equivariant strand vertex",
  proofs: ["prf:adjoint-triplet-two-strand-vertex"],
  lean: {
    ref: "qou:QOU.StandardModel.WeakTripletVertex.weak_triplet_vertex", validation: "not_checked",
  },
  uses: ["prop:hecke-relations-from-braiding"],
  tags: ["hecke-algebra", "adjoint-triplet", "exclusion-channel", "symmetric-channel", "vertex"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A5-prep) from Volume 2 prop:weak-triplet-vertex. Proved sorry-free over arbitrary [CommRing R] in MathlibContrib.Data.Fin.WeakTripletVertex:393.",
    },
  ],
});
