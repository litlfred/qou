import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ugb-buchberger-commutative-ground",
  title: "Remark (Buchberger's criterion over a commutative ground ring)",
  interprets: "thm:buchberger",
  tags: ["groebner-basis", "buchberger", "s-polynomial", "unital", "composition-diamond"],
  cites: ["bokutchen2015pbw"],
  uses: ["thm:buchberger", "def:unital", "def:s-polynomial", "def:admissible-system"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-15",
      body: "Added on the owner's decision of 2026-12-15 (\"Separate remark block\"); not part of the source paper (Leitner & Pawloski). It compares Theorem 8 with the commutative-algebra caveat in Bokut & Chen's survey, section 1 (library/arxiv-1502.06472v1/sections/sec-000-1-introduction.md). Check report: bean qou-bzj5.",
    },
  ],
});
