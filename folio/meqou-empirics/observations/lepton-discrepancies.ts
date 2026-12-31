import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:categorical-reeb",
  label: "rem:lepton-discrepancies",
  title: "Electron--muon discrepancies",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:rem:symmetry-preserving-leptons",
  ],
  tags: ["lepton", "anomaly", "observation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-12 integration of PR #22021 (QOU.StandardModel.CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge; " +
        "witness cosmic-neutrino-background-neff-and-entropy-reheating.witness.json): C_nu_B " +
        "(4/11)^(1/3) reheating, N_eff = 3.044 (+0.32 sigma Planck vs +15.44 sigma unconfined " +
        "SU(7)_dark gluons), and PTOLEMY tritium-capture kinematics.",
    },
  ],
});
