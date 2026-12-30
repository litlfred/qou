import { remark } from "../../schema/builders";

export default remark({
  interprets: "lem:genus-from-hecke-completeness",
  label: "rem:torus-evaluation-block-rank",
  title: "The torus-knot evaluation matrix is block-diagonal, so its rank is bounded below five",
  lean: { ref: "qou:QOU.BraidKnot.TorusEvaluation.torus_evaluation_every_item" },
  tags: ["torus-knot", "hecke-algebra", "rank", "genus", "structural-obstruction"],
  uses: ["lem:genus-from-hecke-completeness"],
  computation: {
    engine: "sympy",
    script: "computations/audits/genus_completeness_rank_probe.py",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxb. Lean: BraidKnotOctonion/TorusEvaluationRanks.lean, over every field with q^4 and q^6 different from 1. The page said that the self-consistent criterion has no fixed point. That is false: it is met at genus two, and at no other genus g >= 1. The ranks at every genus are now proved; they rested on a symbolic computation for g = 1 to 7." },
    {
      kind: "note",
      date: "2026-09-15",
      body: "Separated out of `lem:genus-from-hecke-completeness`, whose statement previously read the count and the span as equivalent (\"Equivalently, the count ... first reaches or exceeds 5 at genus g = 4\"). They are not equivalent — six vectors in a five-dimensional space need not span it — and here the span provably fails. The count half is true and stays in the lemma; the span half is false and is recorded here with its scope.",
    },
  ],
});
