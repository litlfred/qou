import { remark } from "../../schema/builders";

export default remark({
  label: "rem:neutron-proton-mass-splitting-comparison",
  interprets: "meqou-standard-model:def:neutron-proton-mass-splitting",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Takes the measured comparison, the second model route (Q_β + m_e), the two-term charge-insertion record and the quantum-trace weighting paragraph from the former prop:neutron-proton-mass-splitting, now def:neutron-proton-mass-splitting (owner card 2026-12-07, verbatim: \"Definition plus comparison remark\"). Measured values are labelled inputs; no Lean." },
  ],
  title: "Comparison of the neutron-proton mass splitting with measurement",
  uses: ["meqou-standard-model:def:neutron-proton-mass-splitting"],
});
