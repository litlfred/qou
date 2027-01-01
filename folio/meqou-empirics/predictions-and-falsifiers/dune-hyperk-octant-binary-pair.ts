import { prose } from "../../schema/builders";

export default prose({
  label: "prose:dune-hyperk-octant-binary-pair",
  title: "Anti-correlated octant and CP-phase binary pair for DUNE and Hyper-Kamiokande",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Lean anchors: QOU.StandardModel.F9F10BringDiscreteBitsAndOrientationLock and QOU.StandardModel.F10OctantLeptogenesisSymmetryBridge. Witness: computations/standard_model/f10-octant-leptogenesis-symmetry.witness.json (fitted_parameters = 0, selected = none).",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21867 (QOU.StandardModel.NeutrinoMSWDuneHyperKAndJunoBridge; witness computations/standard_model/neutrino-msw-dune-hyperk-juno.witness.json): Naumov-Harrison-Scott & Toshev matter invariance, solar MSW upturn (pp -0.22 sigma, 7Be -0.017 sigma vs Borexino), Daya Bay (+0.31 sigma), and DUNE/Hyper-K CP asymmetry.",
    },
  ],
});
