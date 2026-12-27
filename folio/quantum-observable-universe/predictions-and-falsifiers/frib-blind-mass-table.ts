import { prose } from "../../schema/builders";

export default prose({
  label: "prose:frib-blind-mass-table",
  title: "Frozen blind mass and drip-line predictions for FRIB and Penning-trap campaigns",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Lean anchors: QOU.Nuclear.CantedIsovectorRmfBindingCollapse and QOU.Nuclear.NuclearDripLinesAndRProcessPeaks. Witnesses: computations/nuclear/frib-unmeasured-exotic-masses-blind-table.witness.json (64 strictly blind unmeasured isotopes + 15 AME2020 anchors; fitted_parameters = 0, selected = none) and computations/nuclear/drip-lines-and-rprocess-waiting-points.witness.json.",
    },
  ],
});
