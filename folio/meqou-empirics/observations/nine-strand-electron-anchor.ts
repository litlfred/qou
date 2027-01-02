import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:nine-strand-electron-anchor",
  renamedFrom: ["conj:nine-strand-electron-anchor"],
  title: "C9-\u039be: the electron anchors the release temperature",
  lean: { ref: "qou:QOU.Nuclear.NineStrandC9LambdaAnchor.NineStrandElectronAnchor" },
  tags: ["beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner's cards of 2027-01-01: \"A Yes, one rule (Recommended)\" (a choice becomes a definition) and \"B Relabel both together\" (the block and the accuracy rows that rest on it change at once; a row that rests on a choice is Selected, by the rule of 2026-12-10). No number changed. The Lean class is kept as the formal statement of the choice: it defines a free symbol by an equation and has no instance on the production evaluator. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-accuracy-choices/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`anchor_release_ratio`) | (`qbeta_of_electron_anchor`) | Lean: class `NineStrandElectronAnchor` in [`NineStrandC9LambdaAnchor.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NineStrandC9LambdaAnchor.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-lkdo: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
