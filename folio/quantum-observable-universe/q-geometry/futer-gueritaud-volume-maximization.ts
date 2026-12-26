import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:futer-gueritaud-volume-maximization",
  title:
    "Casson–Rivin volume maximisation: an angle structure is a critical point of the volume exactly when its shapes solve the edge and completeness equations",
  lean: {
    ref: "qou:QOU.HyperbolicVolume.Angled.volumeMaximization",
    validation: "not_checked",
  },
  cites: ["futer-gueritaud-angled", "rivin1994"],
  proofs: ["prf:futer-gueritaud-volume-maximization"],
  tags: [
    "hyperbolic-volume",
    "angle-structures",
    "casson-rivin",
    "lobachevsky",
    "gluing-equations",
    "ideal-tetrahedron",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). Module: lean/QOU/Transcendental/HyperbolicVolume/Angled/VolumeMaximization.lean (statement `VolumeMaximization` in Angled/Statement.lean), no sorry and no axiom. The equivalence is `volumeMaximization`; `isCritical_iff` (Angled/Critical.lean) is step 1 of the proof. Core modules covered (shard 2, W1): AngledGluing, AngledGluingCorner, AngledGluingPenner (Penner orthogonality, `sum_mul_eq_zero`), AngledGluingPotential, AngledGluingScaling (`exists_scaling`), AngledGluingTangent (`isTangent_leadingTrailing`), AngledGluingWalk (`exists_curve`, `exists_walk`), GluingGauge, GluingLanes, GluingParity, GluingPieces, GluingSigns, GluingSpin, CuspScaling, EdgeShift, FigureEightTable, HermitianCone, HermitianFrame, LinkFrame (`LinkFrame.rotation_trivial`), SimplexGluingRelabel. Consequences proved separately in Lean and not stated in this block: `isCritical_iff_complete`, `isHyperbolic_of_isCritical`, `exists_quotient_of_isCritical` (connected gluings, via `gluingEquations`, Futer–Guéritaud Prop. 2.5).",
    },
  ],
});
