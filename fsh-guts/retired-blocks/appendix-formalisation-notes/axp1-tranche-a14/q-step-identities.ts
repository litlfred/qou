import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-step-identities",
  lean: { ref: "qou:QOU.Core.QStepIdentities.q_step_identities" },
  title: "Step identities in the ground ring, and the bar image of the bare energy ratio",
  uses: ["meqou-foundations:prop:ground-ring-q-step-identities", "rem:commring-constructivist-trust-boundary"],
  proofs: ["prf:q-step-identities"],
  tags: ["ground-ring", "q-steps", "bar-involution", "denominator-free"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Owner, 2026-11-30: \"what holds? what lean provedable? put in paper wwhat is\" (claim register `docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md`, rows P2, P3). Lean, sorry-free, standard axioms: `QOU/Core/QStepIdentities.lean` (`step_identities`, `bar_steps`, `dMinus_div_dPlus_sq`, `bar_energy_ratio`). The reading of the ratio as $E_0/m_e$ is not claimed here.",
    },
  ],
});
