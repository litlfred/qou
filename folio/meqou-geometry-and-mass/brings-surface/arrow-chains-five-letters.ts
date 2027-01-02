import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:arrow-chains-five-letters",
  title: "Chains of arrows between five letters",
  tags: ["brings-surface", "combinatorics", "quadratic-form", "chain"],
  lean: { ref: "qou:QOU.BringsSurface.ArrowChains.arrow_chains_statement",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:arrow-chains-five-letters"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Work item qou-vwl3. The statement is about ordered pairs of letters only. That the arrows are the shortest closed curves of Bring's surface is in the remark after it, by exact computation. The bound in Lean runs through all cases (QOU.Electromagnetism.ZigzagLetters.chain_le_eight); the proof on the page gives the reason, a quadratic form modulo 2, whose meeting rule is Lean meets_mod_two. Source: docs/audits/2027-01-02-zigzags-in-letters-and-least-action-networks.md." },
  ],
});
