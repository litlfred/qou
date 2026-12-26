import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flavour-colour-object-gates-blind",
  title: "No object-level gate separates the colour triple from the flavour triple",
  lean: {
    ref: "qou:QOU.Eightfold.FlavourColourDiscriminator.flavour_colour_object_gates_blind",
  },
  uses: ["prop:su2-level-four-conformal-embedding", "prop:su2-level-four-local-modules"],
  cites: ["gunaydin-gursey1973"],
  tags: ["eightfold-way", "colour", "flavour", "discriminator"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Naming per owner ruling 2026-12-25 (level-4 SU(3)_1 condensate = colour, level 5 = flavour). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-26", body: "Restated on owner card tap 2026-12-26 07:42Z (\"State inputs, drop 'derived'\"): the Frobenius--Schur type and triality of both triples are named inputs (colour cited to Günaydin--Gürsey); lean.ref is the bundle covering both halves." },
  ],
});
