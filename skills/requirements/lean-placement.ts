import type { Requirement } from "../framework/types.js";

/**
 * Where a Lean file goes: papers light, general results in the core, the Lean
 * package tree as the main hierarchy, LCC (and any other scheme) as a second
 * index. Owner rulings 2026-12-27 and 2026-12-28
 * (docs/coordination/owner-rulings.md).
 */
export const leanPlacement: Requirement = {
  id: "req-lean-placement",
  title: "Lean placement: Lean themes first, LCC as a second index",
  description:
    "Each paper is its own Lean package and keeps only what is specific to it. " +
    "General results go to the core: MathlibContrib, which keeps Mathlib's own " +
    "areas and namespaces, or a theme package that extends that area list. " +
    "Every package, area, module and paper records one or more classifications " +
    "per scheme; LCC numbers come from the 2024 Class Q schedule held in " +
    "folio-assistant-core's library (lcc-class-q-2024/classification-scheme.json).",
  actors: ["collaborator", "owner"],
  statements: [
    {
      key: "REQ-LP-1",
      label: "Papers are light",
      conformance: "SHALL",
      requirement:
        "A result that does not mention the paper's own model or constructions " +
        "is placed in MathlibContrib or a theme package, not in the paper's " +
        "package; the paper imports and instantiates it.",
      satisfiedBy: [{ kind: "skill", ref: "lean-mathlibext-curator" }],
    },
    {
      key: "REQ-LP-2",
      label: "Lean package tree decides placement",
      conformance: "SHALL",
      requirement:
        "MathlibContrib files sit at MathlibContrib/<Mathlib area>/<File>.lean " +
        "and keep the Mathlib namespace they would have upstream. A subject with " +
        "no Mathlib area gets its own theme package with a Mathlib-style name.",
      satisfiedBy: [{ kind: "skill", ref: "lean-mathlibext-curator" }],
    },
    {
      key: "REQ-LP-3",
      label: "Classifications recorded",
      conformance: "SHALL",
      requirement:
        "Every package, area, module and paper records one or more " +
        "classifications, as a list per scheme whose first entry is where it " +
        "shelves. Each LCC number is a concept in the scheme file, with its " +
        "heading path read from that file, not from memory or the 2015 outline.",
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
