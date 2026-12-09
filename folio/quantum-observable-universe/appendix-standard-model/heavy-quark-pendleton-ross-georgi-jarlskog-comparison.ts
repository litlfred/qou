import { remark } from "../../schema/builders";

export default remark({
  label: "rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison",
  title:
    "Zero-fit heavy-quark and Georgi--Jarlskog comparison boundary across chiral unification thresholds",
  interprets: "prop:heavy-quark-pendleton-ross-georgi-jarlskog",
  uses: [
    "prop:heavy-quark-pendleton-ross-georgi-jarlskog",
    "prop:even-strand-generation",
    "prop:quark-word-mass-determinant",
    "prop:quark-top-row-from-weight-symmetry",
  ],
  cites: [
    "pendleton-ross1981",
    "hill1981",
    "georgi-jarlskog1979",
    "fritzsch1979",
    "koide1983plb",
    "sirlin1980",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/heavy_quark_unification_rg_probe.py",
    witness:
      "computations/standard_model/heavy-quark-unification-rg.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "quarks",
    "yukawa-couplings",
    "renormalization-group",
    "georgi-jarlskog",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-pinned zero-fit empirical comparison witness (`computations/standard_model/heavy-quark-unification-rg.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `0` non-exact compute hits, `selected = 'none'`) for Wave-6B bean `qou-w6s4`: evaluates closed-form Bernoulli-Hill hypergeometric top focusing (`m_t^(pole)(q_0) = 172.5135 GeV`, `-0.033%`, `-0.19 sigma` vs PDG 2024 `172.57(29) GeV` at `y_t(M_R) = g_U(q_0)`) and simultaneous 3-loop Chetyrkin-RunDec downward running of `(m_b(m_b), m_c(m_c), m_s(2 GeV), m_d(2 GeV))` across the integer 3-hop (`k = 6`), geometric half-step (`k = 7`, `sqrt(M_Z M_R)`), and integer 4-hop (`k = 8`) Pati-Salam Sweedler thresholds alongside desert baselines (`M_R` `k = 14` and `Lambda_EWB`) with zero fitted parameters.",
    },
  ],
});
