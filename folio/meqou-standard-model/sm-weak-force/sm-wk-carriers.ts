import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-wk-carriers",
  title: "W and Z",
  cites: ["klute2020-mit-8701", "tong-sm-lectures", "glashow1961", "weinberg1967", "salam1968"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21921 (QOU.StandardModel.LeptonFlavorUniversalityAndCLFVBridge; witness computations/standard_model/lepton-flavor-universality-and-clfv.witness.json): R_{e/mu}(pi, K) strict helicity suppression, LHCb R_K/R_{K*}, HFLAV R(D)/R(D*), and exact leptonic GIM cancellation giving BR(mu -> e gamma) ~ 10^-55 (42 decades below MEG II 2024).",
    },
  ],
});
