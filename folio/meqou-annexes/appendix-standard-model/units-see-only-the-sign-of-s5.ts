import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:units-see-only-the-sign-of-s5",
  title: "Unit-valued characters of S₅ are trivial on even permutations",
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.s5_hom_to_units_even_odd_dichotomy" },
  proofs: ["prf:units-see-only-the-sign-of-s5"],
  uses: [
    "meqou-geometry-and-mass:prop:s5-unit-characters-factor-through-sign",
    "prop:bring-twist-flips-hypercharge",
  ],
  tags: ["standard-model", "brings-surface", "chirality", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 2 of Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting (qou-b5ic). The Lean theorem is stated for words of transpositions; epsilon squared = 1 and the independence of the transposition are s5_hom_to_units_swap_eq_swap01. Sorry-free; CommRing." },
  ],
});
