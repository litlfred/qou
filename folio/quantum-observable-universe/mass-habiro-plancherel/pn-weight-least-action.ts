import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pn-weight-least-action",
  title: "The proton-neutron weight has least action",
  lean: { ref: "qou:QOU.PreTranscription.LeastActionPairWeight.pair_weight_statement" },
  uses: ["prop:pn-averaging-uniqueness"],
  cites: ["landau1976mechanics"],
  proofs: ["prf:pn-weight-least-action"],
  tags: ["least-action", "colour-weight", "centre-of-mass", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 12:24:14Z, option \"Add theorem, state assumption\" on \"Add the least-action proof of the proton–neutron weight?\". Issue #20701, bean qou-qqm4. The identity 1/2 - delta/4 = m_p/(m_p + m_n) was already in QOU.Hecke.BondLetterIdentification (tPN_eq_proton_mass_fraction), without a mechanism. The averaging rule stays an assumption, and the formula for delta in q stays open (ident:flavor-split-aether-mass)." },
  ],
});
