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
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21864 (QOU.Nuclear.N48QuartetWignerPairingAndNativeSpinOrbit; witness computations/nuclear/target5-n48-wigner-k4-dripline.witness.json: first sub-10 ppm 9.73 ppm zero-Walecka global mass table, 1.614 MeV RMS A>=50, unclipped Z=2..118 dripline atlas) and PR #21892 (QOU.Nuclear.CorrelatedK4OccupancyAndSuperheavyShellBridge; witness computations/nuclear/native-n43-2548-atlas-and-superheavy-dirac-ws.witness.json: Walecka-free 2,548-nuclide atlas and 298Fl Z=114, N=184 superheavy island).",
    },
  ],
});
