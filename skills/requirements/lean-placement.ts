import type { Requirement } from "../framework/types.js";

/**
 * Where a Lean file goes: papers light, general results in the core, every
 * package filed by LCC Subclass QA. Owner ruling 2026-12-27
 * (docs/coordination/owner-rulings.md).
 */
export const leanPlacement: Requirement = {
  id: "req-lean-placement",
  title: "Lean placement by LCC Subclass QA",
  description:
    "Each paper is its own Lean package and keeps only what is specific to it. " +
    "General results go to the core package MathlibContrib. Every top-level " +
    "package is filed by the Library of Congress Classification, Subclass QA, " +
    "2024 edition, as held and checked in folio-assistant-core's library " +
    "(lcc-class-q-2024/classification-scheme.json).",
  actors: ["collaborator", "owner"],
  statements: [
    {
      key: "REQ-LP-1",
      label: "Papers are light",
      conformance: "SHALL",
      requirement:
        "A result that does not mention the paper's own model or constructions " +
        "is placed in MathlibContrib (or a QA subject package), not in the " +
        "paper's package; the paper imports and instantiates it.",
      satisfiedBy: [{ kind: "skill", ref: "lean-mathlibext-curator" }],
    },
    {
      key: "REQ-LP-2",
      label: "MathlibContrib layout",
      conformance: "SHALL",
      requirement:
        "MathlibContrib is its own package; its files sit at " +
        "MathlibContrib/<QA folder>/<Mathlib area>/<File>.lean and keep the " +
        "Mathlib namespace they would have upstream.",
      satisfiedBy: [{ kind: "skill", ref: "lean-mathlibext-curator" }],
    },
    {
      key: "REQ-LP-3",
      label: "QA class cited",
      conformance: "SHOULD",
      requirement:
        "A file's module docstring names its LCC class number and heading path, " +
        "read from the scheme file, not from memory or the 2015 outline.",
      satisfiedBy: [
        { kind: "skill", ref: "lean-mathlibext-curator" },
        { kind: "skill", ref: "formalizer" },
      ],
    },
    {
      key: "REQ-LP-4",
      label: "Moves wait for the owner",
      conformance: "SHALL",
      requirement:
        "This requirement governs where NEW files go. Moving existing modules " +
        "is a refactor and waits for the owner's go-ahead.",
      satisfiedBy: [{ kind: "skill", ref: "ask-owner-before-changing" }],
    },
  ],
  tags: ["lean", "formalization", "placement", "classification"],
};
