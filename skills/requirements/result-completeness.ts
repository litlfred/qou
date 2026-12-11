import type { Requirement } from "../framework/types.js";

/**
 * Every result is complete and consistent, or says why not. Owner, 2026-12-07
 * (issue #13032), verbatim: "we need to start putting in a commit check that a
 * results schema has all of the narrative statement, the narrative proof and a
 * lean proof and that they are consistent"; "It can't be an explicit gate
 * because we might not have approved, but in that case, there should be proper
 * stories and it should be stated as a conjecture or there should be a citation
 * to an external paper"; "This is for offering, review/post publication QA".
 */
export const resultCompleteness: Requirement = {
  id: "req-result-completeness",
  title: "Result Completeness Requirement",
  description:
    "Every result block is proved here (narrative statement, narrative proof and " +
    "an agreeing Lean proof), a conjecture with tracking work, or a result proved " +
    "in a named external paper.",
  actors: ["collaborator", "owner"],
  statements: [
    {
      key: "REQ-RC-1",
      label: "Exactly one of three cases",
      conformance: "SHALL",
      requirement:
        "A theorem, proposition, lemma or corollary either carries a non-empty " +
        "narrative statement, a narrative proof and a lean.ref that resolves, or " +
        "names the external paper that proves it in provedIn. A result with no " +
        "proof is a conjecture that names a tracking bean or cites the paper that " +
        "poses it.",
      satisfiedBy: [{ kind: "skill", ref: "result-completeness" }],
    },
    {
      key: "REQ-RC-2",
      label: "Narrative and Lean agree",
      conformance: "SHALL",
      requirement:
        "A result proved here has a current agent or human QA verdict that its " +
        "narrative statement and proof agree with its Lean statement and proof, " +
        "and no current non-vacuity failure.",
      satisfiedBy: [
        { kind: "skill", ref: "result-completeness" },
        { kind: "skill", ref: "proof-narrative-lean-equivalence" },
      ],
    },
    {
      key: "REQ-RC-3",
      label: "Checked at authoring, review and after publication",
      conformance: "SHALL",
      requirement:
        "The check runs on the blocks an author touches, blocks a new violation " +
        "in the merge queue (warns at commit), and runs on main after publication; " +
        "its baseline only shrinks.",
      satisfiedBy: [
        { kind: "skill", ref: "result-completeness" },
        { kind: "skill", ref: "strangler-guard" },
      ],
    },
  ],
  tags: ["result", "narrative-proof", "lean", "ratchet", "qa"],
};
