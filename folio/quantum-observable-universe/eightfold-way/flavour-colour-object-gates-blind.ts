import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flavour-colour-object-gates-blind",
  title: "No object-level gate separates the colour triple from the flavour triple",
  lean: {
    ref: "qou:QOU.Eightfold.FlavourColourDiscriminator.no_object_gate_separates",
  },
  uses: ["prop:su2-level-four-conformal-embedding"],
  tags: ["eightfold-way", "colour", "flavour", "discriminator"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Naming per owner ruling 2026-12-25 (level-4 SU(3)_1 condensate = colour, level 5 = flavour). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
