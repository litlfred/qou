import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kenyon-critical-laplacian-dirac-factorisation",
  title:
    "Kenyon's factorisation of the critical Laplacian, $\\bar D^{*}\\bar D = \\Delta_G \\oplus \\Delta_{G^{*}}$, for every rotation system over a commutative $*$-ring",
  lean: {
    ref: "qou:QOU.Core.KenyonRotationSystem.kenyon_rotation",
    validation: "not_checked",
  },
  cites: ["kenyon2002"],
  proofs: ["prf:kenyon-critical-laplacian-dirac-factorisation"],
  tags: ["kenyon", "isoradial", "discrete-dirac-operator", "graph-laplacian", "rotation-system", "star-ring"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Modules: lean/QOU/Core/KenyonDiracLaplacian.lean, lean/QOU/Core/KenyonRotationSystem.lean, " +
        "lean/QOU/Core/KenyonFcc111.lean, no sorry and no axiom (two finite checks by decide: triangle_cornerBalanced, " +
        "singleEdge_not_cornerBalanced). The statement is kenyon_rotation (KenyonRotationSystem.lean), proved as " +
        "kenyon_lemma_6_1 applied to RotationSystem.cornerBalanced. Definitions: PlaneGraph, dual, sgnV, sgnF, lap, dirac, " +
        "diracSq, CornerBalanced (KenyonDiracLaplacian.lean); RotationSystem, flip, toPlaneGraph (KenyonRotationSystem.lean). " +
        "Steps: isoradial_entries, diracSq_vertex, diracSq_face, diracSq_vertex_face, diracSq_vertex_face_eq_zero, " +
        "diracSq_face_vertex_eq_zero, lap_eq_incidence. The example is QOU.Core.KenyonFcc111.kenyon_fcc111 with layer_iff, " +
        "layer_nn and tri_cornerBalanced. Import tree of the lean.ref: Mathlib and KenyonDiracLaplacian only. Ring-first: " +
        "no Real, no Matrix.",
    },
  ],
});
