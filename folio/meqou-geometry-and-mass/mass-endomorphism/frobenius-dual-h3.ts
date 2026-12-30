import { definition } from "../../schema/builders";

export default definition({
  label: "def:frobenius-dual-h3",
  defines: ["frobenius-dual-h3"],
  title: "Frobenius dual $K^\\vee$ in $H_3(q)$",
  lean: {
    ref: "qou:QOU.BraidKnot.ThreeStrandGram.IsDual",
    validation: "not_checked",
  },
  uses: ["prop:frobenius-gram-matrix"],
  cites: ["kassel1995"],
  tags: [
    "frobenius-dual",
    "gram-matrix",
    "hecke-algebra",
    "markov-trace",
    "non-degenerate",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elwx. Lean: BraidKnotOctonion/FrobeniusDualThreeStrand.lean, QOU.BraidKnot.ThreeStrandGram.frobenius_dual_every_item, over every commutative ring. The page defined the dual at z = q^3/(q^2+1) through the inverse of G, which does not exist there. The older definition frobeniusDual (c times the inverse matrix) agrees with this one when the determinant is a unit." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): — [`MarkovGramDegenerate.lean`](../../quantum-observable-universe/lean/QOU/QBeta/MarkovGramDegenerate.lean))" },
  ],
});
