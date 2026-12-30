import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-braid-commuting-singlet",
  lean: {
    ref: "qou:QOU.Braiding.ColourRelabel.braid_commuting_every_item",
    validation: "leanok",
  },
  title: "A linear map commuting with the colour braiding keeps the singlet line",
  tags: ["colour", "quantum-group", "braid-group"],
  uses: ["prop:colour-singlet-flavour-generator", "prop:colour-relabel-singlet"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Braiding.ColourRelabel.braid_commuting_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21256." },
  ],
});
