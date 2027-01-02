import { definition } from "../../schema/builders";

/**
 * A choice of the model for the size of the GMO deviation (owner card 2026-12-26,
 * cmsg_01CLiYvjTLE97k3bqmy2GDQMQE5rKaKCzYVkS6LAaj1PuL, "Record as named premise").
 * Witten–Veneziano singlet trace: f² A (2 + x²) = 6 χ_YM. No instance, selected = none.
 */
export default definition({
  label: "def:gmo-size-witten-veneziano-premise",
  renamedFrom: ["conj:gmo-size-witten-veneziano-premise"],
  title: "The nonet singlet amplitude, set by the pure-glue topological susceptibility",
  lean: { ref: "qou:QOU.StandardModel.GmoNonet.WittenVenezianoSingletPremise" },
  uses: ["rem:meson-mass-splitting"],
  tags: ["gell-mann-okubo", "eta-prime", "u1a", "topological-susceptibility", "named-premise"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). Kind conjecture -> definition: the statement is a choice of the model. The Lean class is kept as the formal statement of the choice and has no instance. No number changed. The two sums are its proved consequences (`gmo_sum_of_premise` and the relation for u). The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-sm-annex-eightfold/`." },
    { kind: "status", date: "2026-12-26", body: "Recorded on Carl's tap (card cmsg_01CLiYvjTLE97k3bqmy2GDQMQE5rKaKCzYVkS6LAaj1PuL). Epic qou-4065 (size of ε). χ_YM open: the lattice plaquette charge is contact-dominated (PRs 19918, 19965); needs a contact-fixed charge." },
  ],
});
