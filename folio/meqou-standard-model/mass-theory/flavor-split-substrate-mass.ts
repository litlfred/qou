import { identification } from "../../schema/builders";

export default identification({
  label: "ident:flavor-split-aether-mass",
  renamedFrom: ["conj:flavor-split-substrate-mass"],
  title: "The nucleon mass split equals the aether flavor-split formula",
  lean: {
    ref: "qou:QOU.FlavorDressing.FlavorSplitSubstrateMass",
    validation: "not_checked",
  },
  tags: ["flavor-split", "u-d-splitting", "fitted-ansatz", "conjecture"],
  uses: [
    "prop:flavor-split-aether",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-21",
      body:
        "Split out of `prop:flavor-split-aether` by owner ruling 2026-11-21 (issue #8922). " +
        "That proposition is now only the algebraic identity between the closed and factored forms. " +
        "This conjecture carries the physical identification, which rests on the per-quark ansatz of Step 2 of " +
        "`prf:flavor-split-aether`, a fitted step with no derivation on record. " +
        "PR #8931 proves in Lean (`QOU.FlavorDressing.PivotSplitOrder.ansatz_ne_pivotSplit`) that no " +
        "additive-strand split with a power-of-$q$ nucleon ratio gives that ansatz. Open research: bean `qou-agc6`.",
    },
  ],
});
