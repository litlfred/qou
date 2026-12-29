import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:skew-poisson-integration",
  label: "rem:reducible-reps",
  lean: { ref: "qou:QOU.UqSl2.Reducible.reducible_every_item" },
  title: "Reducible representations and fixed points",
  tags: ["knot-group", "psl2", "groebner-basis", "pbw"],
  uses: ["prop:skew-poisson-integration", "def:quantum-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxm. Lean: BraidKnotOctonion/ReducibleRepresentations.lean, with MathlibExt/BurnsideDensity.lean, MathlibExt/ReducibleTriangular.lean and BraidKnotOctonion/UqSl2PBWEveryRing.lean. The fixed points are over any field, the characters and the quantum group over every commutative ring. Corrected: a reducible representation need not have a common axis or be abelian, the graded algebra is commutative only for q^2 = 1, and the basis theorem does hold over the ring of the parameter. The last paragraph restates hypotheses and conclusion of the integration theorem, which has its own Lean proof." },
  ],
});
