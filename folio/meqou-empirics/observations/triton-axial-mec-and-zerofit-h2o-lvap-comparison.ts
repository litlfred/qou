import { remark } from "../../schema/builders";

export default remark({
  label: "rem:triton-axial-mec-and-zerofit-h2o-lvap-comparison",
  title:
    "Empirical comparison of ${}^3\\mathrm{H} \\to {}^3\\mathrm{He}$ $D$-state and $\\Delta(1232)$ axial meson-exchange half-life variants and zero-fit Slater--Clementi--Coulson $\\mathrm{O\\text{--}H}$ bond energy and water $L_{\\mathrm{vap}}$ evaluations",
  interprets: "meqou-standard-model:thm:triton-axial-mec-and-zerofit-h2o-lvap",
  uses: [
    "meqou-standard-model:thm:triton-axial-mec-and-zerofit-h2o-lvap",
    "meqou-standard-model:conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis",
    "meqou-standard-model:thm:composite-beta-shape-and-benchmark-upgrade",
    "meqou-standard-model:prop:cottingham-np-split",
  ],
  cites: [
    "schiavilla1998",
    "baroni2016",
    "ericson-weise1988",
    "fujita-miyazawa1957",
    "sirlin1967",
    "wilkinson1982",
    "slater1930",
    "clementi-raimondi1963",
    "heitler-london1927",
    "cusachs1965",
    "pauling1931",
    "bent1961",
    "ame2020",
    "codata2022",
    "pdg2024",
    "ramirez-jimenez-etal2026",
    "ame2020tables",
    "nubase2020",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/triton_axial_mec_and_zerofit_h2o_lvap_probe.py",
    witness:
      "computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "tritium",
    "beta-decay",
    "half-life",
    "meson-exchange-currents",
    "covalent-bonding",
    "slater-screening",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps (95-dps working precision) proton-anchored zero-fit comparison (`computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json`, `0` float64, `0` empirical bond literals, `selected = 'none'`, bean `qou-w7a4`) evaluating `thm:triton-axial-mec-and-zerofit-h2o-lvap` and `conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis` across (A) four zero-fit ${}^3\\mathrm{H} \\to {}^3\\mathrm{He}$ half-life arms plus the end-to-end derived-$Q_\\beta$ sensitivity audit, closing the bare $(0s)^3$ $-3.00\\%$ ($-166.6\\sigma$) residual to $+0.326\\%$ ($3.90049 \\times 10^8\\;\\mathrm{s}$) on $\\hbar_q$ and $+0.442\\%$ ($3.90497 \\times 10^8\\;\\mathrm{s}$) on $[9]_{q_0}$, and (B) four empirical-literal-free $\\mathrm{O\\text{--}H}$ bond-energy ($441.71\\text{--}458.79\\;\\mathrm{kJ/mol}$, $-3.75\\%\\text{ to }-0.024\\%$) and $L_{\\mathrm{vap}}(\\mathrm{H_2O})$ ($38.61\\text{--}40.10\\;\\mathrm{kJ/mol}$, $-5.03\\%\\text{ to }-1.36\\%$ at $373.15\\;\\mathrm{K}$) arms.",
    },
  ],
});
