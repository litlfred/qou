import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:kirchhoff-tellegen-port-reduction-hypothesis",
  lean: {
    ref: "qou:QOU.Nuclear.KirchhoffTellegenLightBinding.KirchhoffTellegenPortReductionHypothesis",
    validation: "leanok",
  },
  title:
    "Microscopic $3A$-strand Hecke and $\\mathfrak{sl}_3$ web reduction to $A$-port Kirchhoff--Tellegen determinants",
  uses: [
    "prop:ckm-web-port-cap-and-mode-sum",
  ],
  cites: [
    "foster1924",
    "weyl1923",
    "cautis-kamnitzer-morrison2014",
  ],
  tags: [
    "kirchhoff-networks",
    "tellegen-gyrator",
    "sl3-webs",
    "light-nuclei",
    "open-problem",
    "conjectural-framing",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Formalised as explicit typeclass `KirchhoffTellegenPortReductionHypothesis` in `QOU/Nuclear/KirchhoffTellegenLightBinding.lean` with constructive `ℚ` model instance `ratPortReductionModel` certifying non-vacuity (`0` `sorry`, `0` custom axioms). What remains open is deriving the Kron/Schur complement from the full $3A$-strand Iwahori--Hecke / CKM $(3, 3)$-web resolvent onto the $A$-port Laplacian-plus-gyrator matrix $\\mathcal{L}_A = I_A + L(\\delta\\chi) + G_{\\mathrm{Tellegen}}$ at base-$q_0$ scale $\\Lambda_q = 8 G_q^{\\sinh}(q_0) m_e$.",
    },
  ],
});
