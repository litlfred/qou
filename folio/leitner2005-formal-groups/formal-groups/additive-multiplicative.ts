import { example } from "../../schema/builders";

export default example({
  label: "ex:additive-multiplicative",
  title: "Example 4.1.9 ($\\mathbb{G}_a$, $\\mathbb{G}_m$ and height)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.multiplicative", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean: `QOU.FormalGroups.FormalGroupLaw.additive` (qou package) and `Leitner2005.Thesis.multiplicative` (with `multiplicative_isComm`) are the laws $x + y$ and $x + y + xy$ of 4.1.9.1, both sorry-free and commutative. Heights are not formalised. The earlier ref `qou:QOU.FormalGroups.multiplicative` named a declaration that never existed; corrected 2026-12-04." },
  ],
  tags: ["additive-group", "multiplicative-group", "height"],
  uses: ["rem:coordinates-and-laws"],
  cites: ["leitner2005", "frohlich1968", "lazard1975"],
});
