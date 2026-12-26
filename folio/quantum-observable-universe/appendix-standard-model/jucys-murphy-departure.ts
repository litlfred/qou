import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jucys-murphy-departure",
  title: "The multiplicative Jucys–Murphy element departs from the identity by a multiple of h, and its leading symbol is the additive Jucys–Murphy element",
  lean: { ref: "qou:QOU.StandardModel.JucysMurphyDeparture.jm_departure" },
  uses: ["rem:hecke-image-of-braid-words", "prop:gauge-word-brackets"],
  tags: ["jucys-murphy", "hecke-algebra", "h-order", "symmetric-group"],
  proofs: ["prf:jucys-murphy-departure"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers JucysMurphyDeparture. The leading-symbol recursion in the integer group algebra of permutations of the naturals is JucysMurphyClassical (proof block). . Sorry-free, no measured value." },
  ],
});
