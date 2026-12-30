import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:units-see-only-the-sign-of-s5",
  title: "Unit-valued characters of S₅ are trivial on even permutations",
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.units_see_sign_every_item" },
  proofs: ["prf:units-see-only-the-sign-of-s5"],
  uses: ["prop:bring-twist-flips-hypercharge"],
  tags: ["standard-model", "brings-surface", "chirality", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.units_see_sign_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 2 of Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting (qou-b5ic). The Lean theorem is stated for words of transpositions; epsilon squared = 1 and the independence of the transposition are s5_hom_to_units_swap_eq_swap01. Sorry-free; CommRing." },
  ],
});
