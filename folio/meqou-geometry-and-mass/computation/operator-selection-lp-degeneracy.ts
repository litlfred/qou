import { remark } from "../../schema/builders";

export default remark({
  label: "rem:operator-selection-lp-degeneracy",
  title: "The operator-selection program: degeneracy, strong duality and complementary slackness",
  interprets: "prop:operator-selection-lp",
  uses: ["meqou-foundations:thm:lp-duality-ordered-ring", "prop:operator-selection-lp"],
  tags: ["linear-programming", "lp-duality", "degeneracy"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fix round after independent review, three defects. (1) The degeneracy paragraph had a sentence without a verb and concluded y_0* = 0 from strong duality without the box: strong duality gives n_target y_0* - M sum w* = 0, so y_0* = 0 needs w* = 0; now said, with item 4 as the inequality. (2) The title and the higher-strand paragraph claimed complementary slackness, which the remark never stated or derived; a short section now derives it from the weak-duality identity of the proposition. (3) The higher-strand paragraph said feasibility and strong duality hold for every n, contradicting the feasibility section, where non-emptiness needs t_j >= 0 or is an extra hypothesis; both are now conditional on non-emptiness.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:operator-selection-lp by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4). The proposition now states exactly items 1-4 of QOU.MassTheory.Backing.OperatorSelectionLp.operator_selection_lp_partial. Moved here: the claim that the optimal value is zero whenever feasible (it needs a feasible point with objective 0, not proved), the n = 3 vertex count (computed), strong duality (classical, cited) and its corollaries (complementary slackness, y_0* = 0), and the higher-strand table.",
    },
  ],
});
