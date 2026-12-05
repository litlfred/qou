import { definition } from "../../schema/builders";

export default definition({
  label: "def:sector-labelled-mass",
  defines: ["sector-labelled-mass"],
  lean: { ref: "qou:QOU.QBeta.FlavourC1LabelledTrace.refinedLabelledMass", validation: "not_checked" },
  title: "Sector mass (u/d-refined labelled trace)",
  tags: ["mass", "categorical-trace", "flavour", "named-choice"],
  uses: [
    "def:mass-identity",
    "def:labelled-mass-trace",
    "sec:introduction-named-choices",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner card answer (23:43:03Z 2026-12-04), verbatim \"Add sector mass beside it\" on \"Add the u/d sector mass beside mass-identity, making C1 derived?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMVVqLJfTQDbT1k9gQL59oUk). Added beside def:mass-identity, which is unchanged: the four sector masses sum to the mass. The β-decay functional is the udd sector mass minus the uud sector mass (named choice N33); with it, conjecture C1 is a theorem (QOU.QBeta.DecayConjectures.sectorDecay_isWeightTrace). No scored number moves; the scored Q_β keeps |·|, so the sign bit (u/d orientation, same flip as q ↔ q⁻¹) stays recorded, not adopted. Audit: docs/audits/2026-12-04-flavour-c1-labelled-trace.md." },
  ],
});
