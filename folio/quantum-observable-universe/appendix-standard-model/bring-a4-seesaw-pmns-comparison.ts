import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-a4-seesaw-pmns-comparison",
  title:
    "Weinberg-locked Type-I seesaw neutrino mass splittings $(\\Delta m_{31}^2, \\Delta m_{21}^2)$ and Georgi--Jarlskog charged-lepton reactor--solar--CP PMNS mixing against NuFIT 6.0 and PDG 2024",
  interprets: "thm:bring-a4-seesaw-pmns-weinberg-lock",
  uses: [
    "thm:bring-a4-seesaw-pmns-weinberg-lock",
    "prop:even-strand-generation",
    "rem:lepton-word-gauge-ledger",
  ],
  cites: [
    "minkowski1977",
    "harrison2002",
    "altarelli-feruglio2006",
    "esteban-nufit2024",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/seesaw_pmns_weinberg_lock_probe.py",
    witness: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "neutrino",
    "seesaw",
    "pmns-mixing",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-anchored comparison witness (`computations/standard_model/seesaw-pmns-weinberg-lock.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `selected = none`) for Wave-6B bean `qou-w6s6`: locks `M_R(q_0)` strictly to the Weinberg `B - L` parity scale (`6.936e10 GeV` -> `sqrt(Delta m_31^2) = 0.05053 eV` [+0.80%], `Delta m_31^2 = 2.554e-3 eV^2` [+1.61%], `Delta m_21^2 / Delta m_31^2 = 16 h_0^4 = 0.03056` [+2.55%], `sum m_nu = 0.0594 eV < 0.120 eV`), and compares all five zero-fit charged-lepton skew-Cayley Clebsch arms of `U_PMNS = U_e^dagger U_TBM` (`3 sqrt(m_e / m_mu) -> theta_13 = 8.483 deg` [-0.36 sigma], `h_0 -> 8.501 deg` [-0.22 sigma], `J_CP^PMNS = -0.0340`).",
    },
  ],
});
