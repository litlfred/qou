import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fcc-gamow-teller-halflife-benchmarks",
  title:
    "Empirical comparison of superallowed $0^+ \\to 0^+$ $\\mathcal{F}t$ and conditional $\\Lambda_{\\mathrm{FCC}}$ nuclear $\\beta^-$ half-lives",
  interprets: "meqou-standard-model:prop:fcc-gamow-teller-selection",
  uses: [
    "meqou-standard-model:prop:fcc-gamow-teller-selection",
    "meqou-standard-model:prop:tensor-operator-triangle-selection",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/fcc_gamow_teller_halflife_selection_probe.py",
    witness:
      "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
    status: "verified",
  },
  cites: [
    "hardy-towner2020",
    "behrens-buhring1982",
    "ame2020",
    "mayer1949",
    "gysbers-etal2019",
    "xu-etal2026",
    "zhou-wang-sun2025",
    "ame2020tables",
    "nubase2020",
  ],
  tags: [
    "beta-decay",
    "half-life",
    "superallowed",
    "gamow-teller",
    "benchmark",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Sector label `mirrorHalf` (Lean constructor) written as *mirror half*." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps comparison-boundary evaluation (0 fitted parameters beyond calibration pins) backed by computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json and conditional on ElectroweakVevFixedPointClassP, WeakAxialAndCabibboCayleyClass, and FccGamowTellerSelectionClass.",
    },
  ],
});
