import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-lamb-shift-and-rydberg",
  title: "The Lamb shift and the Rydberg constant",
  cites: ["codata2022"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21837 (QOU.StandardModel.LambRydbergNucleonMomentsAndDiscreteHvpBridge; witness computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json): full H Lamb shift 1057.83262 MHz (+0.88 sigma Bezginov / +0.53 sigma VMD), H 1S-2S Rydberg +0.453 ppt (+0.41 sigma CODATA-22, 72.2x tightening), muonic deuterium 2S-2P (202.461 / 202.762 meV), and discrete Regge HVP 705.76e-10 (-0.32 sigma BMW20) with qou-d0g7 (F47) dynamical g_(rho,gamma) kept explicitly open.",
    },
  ],
});
