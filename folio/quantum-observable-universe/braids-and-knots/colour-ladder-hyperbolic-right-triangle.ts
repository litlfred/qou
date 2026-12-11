import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-ladder-hyperbolic-right-triangle",
  title: "The colour-ladder number c_k is the cosine of a hyperbolic right-triangle angle",
  lean: {
    ref: "qou:QOU.MassTheory.MTower.KenyonChainGreen.colour_ladder_hyperbolic_right_triangle",
    validation: "leanok",
  },
  uses: ["prop:colour-ladder-massive-kenyon-chain"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Promoted from rem:colour-ladder-massive-kenyon-chain-geometry (bean qou-u7rv). The Minkowski algebra of the triangle (hyperboloid points, Pythagoras, tangent products) is right_triangle_minkowski over any commutative ring (QOU/MassTheory/MTower/KenyonChainGeometryCore.lean); the evaluation at cosh, sinh, tanh, arccos is one archimedean step, colour_ladder_hyperbolic_right_triangle (QOU/Transcendental/MassTheory/MTower/KenyonChainHyperbolicTriangle.lean). Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  tags: ["kenyon", "hyperbolic-geometry", "right-triangle", "colour-ladder"],
});
