import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:frobenius-gram-matrix",
  label: "rem:frobenius-gram-matrix-spectra",
  title: "Rank, spectra and signatures of the $H_3(q)$ Gram matrix",
  lean: { ref: "qou:QOU.BraidKnot.ThreeStrandGram.gram_spectrum_every_item", validation: "not_checked" },
  uses: ["prop:frobenius-gram-matrix", "prop:markov-gram-star-positive"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "The two characteristic polynomials, the radical, the signs of a and b and the two values that show indefiniteness are proved over a commutative ring in QOU.BraidKnot.ThreeStrandGram.gram_spectrum_every_item (BraidKnotOctonion/ThreeStrandGramSpectrum.lean). Axioms propext, Classical.choice, Quot.sound at most. The decimals at q_0 are evaluations and stay outside Lean. Issue #21366." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "(Superseded 2026-12-28.) Moved from the statement of prop:frobenius-gram-matrix (owner standing rule 2026-12-11, rules 3 and 4: keep the proved part, unproved trailing claims become a remark): the rank consequence, the two characteristic polynomials, the eigenvalues and signatures, and the decimal spectrum at q_0. The Lean of the proposition proves the entries, the determinant, the kernel vector and the leading minor; the characteristic polynomials are not formalised. The positivity of the star pairing is proved separately in prop:markov-gram-star-positive.",
    },
    { kind: "note", date: "2026-12-14", body: "(Superseded 2026-12-28.) The characteristic polynomials and decimals are not formalised (moved from prose)." },
  ],
  tags: ["gram-matrix", "markov-trace", "signature", "star-pairing"],
});
