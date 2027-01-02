import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ground-ring-q-step-identities",
  renamedFrom: ["prop:q-step-identities"],
  title: "Step identities in a commutative ring and the bar image of the bare step ratio",
  lean: {
    ref: "qou:QOU.Core.QStepIdentities.q_step_identities",
  },
  uses: [],
  proofs: ["prf:ground-ring-q-step-identities"],
  tags: ["ground-ring", "q-steps", "bar-involution", "denominator-free"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex E (`prop:q-step-identities`) under bean `qou-axp1` Tranche A14 (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and source `lean` validation mark preserved. The reading of the ratio as $E_0/m_e$ is not claimed here.",
    },
  ],
});
