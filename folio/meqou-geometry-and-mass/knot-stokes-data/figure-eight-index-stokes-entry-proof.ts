import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-index-stokes-entry",
  renamedFrom: ["meqou-annexes:prf:figure-eight-index-stokes-entry"],
  of: "prop:figure-eight-index-stokes-entry",
  title: "Proof: The index of the figure-eight knot is its first Stokes entry, to all orders",
  uses: ["prop:figure-eight-index-stokes-entry", "prop:ggm-figure-eight-wronskian-all-indices"],
  lean: { ref: "qou:QOU.QBeta.FourOneIndex.figure_eight_index_stokes_entry" },
});
