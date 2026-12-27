import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-sum-trace-isospin",
  title: "The trace of a sum of crossings over a set of bonds",
  lean: { ref: "qou:QOU.BraidKnot.FrobeniusCharacterRatio.trace_bond_sum" },
  proofs: ["prf:bond-sum-trace-isospin"],
  uses: ["prop:full-twist-two-row-isospin"],
  cites: ["fulton-harris1991"],
  tags: ["frobenius", "character-ratio", "isospin", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, n-strand Casimir cluster). Lean, sorry-free: `FrobeniusCharacterRatio.trace_bond_sum` (b), `rowCount_add_colCount` and `ratio` (a), `trace_generator`; the content sum of a two-row shape is `FrobeniusTwoRow.two_mul_content`, and (c) without division is `BondCountExtensivity.bond_average` whose hypothesis is proved in `FrobeniusTwoRow.frobeniusTwoRowRatio` (it is about q r - q^(-1) s, which `trace_generator` identifies with the trace). The bound z(q + 1/q)/(2(n-1)) in the text follows by hand from 2|B| <= zn; Lean has a weaker form, `BondCountExtensivity.bounded_of_coordination`, with 2|B| <= zn as hypothesis; `allPairs_not_bounded` is the contrast with all pairs." },
  ],
});
