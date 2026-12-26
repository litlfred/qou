import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strange-ratio-from-kaon-pion-core",
  lean: {
    ref: "qou:QOU.StandardModel.StrangeRatioFromKaonPionCore.gmor_n40_strange_law_of_regular",
    validation: "not_checked",
  },
  title:
    "At leading-order GMOR the kaon--pion core $[3]_q[4]_q$ gives $2m_s = (2[3]_q[4]_q - 1)(m_u + m_d)$",
  uses: [
    "thm:strange-fusion-pair-selection-and-dashen-shift",
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
    "rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison",
  ],
  cites: [
    "weinberg1977-quark-masses",
    "gellmannoakesrenner1968",
    "kaplan-manohar1986",
    "leutwyler1996-ratios",
    "leutwyler2009-light-quark-masses",
  ],
  proofs: ["prf:strange-ratio-from-kaon-pion-core"],
  tags: [
    "appendix",
    "standard-model",
    "quarks",
    "chiral-perturbation-theory",
    "strange-quark",
    "conditional",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Conditional on N40 (Selected: the (3,4) kaon-pion core, relabelled a fit), leading-order GMOR (external), and the named identification of the bare core with the QCD (electromagnetism-free) mass ratio; item 1 also needs the isospin-averaged reading (item 2 is the charged-pair reading). Adopted by the owner on card cmsg_01CLiYvjTLE97k3bqmy2GDQM3fq3e2bqkVVRCW1C9RsUtG (15:43Z 2026-12-18, verbatim \"Replace with derived m_s\"): this relation replaces the P7 postulate 2 m_s = 3[3]_q^2 (m_u + m_d), which is retired (item 3). Lean in `QOU/StandardModel/StrangeRatioFromKaonPionCore.lean`: item 1 `gmor_n40_strange_law`, `gmor_n40_strange_law_of_regular`; item 2 `gmor_n40charged_strange_law`; item 3 `n40_p7_incompatible`, `n40_p7_incompatible_q`, `obstruction_at_one`; non-vacuity `gmor_n40_hypotheses_consistent`. `[CommRing R]`, no ½, no field, `0` sorry; `linear_combination` certificates checked in sympy and by Gröbner membership over Q and mod 10007, 32003. The field form is `MesonThreeByFourCharacterization.gmor_isospin_quark_ratio_iff`. Validation `not_checked`: no Lean toolchain in the authoring container. Source computation: D4-ms report of the quark-mass conditionals attack (2026-12-18).",
    },
  ],
});
