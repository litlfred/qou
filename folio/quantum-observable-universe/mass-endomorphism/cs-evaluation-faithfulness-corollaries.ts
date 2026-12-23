import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cs-evaluation-faithfulness-corollaries",
  title: "Corollaries of Chern--Simons faithfulness and relation to Mostow rigidity",
  interprets: "conj:cs-evaluation-faithfulness",
  uses: ["conj:cs-evaluation-faithfulness", "prop:yekutieli-lifting"],
  tags: ["chern-simons", "faithfulness", "mostow-rigidity", "algebraic-independence"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "DRAFT, not approved (asked on a card 2026-12-23): item 2 said that the lifting proposition guarantees $\kappa_n \neq 0$ for all $n$. It does not; non-vanishing is now a hypothesis." },
  ],
});
