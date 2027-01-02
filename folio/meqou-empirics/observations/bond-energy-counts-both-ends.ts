import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the conditional row binding_two_ended_projector_share (owner tap 2026-12-18 14:55Z).
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:bond-energy-counts-both-ends",
  renamedFrom: ["conj:bond-energy-counts-both-ends"],
  title: "A bond's energy counts both of its ends",
  lean: { ref: "qou:QOU.Nuclear.TwoEndedProjectorShare.BondEnergyCountsBothEnds" },
  uses: ["def:bond-share-is-projector-trace"],
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner's cards of 2027-01-01: \"A Yes, one rule (Recommended)\" (a choice becomes a definition) and \"B Relabel both together\" (the block and the accuracy rows that rest on it change at once; a row that rests on a choice is Selected, by the rule of 2026-12-10). No number changed. The Lean class is kept as the formal statement of the choice: it defines a free symbol by an equation and has no instance on the production evaluator. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-accuracy-choices/`." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0: what proves, refutes or supersedes this conjecture. Audit `docs/audits/2026-12-18-two-ended-projector-share.md`; probe `computations/probes/two_ended_projector_share/` (preregistered).",
    },
  ],
});
