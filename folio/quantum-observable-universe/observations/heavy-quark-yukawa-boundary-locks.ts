import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the Conditional heavy-quark and down-sector mass entries of the
 * Standard Model ledger (rows 25 and 26). Owner rule 2026-12-04: every Conditional
 * result names a paper conjecture and a Lean class with no instance.
 */
export default conjecture({
  label: "conj:heavy-quark-yukawa-boundary-locks",
  title: "Heavy-quark Yukawa boundary locks at the chiral thresholds",
  lean: {
    ref: "qou:QOU.StandardModel.QuarkMassConditionalConjectures.HeavyQuarkYukawaBoundaryLocks",
  },
  uses: [
    "prop:heavy-quark-pendleton-ross-georgi-jarlskog",
    "rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison",
    "def:aether-parameter",
  ],
  tags: ["standard-model", "quarks", "yukawa-couplings", "georgi-jarlskog"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Stated by owner card 2026-12-18 (\"Fix both\"): the ledger rows 25 and 26 said their quark-mass premises were \"not stated as a conjecture\". Lean: class `HeavyQuarkYukawaBoundaryLocks` extends `HeavyQuarkGeorgiJarlskogBridgeClass` with `c10 = [3]_q^2`; consequences `heavyQuarkYukawaBoundaryLocks_consequences`, satisfiability `heavyQuarkYukawaBoundaryLocks_consistent` (no instance).",
    },
  ],
});
