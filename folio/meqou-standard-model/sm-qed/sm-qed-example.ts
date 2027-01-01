import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qed-example",
  title: "Worked example",
  cites: ["klute2020-mit-8701", "codata2022"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21837 (QOU.StandardModel.LambRydbergNucleonMomentsAndDiscreteHvpBridge; witness computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json): full H Lamb shift 1057.83262 MHz (+0.88 sigma Bezginov / +0.53 sigma VMD), H 1S-2S Rydberg +0.453 ppt (+0.41 sigma CODATA-22, 72.2x tightening), muonic deuterium 2S-2P (202.461 / 202.762 meV), and discrete Regge HVP 705.76e-10 (-0.32 sigma BMW20) with qou-d0g7 (F47) dynamical g_(rho,gamma) kept explicitly open.",
    },
  ],
});
