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
  tracking: ["qou-8jld"],
  uses: [
    "meqou-annexes:prop:heavy-quark-pendleton-ross-georgi-jarlskog",
    "meqou-annexes:rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison",
    "meqou-foundations:def:aether-parameter",
  ],
  tags: ["standard-model", "quarks", "yukawa-couplings", "georgi-jarlskog"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Stated by owner card 2026-12-18 (\"Fix both\"): the ledger rows 25 and 26 said their quark-mass premises were \"not stated as a conjecture\". Lean: class `HeavyQuarkYukawaBoundaryLocks` with one q-Clebsch `g = -q^{±4}[3]_q` and `c10 = g^2` (aligned with PR 15476, owner card \"Fixes, citations and restatements\"); `heavyQuarkYukawaBoundaryLocks_classical` recovers `HeavyQuarkGeorgiJarlskogBridgeClass` at `g = -3`; consequences `heavyQuarkYukawaBoundaryLocks_consequences`, satisfiability `heavyQuarkYukawaBoundaryLocks_consistent` (no instance).",
    },
  ],
});
