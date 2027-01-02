import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-lepton-universality",
  title: "Lepton universality and lepton flavour violation",
  cites: [],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21921 (QOU.StandardModel.LeptonFlavorUniversalityAndCLFVBridge; witness computations/standard_model/lepton-flavor-universality-and-clfv.witness.json): R_{e/mu}(pi, K) strict helicity suppression, LHCb R_K/R_{K*}, HFLAV R(D)/R(D*), and exact leptonic GIM cancellation giving BR(mu -> e gamma) ~ 10^-55 (42 decades below MEG II 2024).",
    },
  ],
});
