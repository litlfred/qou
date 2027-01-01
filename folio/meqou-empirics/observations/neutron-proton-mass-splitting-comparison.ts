import { remark } from "../../schema/builders";

export default remark({
  label: "rem:neutron-proton-mass-splitting-comparison",
  interprets: "meqou-standard-model:def:neutron-proton-mass-splitting",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Takes the measured comparison, the second model route (Q_β + m_e), the two-term charge-insertion record and the quantum-trace weighting paragraph from the former prop:neutron-proton-mass-splitting, now def:neutron-proton-mass-splitting (owner card 2026-12-07, verbatim: \"Definition plus comparison remark\"). Measured values are labelled inputs; no Lean." },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-11 synthesis of PR #21978 (QOU.Nuclear.PrecisionBBNLightElementsLithiumAndQSensitivityBridge; " +
        "witness precision-bbn-light-elements-lithium-and-q-sensitivity.witness.json): links " +
        "Delta m_np constructive sensitivity kappa = +37.04 to primordial 4He (+0.11 sigma, Y_p = 0.24531) " +
        "and the earliest cosmic stability anchor |Delta q/q_0| <= 7.31e-5 (73 ppm) at z ~ 4e8.",
    },
  ],
  title: "Comparison of the neutron-proton mass splitting with measurement",
  uses: ["meqou-standard-model:def:neutron-proton-mass-splitting"],
});
