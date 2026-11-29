import { example } from "../../schema/builders";

export default example({
  label: "ex:additive-multiplicative",
  title: "Example 4.1.9 ($\\mathbb{G}_a$, $\\mathbb{G}_m$ and height)",
  lean: { ref: "qou:QOU.FormalGroups.multiplicative", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `QOU.FormalGroups.FormalGroupLaw.additive` and `QOU.FormalGroups.multiplicative` (qou package) are the laws $x + y$ and $x + y + xy$ of 4.1.9.1; heights are not formalised. Existing declarations, not re-checked in this session." },
  ],
  tags: ["additive-group", "multiplicative-group", "height"],
  uses: ["rem:coordinates-and-laws"],
  cites: ["leitner2005", "frohlich1968", "lazard1975"],
});
