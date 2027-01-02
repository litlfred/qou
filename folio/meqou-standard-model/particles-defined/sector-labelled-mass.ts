import { definition } from "../../schema/builders";

export default definition({
  label: "def:sector-labelled-mass",
  defines: ["sector-labelled-mass"],
  lean: { ref: "qou:QOU.QBeta.FlavourC1LabelledTrace.refinedLabelledMass", validation: "not_checked" },
  title: "Sector mass (u/d-refined labelled trace)",
  tags: ["mass", "categorical-trace", "flavour", "named-choice"],
  uses: [
    "meqou-geometry-and-mass:def:mass-identity",
    "def:labelled-mass-trace",
    "def:nuclear-isospin",
    "meqou-foundations:sec:introduction-named-choices",
    "def:beta-decay-skein",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02 on N33, verbatim option \"Keep it, say it is a choice (Recommended)\": one sentence says where the difference comes from. No number changes." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: (owner ruling 2026-12-05: $d$ and $e^-$ sit on the $K = q$ line); (owner ruling 2026-12-05)" },
    { kind: "status", date: "2026-12-04", body: "Owner card answer (23:43:03Z 2026-12-04), verbatim \"Add sector mass beside it\" on \"Add the u/d sector mass beside mass-identity, making C1 derived?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMVVqLJfTQDbT1k9gQL59oUk). Added beside def:mass-identity, which is unchanged: the four sector masses sum to the mass. The β-decay functional is the udd sector mass minus the uud sector mass (named choice N33); with it, conjecture C1 is a theorem (QOU.QBeta.DecayConjectures.sectorDecay_isWeightTrace). No scored number moves; the scored Q_β keeps |·|, so the sign bit (u/d orientation, same flip as q ↔ q⁻¹) stays recorded, not adopted. Audit: docs/audits/2026-12-04-flavour-c1-labelled-trace.md." },
    { kind: "status", date: "2026-12-05", body: "Owner card answers. (1) 01:43:48Z, \"Per-state expectation (÷ dim W)\" on \"Normalise sector masses per state (÷3) or by the whole space (÷[2]3)?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQME7M5jDmrTtdWQQQr6e6fNF): the β-decay functional uses the per-state sector mass Tr_s(K^⊗3 β)/dim W_s = ([2]^3/3)·share, and the share keeps summing to the mass. (2) 01:04:56Z, \"Switch label to d, e− on K = q\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMQPb4t4Nn6xfPSXzLAiCUWc): d sits on K = q. No scored number moves in this PR; production already scores the flavour cell 2U ln q, which is the per-state functional with V^3 ↦ 1 and h ↦ 2 ln q." },
    { kind: "note", date: "2026-12-07", body: "Reading R2 of the scored Q_beta: owner ruling 2026-12-07. Sign of epsilon fixed by the 2026-12-05 label ruling (d on K = q) (moved from prose)." },
    { kind: "note", date: "2026-12-04", body: "Owner ruling 2026-12-04: the definition keeps the four sectors (moved from prose)." },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): six-position split is QOU.QBeta.NucleonPositionSplit" },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): QOU.Nuclear.SectorStateNormalisation.perState_ne_zero; QOU.QBeta.DecayConjectures.sectorDecay_isWeightTrace; QOU.Nuclear.SectorStateNormalisation" },
  ],
});
