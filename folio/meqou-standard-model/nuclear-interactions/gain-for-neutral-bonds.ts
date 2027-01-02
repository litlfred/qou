import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gain-for-neutral-bonds",
  title: "Which gain makes bonds form and be neutral",
  lean: { ref: "qou:QOU.Nuclear.ExchangeGain.strand_gain_eq_iff" },
  uses: ["prop:neutral-bonds-least-action", "prop:bond-factor-tree-vs-cycle", "prop:binding-functional-is-the-log"],
  cites: ["parekh-thompson2021"],
  proofs: ["prf:gain-for-neutral-bonds"],
  tracking: ["qou-6ldx"],
  tags: ["nuclear-binding", "colour-neutrality", "least-action"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free. `QOU/Nuclear/ExchangeGain.lean`: item 1 is `strand_gain_small`, `strand_gain_ge`, `strand_gain_eq_iff` (linked) and `strand_gain_neutral`; item 2 is `loop3_cost`, `loop3_ends`, `loop3_not_neutral` and `bond_gain_loop_wins`; item 3 is `cost_lt_card`, `circuit_cost` and `circuit_six_bonds`. `QOU/Nuclear/BondPairsStrands.lean`: item 4 is `star_le`, item 5 is `energy_ge`, `pairs_reach`, `pairs_ne_zero` and `one_bond_each`, item 6 is `ring_lt`. Lean doubles the numbers of items 1, 2, 5 and 6. Star bound: Lieb and Mattis, stated as Theorem 8 of arXiv:2105.05698. Bean qou-6ldx. Audit docs/audits/2027-01-02-what-pays-for-a-bond.md." },
  ],
});
