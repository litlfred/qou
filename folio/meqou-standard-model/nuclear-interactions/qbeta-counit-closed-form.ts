import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qbeta-counit-closed-form",
  proofs: ["prf:qbeta-counit-closed-form"],
  lean: {
    ref: "qou:QOU.Nuclear.QbetaCounitClosedForm.qbeta_counit_closed_form",
    validation: "not_checked",
  },
  title:
    "Closed form of the counit $Q$-value $\\varepsilon(\\Delta)\\cdot\\mathfrak{E}_0$",
  uses: [
    "def:typed-crossing-operator",
    "rem:energy-scale-planck",
  ],
  tags: [
    "beta-decay",
    "q-value",
    "frobenius-counit",
    "markov-trace",
    "symbolic",
    "lean-verified",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated on the full-twist nucleon word (owner rulings 2026-12-22: Delta on the production word; derive the gluon from all strands; card tap 'Restate on the full twist'; bean qou-hpwf, docs/coordination/owner-rulings.md). Each nucleon is the Borromean core, the three typed quark-pair crossings and the gluon on all three strand pairs, A12 A13 A23 = (sigma0 sigma1)^3, 15 crossings. lean.ref proves the 15-step reduction in the H3A ring (nucleon_v, eps_delta), pairGluons_eq_fullTwist, and the closed form m_e (q+1) P12(q)/(4 q^8); standard axioms only. The short 1-/2-crossing model Delta_S (epsilon = h^2/2 - h) and its notes are in fsh-guts at retired-blocks/nuclear-interactions-delta-short-model-2026-12-22/. The library QOU.Interactions.QBetaEnergyScale.epsNPq / Qbeta_closed still carry Delta_S's value and are not consumed here." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Formalized as `QOU.QBeta.CounitSigmaOne.h_eq_zero_of_image_one`." },
    {
      kind: "note",
      date: "2026-11-15",
      body: "Moved from prose: Scope-(a) throughout: none of this shows the $Q$-value wrong. It records which functional the construction evaluates, and that it is excluded by the canonical convention. See beans `qou-99qc` (the open decision), `qou-xzrj` (the residual), and `docs/audits/2026-08-26-qbeta-epsilon-is-inadmissible-under-convention-d.md`.",
    },
  ],
});
