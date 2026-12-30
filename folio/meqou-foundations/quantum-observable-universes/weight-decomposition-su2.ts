import { example } from "../../schema/builders";

export default example({
  interprets: "thm:weight-decomposition-exists",
  label: "ex:weight-decomposition-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Coordinate.weight_projector_every_item" },
  title:
    "Constructive weight decomposition for $\\mathrm{SU}(2)$",
  tags: ["su2", "weight-decomposition", "constructive", "peter-weyl"],
  uses: [
    "thm:weight-decomposition-exists",
    "ex:maximal-torus-su2",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxw. Lean: QOU/Transcendental/Representations/TorusWeightProjector.lean for the integral, BraidKnotOctonion/SL2TorusWeights.lean and MathlibExt/GradedDifferentialForms.lean for the grading. The action is now right translation, as in ex:categorical-reeb-derivation-su2 and ex:weight-decomposition-def-su2: under left translation every left-invariant form has weight 0." },
  ],
});
