import { definition } from "../../schema/builders";

export default definition({
  label: "def:fixed-strand-q-ilp",
  defines: ["fixed-strand-q-ilp", "inactive-pair", "bound-piece", "full-trace-action"],
  lean: { ref: "qou:QOU.StandardModel.FixedStrandQILP.cost" },
  title: "The q-ILP with a fixed number of strands",
  uses: ["def:confinement-ilp", "meqou-standard-model:def:confined-particle", "meqou-standard-model:def:labelled-mass-trace", "prop:priced-least-action", "def:categorical-action", "meqou-standard-model:def:quark-spin", "meqou-standard-model:rem:skein-binding-lagrangian-derivation"],
  tags: ["ilp", "confinement", "strand-count", "inactive-pair", "gluon", "beta-decay"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Owner, 2026-12-27 12:04Z, 12:18Z and card tap 12:30Z (\"Yes, both changes\"): the number of strands is conserved, some strands may be inactive, and the updated q-ILP is used. The label sentence (quark or lepton pairs) follows def:labelled-mass-trace, which lists no colour-only strand. Results and open points: docs/audits/2026-12-27-q-ilp-with-a-fixed-number-of-strands.md. The confined-link condition and the same-generation sentence were added on the owner card tap of 14:01Z (\"Add both, then merge\"): without the first the empty braid is the minimum. The Lean file counts strands and orders the cost; the constraints are not encoded there. Two nucleons do not bind in this problem: side by side costs 12 crossings, a joined neutral state at least 16 with zero linking (hand proof in the audit).",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body:
        "Owner card tap 2027-01-02 15:48:20Z (\"Yes, change it and open\"): the third constraint now allows strands to be exchanged between particles in a bound piece; before, every particle had to close on its own. The new rule is a choice, as the old one was. Lean QOU/Nuclear/ExchangeQILP.lean: the cheapest states are exactly those of the old problem (`least_iff`), a state with no bound piece exchanges no strand (`separate_pieces_exchange_nothing`), and the condition on whole particles is needed (`stray_unbound`). Two nucleons still cost least side by side. Audit: docs/audits/2027-01-02-q-ilp-with-exchanges.md. Old wording: fsh-guts retired-blocks/q-ilp-exchanges-2027-01-02.",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body:
        "Owner card tap 2027-01-02 16:14:37Z (\"Yes, say it and open\"): the page now says that the order of the three costs is a choice. The order itself is unchanged. Lean QOU/Nuclear/ExchangeOrderPrice.lean (`apart_least`, `two_swaps_cheaper_iff`, `join_price`). Audit: docs/audits/2027-01-02-q-ilp-order-of-comparison.md. Old wording: fsh-guts retired-blocks/q-ilp-order-is-a-choice-2027-01-02.",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body:
        "Owner card tap 2027-01-02 19:00:53Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM8Yso94aGFsUiYK2nQeBgdK), verbatim option \"Open it, count goes to 14\": spin condition added (two-row blocks of the mirror word; a word of odd length on three quark strands then has character 0 on (2,1)), the full-trace action defined, with smaller first, and the statement that the problem is not derived from the categorical action. No cheapest state changes; among states with an active pair the spin triplet ties with the isospin triplet (rem:active-pair-order, by hand): particles apart pass the spin rows at the tested q (two nucleons, q = 1.01 to 1.38). Audit: docs/audits/2027-01-02-spin-from-the-action.md. Old wording: fsh-guts retired-blocks/spin-in-the-q-ilp-2027-01-02.",
    },
  ],
});
