import { example } from "../../schema/builders";

export default example({
  interprets: "def:direct-limit-algebra",
  label: "ex:direct-limit-algebra-su2",
  title: "Direct limit algebra for $\\mathrm{SU}(2)$",
  tags: ["su2", "direct-limit", "differential-operators"],
  uses: ["def:direct-limit-algebra", "ex:recursive-brane-tower-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Corrected (issue #18647, owner cards 2026-12-24): the algebras are infinite-dimensional, and the limit is not U(su(2))." },
  ],
});
