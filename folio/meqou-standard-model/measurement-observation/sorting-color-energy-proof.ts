import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sorting-color-energy",
  title: "Proof of Sorting deposits energy $q + q^{-1}$ per crossing in the colour fibre",
  uses: ["prop:sorting-color-energy", "def:sorting-color-energy-gap"],
  cites: ["bjorner-brenti2005"],
  authorNotes: [
    { kind: "note", date: "2026-12-15", body: "Lean reference for the cited step of item (3) (bean qou-uh9e): QOU.BraidKnot.inversionCount_eq_min_swaps in lean/BraidKnotOctonion/SortingInversionMinimality.lean proves Björner–Brenti Prop. 1.5.2 for lists of naturals: the list sorts in inversionCount adjacent swaps and in no fewer. Supporting lemmas: inversionCount_adjStep (a swap changes inv by at most one), inversionCount_adjStep_nodup (by exactly one when the entries are distinct), exists_adj_disordered (positive inv gives an adjacent disordered pair). The citation stays; standard axioms only." },
  ],
  lean: { ref: "qou:QOU.BraidKnot.sorting_color_energy_every_item" },
});
