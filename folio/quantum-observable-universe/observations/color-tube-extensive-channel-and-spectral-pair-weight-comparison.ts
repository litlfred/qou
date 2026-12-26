import { remark } from "../../schema/builders";

export default remark({
  label: "rem:color-tube-extensive-channel-and-spectral-pair-weight-comparison",
  title:
    "Proton-anchored pivotal spectral pair weight, $\\Lambda_{\\mathrm{FCC}}$ tetrahedral--octahedral void counts, and $2{,}542$-nuclide binding and rest-mass benchmarks",
  interprets: "thm:color-tube-extensive-channel-and-spectral-pair-weight",
  uses: [
    "thm:color-tube-extensive-channel-and-spectral-pair-weight",
    "conj:inter-nucleon-color-tube",
    "prop:level-3a-two-row-isobaric-parabola",
  ],
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "woronowicz1987",
    "eckmann1944",
    "horak-jost2013",
    "turaev-viro1992",
    "balsam2010",
    "danielewicz-lee2009",
    "wigner1937",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/color_tube_extensive_channel_binding_mass_probe.py",
    witness:
      "computations/probes/color-tube-extensive-channel-binding-mass.witness.json",
    status: "verified",
    requires: ["mpmath", "flint"],
  },
  tags: [
    "nuclear-binding",
    "color-tube",
    "spectral-measure",
    "octahedral-voids",
    "ame2020",
    "benchmark",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "85-dps proton-pinned comparison-boundary witness (`computations/probes/color-tube-extensive-channel-binding-mass.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `CAL-1` $m_e$, `CAL-2` $m_p$, `CAL-3` $m_{\\pi^\\pm}$ only) for bean `qou-ac3b` (addressing `qou-0c19` heavy binding volume deficit and `qou-h1e0` nuclear rest-mass deficit). Records `M_1(q_0^{-1}) = 1954.2625` (`-9.21%` deuteron slot-1 $T_z$ scale) vs `q_0 M_1(q_0^{-1}) = 2169.1895` (`+0.78%` deuteron scale), exact integer Euler void (`A - E + F - T - O_int = 1`) and polyhedral Hodge-2 (`3 F + 4 T + 8 O_int = 3 F_00 + 4(F_10 + F_01) + 5 F_11`) identities across all `265` distinct mass numbers, and `2,542`-nuclide binding (`5.84% / 5.41% / 4.50%` -> `3.97% / 3.16% / 2.71%` on the ball-Coulomb ($c = q_0^2$) contact budget; `3.26% / 2.81% / 2.36%` -> `2.32% / 1.80% / 1.85%` on $T_d$ radial stars and `2.30% / 1.75% / 1.85%` on $O_h$ radial stars) and nuclear rest-mass (`0.0578%` median -> `0.0158%` median / `0.0189%` mean on $T_d$ radial stars) metrics while preserving `1,009 / 1,009` (`100.0%`) exothermic composite $Q_{\\beta^-}$ (`26.74%` median, `0`-ulp shift).",
    },
  ],
});
