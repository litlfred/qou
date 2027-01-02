import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the Conditional ratio m_u/m_d of the Standard Model ledger (row 25).
 * Owner rule 2026-12-04: every Conditional result names a paper conjecture and a Lean
 * class with no instance.
 */
export default definition({
  label: "def:chiral-light-quark-mass-laws",
  renamedFrom: ["conj:chiral-light-quark-mass-laws"],
  title: "Leading-order chiral mass laws for the model's pions and kaons (a choice of the model)",
  lean: {
    ref: "qou:QOU.StandardModel.QuarkMassConditionalConjectures.ChiralLightQuarkMassLaws",
  },
  uses: [
    "meqou-annexes:lem:dashen-chiral-mass-extraction",
    "meqou-foundations:def:aether-parameter",
    "meqou-annexes:prop:strange-ratio-from-kaon-pion-core",
  ],
  cites: ["dashen1969", "weinberg1977-quark-masses", "gasser-leutwyler1982"],
  tags: ["standard-model", "quarks", "chiral-symmetry"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:10Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM7JzzSiLBbxMncwHE6CeKjZ), option \"Yes, both, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:chiral-light-quark-mass-laws. The laws restrict nothing on their own (prop:chiral-mass-laws-content, on main). What is left is a choice: the m_u, m_d, m_s of the laws are read as the model's quark masses, plus the named premise that the electromagnetic shift reads charges, not generation (eps_EM = 1). So the block is a definition. The m_u/m_d row was already Selected. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-quark-mass/ (2b2f9a8726). Bean qou-wk5c. No number changes." },
    {
      kind: "status",
      date: "2026-12-24",
      body:
        "Owner card 2026-12-24 (\"Open it, remove the ratio\"): the strange ratio 3[3]_q^2, retired on 2026-12-18, is removed from the statement and from the Lean class; the ratio stays in prop:strange-ratio-from-kaon-pion-core. `laws_without_ratio` in QOU/EightfoldWay/PionKaonMassLaws.lean proves that every four masses satisfy the remaining laws. Bean qou-hu7x.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Stated by owner card 2026-12-18 (\"Fix both\"): ledger row 25 said the chiral premise for m_u/m_d was \"not stated as a conjecture\". Lean: class `ChiralLightQuarkMassLaws`; consequence `chiralLightQuarkMassLaws_extraction`, satisfiability `chiralLightQuarkMassLaws_consistent` (no instance). The Dashen share is left free: the comparison reports several arms and selects none.",
    },
  ],
});
