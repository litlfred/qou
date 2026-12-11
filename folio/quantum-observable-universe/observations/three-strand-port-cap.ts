import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:three-strand-port-cap",
  title: "Three-strand port cap of the production binding",
  lean: { ref: "qou:QOU.Nuclear.ProductionBindingHypotheses.ThreeStrandPortCap" },
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `ThreeStrandPortCap` (over natural degrees) and theorems `share_eq_one_of_le_three`, `total_share_le_three` in [`ProductionBindingHypotheses.lean`](../lean/QOU/Nuclear/ProductionBindingHypotheses.lean); premises `SymmetricSaturatedStrandPlacement`, instance `threeStrandPortCap_of_placement`, consistency `cap3Strand_placement`, `bond_uses_one_pair`, `groundState_iff`, `groundState_occupancy_eq_cap3Strand`, and the edge results `geomean_not_joint`, `joint_of_independent` in [`ThreeStrandPortCapDerivation.lean`](../lean/QOU/Nuclear/ThreeStrandPortCapDerivation.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-6ldx: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
