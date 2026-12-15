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
    { kind: "status", date: "2026-12-15", body: "Items (3) and (4) are the fields `kinetic` and `coulomb` of `QOU.Observations.BohrModel.BohrScaleHypotheses`; items (1) and (2) are the open part of bean qou-ezhl (Lean so far: `RydbergScaleDegrees.reciprocal_forces_doubled_degree`, `RydbergPressureGreen.doubled_degree_iff_dim_three` under the named hypothesis `PressureGreenCoulomb`). Owner 2026-12-15: \"formal state gaps\"." },
    { kind: "status", date: "2026-12-15", body: "Restated after independent review: the old item (1) is split into the form of the balance (1) and its kinetic coefficient (2); positivity of tau and kappa is stated; the frequency rule is moved out of the conjecture into the closing remark, since the levels need only (1)-(4). Bean qou-gle4 still tracks it." },
  ],
});
