import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-bridge-collapsed-triangulation-complement",
  title:
    "The collapsed octahedral triangulation of a $2$-bridge diagram triangulates the complement of the link drawn by the diagram",
  lean: {
    ref: "qou:QOU.Core.OctahedralGluing.Word.exists_drawn_complement",
    validation: "not_checked",
  },
  uses: ["prop:two-bridge-one-loop-torsion"],
  cites: ["garoufalidis-yoon-2024"],
  proofs: ["prf:two-bridge-collapsed-triangulation-complement"],
  tags: [
    "two-bridge",
    "ideal-triangulation",
    "layered-triangulation",
    "knot-complement",
    "pillowcase",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). Module: lean/QOU/Transcendental/SimplexGluing/WordDrawing.lean (`Word.exists_drawn_complement`), no sorry and no axiom. Proof route: `Word.exists_bridge` (WordBridge.lean), `exists_bridge_sphere` (BridgeSphere.lean), `exists_bridge_isotopy` (BridgeIsotopy.lean), `word_twist` (WordTwist.lean); the hypothesis `HalfTwists Ψ` is met by `exists_half_twists` (HalfTwists.lean), and `half_twist_crossing` (CrossingDrawing.lean) reads off that each layer draws its crossing. Core modules covered (shard 2, W3): SimplexGluing, SimplexGluingCone, SimplexGluingFlip, SimplexGluingHolonomy, SimplexGluingRestrict, SimplexGluingSupport, TwoBridgeCuspCurve, TwoBridgeFlat, TwoBridgeFlatClassification, TwoBridgeFlatConverse, TwoBridgeFlatRows, TwoBridgeKnotGroup, TwoBridgeMeridian, TwoBridgeSpaceGlue (`Word.tetGlue`), TetrahedraPotential, TetrahedronLayer, GroupoidLoops, RowEdges, RowFlips, RowNames, RowRespects, RowTable, WordRow, EndStrip, EndTable, EndTiles, Band, Fan, FourArcs, Pillowcase, SlopeRelation (`Bridge`), StrandRelation, FoldedProduct, SurfaceGluing, SurfaceBlock, TriangleFlip, FlipDrawing, CrossingMirror. Related, not stated here: `Word.fundamentalGroup_equiv_dehnGroup` (the glued space is path connected and Hausdorff with fundamental group the Dehn-presentation knot group) and `QOU.Archimedean.IdealPoincareGlobalStep.figureEightDiagram_isHyperbolic`.",
    },
  ],
});
