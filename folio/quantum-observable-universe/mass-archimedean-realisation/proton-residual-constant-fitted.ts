import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:proton-residual-not-partition-sum",
  label: "rem:proton-residual-constant-fitted",
  title: "The constant $12$ in the proton identity is fitted",
  tags: ["proton", "residual", "calibration"],
  uses: ["prop:proton-residual-not-partition-sum"],
  computation: {
    engine: "python",
    script: "computations/proton_residual_rootcause.py",
    witness: [
      "computations/proton-residual-rootcause.witness.json",
      "computations/codata-masses.witness.json",
    ],
    status: "verified",
  },
  authorNotes: [
    { kind: "caveat", date: "2026-11-18", body: "The integer 12 in m_p/m_e = 2(Vol(4_1)/hbar_q^2) F_Bor - 12 is a FIT: selected because 2 m_mu F_Bor(q_0) exceeds m_p by about 12 m_e (docs/audits/2026-05-25-proton-mass-identity-12-me-ocneanu.md, status: empirical near-identity, needs categorical proof). The Ocneanu -1/12 reading was retracted 2026-05-26; 12 = dim V_(2,1)*|S_3| = 2 F_Bor(1) are readings only. Owner ruling 2026-11-18 (card: label as fit). Derivation gap tracked in a bean." },
  ],
});
