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
    "cor:bohr-kinetic-scale-from-dirac",
    "def:three-calibration-discipline",
  ],
  tags: ["hydrogen", "bohr-model", "gap", "named-hypothesis", "open"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Items (3) and (4) are the fields `kinetic` and `coulomb` of `QOU.Observations.BohrModel.BohrScaleHypotheses`; items (1) and (2) are the open part of bean qou-ezhl (Lean so far: `RydbergScaleDegrees.reciprocal_forces_doubled_degree`, `RydbergPressureGreen.doubled_degree_iff_dim_three` under the named hypothesis `PressureGreenCoulomb`). Owner 2026-12-15: \"formal state gaps\"." },
    { kind: "status", date: "2026-12-15", body: "Restated after independent review: the old item (1) is split into the form of the balance (1) and its kinetic coefficient (2); positivity of tau and kappa is stated; the frequency rule is moved out of the conjecture into the closing remark, since the levels need only (1)-(4). Bean qou-gle4 still tracks it." },
    { kind: "status", date: "2026-12-21", body: "Item (3) reduced: `QOU.Observations.BohrKineticScale.kinetic_scale_of_dirac` derives 2mτ = ħ² from the Dirac inverse u(2mc²) = 1 (cor:bohr-kinetic-scale-from-dirac). Left in (3): the Dirac mass of the bound particle is m_e. Owner card 2026-12-21 (\"Revive 14740, then derive τ\"); bean qou-5cni." },
    { kind: "status", date: "2026-12-21", body: "Owner card 2026-12-21 (\"Mass is Cal_e; research κ\"): the Dirac mass of the bound electron is the calibration unit Cal_e, so item (3) holds; items (1), (2), (4) stay conjectural. κ = αħc (qou-okca) is to be attacked, preregistered and literature first." },
  ],
});
