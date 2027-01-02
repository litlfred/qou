import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nearest-neighbor-complex-cayley-su3-comparison",
  title:
    "Empirical comparison of $\\bar{\\theta}_{\\mathrm{tree}} = 0$, $z_{13} \\neq 0$ triangle-loop exclusion, common-scale Jarlskog CP violation, and the Ellis--Gaillard three-loop neutron-EDM bound",
  interprets: "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
  uses: [
    "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
    "ident:strong-cp-nearest-neighbor-su3-coupling",
    "meqou-standard-model:def:standard-model",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/strong_cp_su3_audit.py",
    witness: "computations/standard_model/strong-cp-su3-audit.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  cites: [
    "pdg2024",
    "codata2022",
    "ellis-gaillard1979",
    "jarlskog1985",
    "kobayashi-maskawa1973",
  ],
  tags: [
    "appendix",
    "standard-model",
    "strong-cp",
    "neutron-edm",
    "ckm",
    "jarlskog-invariant",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned comparison-boundary evaluation (`0` fitted parameters, but the loop shift $\\delta\\bar{\\theta}_{\\mathrm{loop}}$ uses the measured PDG $m_\\tau = 1.77686\\;\\mathrm{GeV}$ as the Georgi--Jarlskog $m_b$ seed of its $m_c$, $m_b$ (owner tap 2026-12-25 17:27Z), `0` `float64`, common renormalization scale $\\mu_c = 2\\;\\mathrm{GeV}$) backed by `computations/standard_model/strong-cp-su3-audit.witness.json` and `QOU/StandardModel/StrongCPNearestNeighborSU3.lean` (bean `qou-w6s1`): verifies $|\\operatorname{Im}\\det(I_3 \\pm K)| = 0$, $\\|U^\\dagger U - I_3\\|_\\infty < 3.8 \\times 10^{-96}$, $|\\arg\\det(M_u M_d)| < 1.6 \\times 10^{-92}\\;\\mathrm{rad}$ ($\\bar{\\theta}_{\\mathrm{tree}} = 0$, eliminating $\\theta = \\pi$), $J_{\\mathrm{CP}} = 2.24 \\times 10^{-5}$ zero-fit ($2.88 \\times 10^{-5}$ on the common-scale $\\mu_c = 2\\;\\mathrm{GeV}$ Fritzsch--Xing benchmark vs PDG $3.08 \\times 10^{-5}$), $z_{13} \\neq 0$ shortcut exclusion ($|\\Delta\\bar{\\theta}_{\\mathrm{tree}}| = 2.02 \\times 10^{-7}\\;\\mathrm{rad}$, $2{,}022\\times$ above $10^{-10}$), and Ellis--Gaillard 3-loop shift $|\\delta\\bar{\\theta}_{\\mathrm{loop}}| = 2.25 \\times 10^{-16} \\ll 1.0 \\times 10^{-10}$ ($|d_n|_{\\mathrm{loop}} = 5.39 \\times 10^{-32}\\;e\\cdot\\mathrm{cm} \\ll 1.8 \\times 10^{-26}\\;e\\cdot\\mathrm{cm}$).",
    },
  ],
});
