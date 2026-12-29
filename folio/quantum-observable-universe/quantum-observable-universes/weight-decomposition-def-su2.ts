import { example } from "../../schema/builders";

export default example({
  interprets: "def:weight-decomposition",
  label: "ex:weight-decomposition-def-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Coordinate.weight_decomposition_every_item" },
  title: "Horizontal and vertical $1$-forms on $\\mathrm{SU}(2)$",
  uses: ["def:weight-decomposition", "ex:maximal-torus-su2", "ex:higher-forms-su2"],
  tags: ["su2", "weight", "decomposition"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxw. Lean: BraidKnotOctonion/SL2TorusWeights.lean and MathlibExt/GradedDifferentialForms.lean, over every commutative ring. The side of the action (right translation) is now stated." },
  ],
});
