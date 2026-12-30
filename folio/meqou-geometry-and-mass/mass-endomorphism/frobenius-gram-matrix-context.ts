import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-gram-matrix-context",
  title: "Markov traces of the normal-form basis, coefficients of braid words, and the inverse of $e^-$",
  interprets: "prop:frobenius-gram-matrix",
  tags: ["frobenius", "gram-matrix", "markov-trace", "operator-selection"],
  uses: ["prop:frobenius-gram-matrix", "def:frobenius-dual-h3", "rem:frobenius-dual-h3-remark", "rem:frobenius-gram-matrix-spectra"],
  lean: { ref: "qou:QOU.BraidKnot.ThreeStrandGram.frobenius_dual_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elwx. Lean: BraidKnotOctonion/FrobeniusDualThreeStrand.lean, QOU.BraidKnot.ThreeStrandGram.frobenius_dual_every_item, over every commutative ring. The proposition on operator identification is replaced: at the Markov parameter the duals of single basis elements do not exist, the table named the word s0 s1 s0 (closure the Hopf link) after T(2,3), and its column T(2,5) left out the terms h L_- and s1 of (s0 s1)^2 s0." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Proved in [`MarkovGramDegenerate.lean`](../../quantum-observable-universe/lean/QOU/QBeta/MarkovGramDegenerate.lean): `block_mem_radical` (a zero-weight block lies in the radical) `$\\to$` `gram_det_eq_zero_of_radical_combination` ($\\det G = 0$), with `pairing_descends` and `mem_radical_of_pairing_zero` giving the descent." },
  ],
});
