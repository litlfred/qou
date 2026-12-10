import type { Requirement } from "../framework/types.js";

/**
 * Narrative proofs explain. Owner, 2026-12-07 (project thread "Fill missing
 * and failed narrative proofs", 14:09Z), verbatim: "Make sure the proofs are
 * explanatory. Not just the simple statements of facts, but give good
 * explanation as to why these fit together and how they relate. Don't need to
 * go into a lot of exposition but it shouldn't just be a list that is copied
 * over from lean statements" and "The goal is to create a human version of
 * the [Lean] statements which needs a bit more exposition".
 */
export const narrativeProofExposition: Requirement = {
  id: "req-narrative-proof-exposition",
  title: "Narrative Proof Exposition Requirement",
  description:
    "A narrative proof is the human version of the Lean statements: it says " +
    "why the steps fit together, not only what they are.",
  actors: ["collaborator", "owner"],
  statements: [
    {
      key: "REQ-NPE-1",
      label: "Proof opens with the idea",
      conformance: "SHALL",
      requirement:
        "Every narrative proof opens with a short paragraph that names the " +
        "mechanism of the proof (why the result is true) and how its steps " +
        "connect, before the steps themselves.",
      satisfiedBy: [
        { kind: "skill", ref: "proof-narrative-lean-equivalence" },
        { kind: "skill", ref: "proof-conciseness" },
      ],
    },
    {
      key: "REQ-NPE-2",
      label: "Not a list of Lean statements",
      conformance: "SHALL",
      requirement:
        "A narrative proof is not a list of facts copied from Lean " +
        "declarations. Each step says how it follows from the previous one " +
        "or what it is used for; Lean names may be cited as the formal check " +
        "of a step, never in place of the argument.",
      satisfiedBy: [
        { kind: "skill", ref: "proof-narrative-lean-equivalence" },
      ],
    },
    {
      key: "REQ-NPE-3",
      label: "Exposition is brief",
      conformance: "SHOULD",
      requirement:
        "The explanation stays short: one opening paragraph and a sentence " +
        "of connection per step, not chapter-level exposition.",
      satisfiedBy: [{ kind: "skill", ref: "proof-conciseness" }],
    },
    {
      key: "REQ-NPE-4",
      label: "Unfold compact Lean proofs from existing structure",
      conformance: "SHOULD",
      requirement:
        "How far a narrative unfolds a compact Lean proof is read from the " +
        "Lean already there, with no new tags: QOU-local declarations the " +
        "proof invokes and that have no content block are unfolded in the " +
        "narrative; tactic closers (decide, ring, norm_num, omega, rfl) set " +
        "how the step is described; a short proof of a statement over a " +
        "structure unfolds the definitions it relies on.",
      satisfiedBy: [{ kind: "skill", ref: "proof-narrative-lean-equivalence" }],
    },
  ],
  tags: ["narrative-proof", "exposition", "lean"],
};
