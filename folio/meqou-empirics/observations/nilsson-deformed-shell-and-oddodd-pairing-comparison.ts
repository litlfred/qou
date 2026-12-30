import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nilsson-deformed-shell-and-oddodd-pairing-comparison",
  title:
    "Proton-anchored 85-dps Nilsson shell damping, Gallagher--Moszkowski odd-odd residual pairing, and trans-lead $N = 126$ cliff benchmarks across $2{,}542$ bindings, $1{,}009$ composite $Q_{\\beta^-}$, and $1{,}051$ $Q_\\alpha$ emitters",
  interprets: "meqou-standard-model:thm:nilsson-deformed-shell-and-oddodd-pairing",
  uses: [
    "meqou-standard-model:thm:nilsson-deformed-shell-and-oddodd-pairing",
    "meqou-standard-model:prop:framing-spin-orbit-belt-scale",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "nilsson1955",
    "gallagher-moszkowski1958",
    "bohr-mottelson-pines1958",
    "bohr-wheeler1939",
    "froman1957",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/nilsson_oddodd_qbeta_and_translead_qalpha_probe.py",
    witness:
      "computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "nilsson-model",
    "gallagher-moszkowski",
    "odd-odd-pairing",
    "beta-decay",
    "alpha-decay",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-float64 five-arm comparison witness (`computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json`, `0` fitted parameters, `selected = none`, `probe-float64-guard` clean, `nonexact-compute` 0 hits) for bean `qou-w7a2`: cuts `1,009`-transition composite `Q_{beta^-}` median error from `24.43%` (`974/1009` exothermic, `oo -> ee = 29.48%`) down to `11.15%`–`11.32%` (`1,002`–`1,004 / 1,009` exothermic, `oo -> ee = 9.73%`–`10.51%`), verifies exact `0.0` Gallagher–Moszkowski invariance across all `808` non-odd-odd `Q_alpha` emitters (and `0.0` fixed-`A` `pairFourParity` across all `1,051` emitters), preserves `Q_alpha(208Pb) = -0.357` to `-0.437 MeV < 0` (`alpha`-stable), lifts derived `Q_alpha(210Po)` from `2.936 MeV` (`+21.07 dex` cliff) to `4.832 MeV` (`+3.41 dex`), predicts `Q_alpha(238U) = 4.2700 MeV` vs AME `4.2699 MeV` (`+0.0029%`, `+0.0158 dex` on `4.47 Gyr`), and achieves `1.018%` (`0.8605%` with `Y_{20}` Bohr–Wheeler stiffness) median binding error across all `2,542` AME2020 nuclides.",
    },
  ],
});
