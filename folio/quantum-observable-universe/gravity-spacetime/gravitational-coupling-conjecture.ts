import { conjecture } from "../../schema/builders";

/**
 * The open problem behind Newton's constant in QOU, stated as a conjecture:
 * a curvature functional E[θ] whose coupling κ(q) to the categorical action
 * makes the θ-variation the Einstein equation of the Fefferman metric.
 * Owner choice B on issue #10362 (2026-11-29).
 */
export default conjecture({
  label: "conj:gravitational-coupling-fefferman",
  title: "A gravitational coupling from the Fefferman metric",
  uses: [
    "def:categorical-action",
    "def:q-yang-mills-levi",
    "prop:variational-equations",
    "def:gravitational-constant",
    "prose:cr-structure-lorentzian-lift",
    "rem:gravitational-coupling-routes",
  ],
  cites: ["fefferman1976", "lee1986"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body: "Added for owner choice B on issue #10362. No Lean sibling: the statement needs the Fefferman metric and its Ricci tensor, which are not in Mathlib.",
    },
  ],
  tags: ["gravity", "newton-constant", "fefferman-metric", "conjecture", "scope"],
});
