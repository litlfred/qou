import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ariki-koike-algebra-basis",
  title: "A basis of the Ariki–Koike algebra over every ring",
  lean: { ref: "qou:ArikiKoike.words_independent" },
  proofs: ["prf:ariki-koike-algebra-basis"],
  uses: ["prop:power-sums-of-murphy-operators"],
  cites: ["ariki-koike1994"],
  tags: ["ariki-koike-algebra", "hecke-algebra", "complex-reflection-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 1). Lean: BraidKnotOctonion/ArikiKoike/Basis.lean, words_independent; that the words span is Alg.span_eq_top in Presentation.lean; together they are wordBasis, and the rank is finrank_alg. Lean counts strands from 0 and has n + 1 of them. The words of Lean are the products of this page. The proof here uses three paragraphs of the proof of prop:ariki-koike-simple-modules, which do not use this page; the graph records only the dependency in the other direction. The remarks on the annulus and the examples are not in these files." },
  ],
});
