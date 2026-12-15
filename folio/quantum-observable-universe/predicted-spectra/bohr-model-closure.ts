import { conjecture } from "../../schema/builders";

/**
 * The gaps of the Bohr model in QOU, stated formally. Owner 2026-12-15: "derive what we
 * can.. formal state gaps." Epic qou-ktne.
 */
export default conjecture({
  label: "conj:bohr-model-closure",
  title: "Closure of the Bohr model",
  tracking: ["qou-ezhl", "qou-5cni", "qou-okca", "qou-gle4", "qou-ktne"],
  uses: [
    "prop:bohr-model-from-scale-balance",
    "prop:rydberg-scale-balance",
    "prop:rydberg-content-ladder",
    "prop:discrete-quantum-pressure",
    "prop:em-coupling-projection",
  ],
  tags: ["hydrogen", "bohr-model", "gap", "named-hypothesis", "open"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Items (ii) and (iii) are the fields `kinetic` and `coulomb` of `QOU.Observations.BohrModel.BohrScaleHypotheses`; item (i) is the open part of bean qou-ezhl (Lean so far: `RydbergScaleDegrees.reciprocal_forces_doubled_degree`, `RydbergPressureGreen.doubled_degree_iff_dim_three` under the named hypothesis `PressureGreenCoulomb`). Owner 2026-12-15: \"formal state gaps\"." },
  ],
});
