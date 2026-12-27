import { conjecture } from "../../schema/builders";

/**
 * Named open premise for the size of the GMO deviation (owner card 2026-12-26,
 * cmsg_01CLiYvjTLE97k3bqmy2GDQMQE5rKaKCzYVkS6LAaj1PuL, "Record as named premise").
 * Witten–Veneziano singlet trace: f² A (2 + x²) = 6 χ_YM. No instance, selected = none.
 */
export default conjecture({
  label: "conj:gmo-size-witten-veneziano-premise",
  title: "The nonet singlet amplitude is fixed by the pure-glue topological susceptibility",
  lean: { ref: "qou:QOU.StandardModel.GmoNonet.WittenVenezianoSingletPremise" },
  uses: ["rem:meson-mass-splitting"],
  tags: ["gell-mann-okubo", "eta-prime", "u1a", "topological-susceptibility", "named-premise"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Recorded on Carl's tap (card cmsg_01CLiYvjTLE97k3bqmy2GDQMQE5rKaKCzYVkS6LAaj1PuL). Epic qou-4065 (size of ε). χ_YM open: the lattice plaquette charge is contact-dominated (PRs 19918, 19965); needs a contact-fixed charge." },
  ],
});
