import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-a4-seesaw-pmns-comparison",
  title:
    "Weinberg-locked Type-I seesaw neutrino mass splittings $(\\Delta m_{31}^2, \\Delta m_{21}^2)$ and charged-lepton Clebsch-branch reactor--solar--CP PMNS mixing against NuFIT 6.0 and PDG 2024",
  interprets: "thm:bring-a4-seesaw-pmns-weinberg-lock",
  uses: [
    "thm:bring-a4-seesaw-pmns-weinberg-lock",
    "prop:even-strand-generation",
    "rem:lepton-word-gauge-ledger",
    "def:majorana-condensate-scale",
  ],
  cites: [
    "minkowski1977",
    "harrison2002",
    "altarelli-feruglio2006",
    "albright-rodejohann2009",
    "lam2008-horizontal-symmetry",
    "antusch-king2005-charged-lepton",
    "king2012-tbc",
    "antusch-maurer2011",
    "esteban-nufit2024",
    "juno2026",
    "pdg2024",
    "mohapatra-senjanovic1980",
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
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Arm C3 demoted (owner card 2026-12-18): it is King's 2012 tri-bimaximal-Cabibbo pattern, listed because it is closest to the data, not a Georgi-Jarlskog derivation (GJ gives theta12^e = theta_C/3, Antusch-Maurer 2011). TBM is a reference frame here, not an A4 prediction (Lam 2008). Old wording in fsh-guts retired-wording/2026-12-18-pmns-tm2-restatement; audit docs/audits/2026-12-18-sm-conditional-pmns.md.",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body: "All eight even seesaw exponents are listed; 14 was kept because it comes closest, and all eight miss. Table: computations/standard_model/every-version-quark-seesaw-kaon.witness.json. Note: docs/audits/2027-01-02-every-version-quark-seesaw-kaon.md.",
    },
  ],
});
