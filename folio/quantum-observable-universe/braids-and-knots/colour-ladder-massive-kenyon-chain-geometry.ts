import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:colour-ladder-massive-kenyon-chain",
  label: "rem:colour-ladder-massive-kenyon-chain-geometry",
  title: "The massive Kenyon chain over the reals: hyperbolic angles and strip geometry",
  uses: [
    "prop:colour-ladder-massive-kenyon-chain",
    "prop:colour-ladder-hyperbolic-right-triangle",
    "prop:colour-ladder-green-function-unique",
  ],
  cites: ["kenyon2002", "boutillier-detiliere-raschel2017"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Moved from the statement of prop:colour-ladder-massive-kenyon-chain (owner standing rule 2026-12-11, rule 3): the real evaluations and angle readings of items 1, 2, 3, 5, 7 and 8, and the existence of the positive root of the matching curve, which the bundled Lean `QOU.MassTheory.MTower.KenyonChainKron.colour_ladder_massive_kenyon_chain` (ordered field) does not state. Several of them are proved over ℝ in the evaluation layer behind the transcendental boundary: `mass_sq_sinh`, `qIntBal_sinh` (QOU/Transcendental/MassTheory/MTower/MassiveKenyonChainReal), `stripTan_mass`, `cos_sq_stripAngle`, `cos_sq_stepAngle`, `stepAngle_add_gt`, `stepAngle_lt`, `turning_pos`, `turning_tendsto`, `turning_limit_pos` (QOU/Transcendental/MassTheory/MTower/KenyonChainKronReal), `tri_angles_close`, `tri_curve_exists_unique`, `tri_family` (QOU/Transcendental/MassTheory/MTower/TriangularStripReal). The hyperbolic right-triangle reading of c_k and the uniqueness of the decaying Green function on Z are now proved in prop:colour-ladder-hyperbolic-right-triangle and prop:colour-ladder-green-function-unique (bean qou-u7rv, 2026-12-11).",
    },
  ],
  tags: ["kenyon", "isoradial", "massive-laplacian", "hyperbolic-geometry", "electrical-network"],
});
