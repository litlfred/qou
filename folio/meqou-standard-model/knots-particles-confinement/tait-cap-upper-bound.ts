import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tait-cap-upper-bound",
  title: "The Tait bond cap is the largest size of a properly three-edge-coloured simple graph",
  lean: { ref: "qou:ToricConicOpt.TaitCapBound.tait_cap",
    validation: "not_checked",
  },
  uses: ["prop:collision-fusion-bond-gaps"],
  proofs: ["prf:tait-cap-upper-bound"],
  tags: ["tait-colouring", "edge-colouring", "matching", "bond-graph", "extremal-graph-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Attainment now holds for every A (bean qou-tcat). lean.ref tait_cap states both parts: the bound for each colour class, the two bounds and their minimum, and for every A a coloured graph with nTait A edges. The induction is exists_threeMatchings, with ThreeMatchings.beside for the disjoint union and nTait_add_four for the count; the start is the witnesses on one to seven vertices. The finite checks at A = 8, …, 12 are no longer needed." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/TaitCapBound.lean, no sorry and no axiom. Part 1 is card_le_nTait, assembled from matching_two_mul_card_le / matching_card_le, card_le_three_mul_half and card_le_choose_two; n_Tait is FusionResonance.nTait via nTait_eq_choose. Part 2 is nTait_attained_one, _two, _three, _four, _five, _six, _seven, _eight, _nine, _ten, _eleven, _twelve (explicit witnesses checked by decide; the sizes 1, 2, 3, 7, 9, 10, 11 were added in PR 19657). ProperThreeColouring is a definition. Attainment for A > 12 is not formalised." },
  ],
});
