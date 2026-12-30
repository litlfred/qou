import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-relabel-singlet",
  lean: {
    ref: "qou:QOU.Braiding.ColourRelabel.relabel_singlet_every_item",
    validation: "leanok",
  },
  title: "Swapping two colours preserves the quantum singlet only at q squared equal to one",
  tags: ["colour", "quantum-group", "braid-group"],
  uses: ["prop:colour-singlet-flavour-generator"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Braiding.ColourRelabel.relabel_singlet_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
  ],
});
