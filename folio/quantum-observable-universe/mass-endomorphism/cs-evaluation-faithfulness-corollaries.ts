import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cs-evaluation-faithfulness-corollaries",
  title: "Corollaries of Chern--Simons faithfulness and relation to Mostow rigidity",
  interprets: "conj:cs-evaluation-faithfulness",
  uses: ["conj:cs-evaluation-faithfulness", "prop:yekutieli-lifting", "thm:hyperbolic-volume-topological-invariant"],
  tags: ["chern-simons", "faithfulness", "mostow-rigidity", "algebraic-independence"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". Item 2 said that the lifting proposition guarantees $\\kappa_n \\neq 0$ for all $n$. It does not; non-vanishing is now a hypothesis." },
  ],
});
