import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gmo-epsilon-from-rung-law",
  title: "The second-order Gell-Mann–Okubo coefficient is a second difference, and a rung law fixes only its sign",
  lean: {
    ref: "qou:QOU.EightfoldWay.GmoEpsilonFromRungLaw.gmo_epsilon_every_item",
  },
  uses: ["prop:crossing-energy-second-order-discriminators", "rem:meson-mass-splitting"],
  cites: ["okubo1962"],
  tags: ["eightfold-way", "meson", "mass-formula", "second-order", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.EightfoldWay.GmoEpsilonFromRungLaw.gmo_epsilon_every_item (QOU/EightfoldWay/GmoEpsilonEveryItem.lean); before, it named epsilon_sign_of_rung_law only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-8imb cluster 1). Covers GmoEpsilonFromRungLaw. Inputs flagged: the strange-rung law f n = κ[a n + r]_q is a selected model (two steps appear in the corpus, neither adopted); the spurion law f n = ε t^(2−n) t_s^n is a second model; identifying the meson masses with f is a reading. Sorry-free; CommRing, with LinearOrder and IsStrictOrderedRing for the sign statements." },
  ],
});
