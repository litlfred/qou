import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:three-strand-port-cap",
  title: "Three-strand port cap of the production binding",
  lean: { ref: "qou:QOU.Nuclear.PortCapBudget.SaturatedBudgetPlacement" },
  tags: ["nuclear-binding"],
  uses: ["prop:port-cap-network-saturation"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "P2 paragraph corrected (owner card 2027-01-02, \"Both pages, one PR\"): the clusters with a saturated placement are those the probe checked (4He, 8Be, 12C, 16O, 20Ne, 40Ca), not every cluster up to 40Ca; odd clusters and the six-nucleon cluster have none, and P2 holds in a window of unequal energies. Proved in prop:port-cap-network-saturation (QOU/Nuclear/PortCapNetworkSaturation.lean). Old text in fsh-guts retired-blocks/one-rule-2027-01-02-nuclear-interactions. Audit docs/audits/2027-01-02-nuclear-open-conjectures.md." },
    { kind: "note", date: "2027-01-01", body: "The count of pairs is now an upper bound, min(3, d), and is attained only under saturation (owner card 2027-01-01, option \"A Correct it (Recommended)\"). Equal bond energies alone do not give saturation: five nucleons that are all bonded to each other fit at most seven bonds under the cap, and one of them gets only two. `SaturatedBudgetPlacement` assumes saturation and is unchanged. Audit `docs/audits/2027-01-01-conjecture-lot-bond-port-networks.md` section 4.4; bean qou-bpn1." },
    { kind: "note", date: "2026-12-27", body: "The even-split sentence now cites named choice F38 (register row added on the owner card of 14:18Z, \"Add both\"). Citation only; no statement changed. Readings tested against it: docs/audits/2026-12-27-thermal-bond-split.md, docs/audits/2026-12-27-graph-weighted-split.md, docs/audits/2026-12-27-qilp-cost-order-bond-split.md; bean qou-6ldx." },
    { kind: "note", date: "2026-12-27", body: "P2 restricted to equal bond strengths (owner card 2026-12-27, option \"Restrict P2 to equal strengths\"): `PortSaturation.saturated_of_ge_full` in [`PortSaturation.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/PortSaturation.lean), 3-factors exist 4He to 40Ca (PR 20743, audit `docs/audits/2026-12-27-port-saturation-split.md`); at production's pn/like bond energy 3.31 the placement reading fails at 8Be and 12C (PR 20748, audit `docs/audits/2026-12-27-unequal-bond-strengths.md`). Bean qou-6ldx." },
    { kind: "note", date: "2026-12-27", body: "Budget three from neutral bonds (owner card 2026-12-27, option \"Cite it and test face port sharing\"): `card_occupied_le_three`, `ports_eq_two_of_card_three` in [`NeutralBondBudget.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NeutralBondBudget.lean); audit `docs/audits/2026-12-27-neutral-bond-budget.md`. Replaces the K₄ saturation reading as the source of P1. Bean qou-6ldx." },
    { kind: "note", date: "2026-12-22", body: "Trace has no port cap: `fresh_bond`, `FreshStrandForest.forest_trace`, `star_trace`, `fourth_bond` in [`VacuumRingFreshStrand.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/VacuumRingFreshStrand.lean); strand cycles in `VacuumRingStrandCycle.lean`. Owner card 2026-12-22 option \"PR with a block sentence (Rec.)\"." },
    { kind: "note", date: "2026-12-22", body: "Edge rule: `min(c_u, c_v)` is attained for any two end placements (comonotone coupling): `exists_joint_eq_min`, `frechet_upper_sharp` in [`PortCapEdgeMin.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/PortCapEdgeMin.lean). Owner card 2026-12-22 option \"Edge min attained, Lean (Rec.)\"." },
    { kind: "note", date: "2026-12-15", body: "Restated as the budget cap (owner, 2026-12-15, thread \"Restate the three-strand port cap\"; proposal `docs/audits/2026-12-15-port-cap-restatement.md`). Lean: premise class `SaturatedBudgetPlacement` (b = 3 is the conjecture) and the proved consequences `sum_occupancy_le_budget`, `sum_occupancy_le_degree`, `sum_occupancy_eq_budget_iff`, `budget_total_share_le`, `budget_share_mem`, `budget_total_share_eq`, `budget_share_eq_one_of_le`, `min_three_eq_min_six_iff` in [`PortCapBudget.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/PortCapBudget.lean); the even split `occupancy_eq_cap3Strand_iff_equal`, the channel-weighted ground states `weightedGroundState_*`, the Fréchet bounds `joint_le_min`, `joint_ge_frechet_lower`, `mul_le_min_le_geomean`, and the non-vacuity witness `pointShare_saturatedStrandPlacement` in [`PortCapRestated.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/PortCapRestated.lean). The production class `ProductionBindingHypotheses.ThreeStrandPortCap` (even split) implies the budget cap at b = 3 (`total_share_of_threeStrandPortCap`) and stays the carrier of the even-split premise for scorecard rows." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `ThreeStrandPortCap` (over natural degrees) and theorems `share_eq_one_of_le_three`, `total_share_le_three` in [`ProductionBindingHypotheses.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/ProductionBindingHypotheses.lean); premises `SymmetricSaturatedStrandPlacement`, instance `threeStrandPortCap_of_placement`, consistency `cap3Strand_placement`, `bond_uses_one_pair`, `groundState_iff`, `groundState_occupancy_eq_cap3Strand`, and the edge results `geomean_not_joint`, `joint_of_independent` in [`ThreeStrandPortCapDerivation.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/ThreeStrandPortCapDerivation.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-6ldx: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
