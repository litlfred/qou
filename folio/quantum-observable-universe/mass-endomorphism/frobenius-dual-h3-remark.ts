import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-dual-h3-remark",
  title: "Degeneracy on H_3 and existence of the Frobenius dual",
  lean: { ref: "qou:QOU.BraidKnot.ThreeStrandGram.frobenius_dual_every_item" },
  interprets: "def:frobenius-dual-h3",
  uses: [
    "def:frobenius-dual-h3",
    "prop:frobenius-gram-matrix",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elwx. Lean: BraidKnotOctonion/FrobeniusDualThreeStrand.lean, QOU.BraidKnot.ThreeStrandGram.frobenius_dual_every_item, over every commutative ring. Parts 1 to 3 are the first and third clauses of the theorem." },
  ],
});
