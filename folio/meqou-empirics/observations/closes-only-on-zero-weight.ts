import { conjecture } from "../../schema/builders";

/**
 * Premise under conj:quartet-bonds-close-loop (owner tap 2026-12-18 16:04Z, "Both, quartets first").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:closes-only-on-zero-weight",
  title: "Bond loops close only on a spin–isospin singlet",
  lean: { ref: "qou:QOU.Nuclear.QuartetSingletClosure.ClosesOnlyOnZeroWeight" },
  uses: ["prop:invariant-cell-empty-or-full"],
  tags: ["nuclear-binding", "wigner-quartet"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0: what proves, refutes or supersedes this conjecture. Audit docs/audits/2026-12-18-quartet-singlet-closure.md.",
    },
  ],
});
