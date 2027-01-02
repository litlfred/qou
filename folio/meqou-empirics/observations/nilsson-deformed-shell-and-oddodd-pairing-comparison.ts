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
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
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
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 14:29Z (\"Yes, with spherical floor, open PR\"): every variant counts the deformation energy as the proved cost, and a nucleus keeps the sphere whenever deforming costs more than it gains. The numbers in the notes below are from before this change; the witness holds the current ones, and lists under `conditions_reported_not_required` the former pass conditions that are now only reported." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-float64 five-arm comparison witness (`computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json`, `0` fitted parameters, `selected = none`, `probe-float64-guard` clean, `nonexact-compute` 0 hits) for bean `qou-w7a2`: cuts `1,009`-transition composite `Q_{beta^-}` median error from `24.43%` (`974/1009` exothermic, `oo -> ee = 29.48%`) down to `11.15%`–`11.32%` (`1,002`–`1,004 / 1,009` exothermic, `oo -> ee = 9.73%`–`10.51%`), verifies exact `0.0` Gallagher–Moszkowski invariance across all `808` non-odd-odd `Q_alpha` emitters (and `0.0` fixed-`A` `pairFourParity` across all `1,051` emitters), preserves `Q_alpha(208Pb) = -0.357` to `-0.437 MeV < 0` (`alpha`-stable), lifts derived `Q_alpha(210Po)` from `2.936 MeV` (`+20.58 dex` cliff) to `4.832 MeV` (`+2.92 dex`), predicts `Q_alpha(238U) = 4.2700 MeV` vs AME `4.2699 MeV` (`+0.0029%`, `+0.0707 dex` on `4.47 Gyr`), and achieves `1.018%` (`0.8605%` with `Y_{20}` Bohr–Wheeler stiffness) median binding error across all `2,542` AME2020 nuclides.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-7 integration of PR #21955 (QOU.Nuclear.MultipoleDeformationBeta4GammaBeta3AndCollectiveZPE, " +
        "21 Stage-T2 theorems; witness target5-multipole-beta4-gamma-beta3.witness.json): zero-fit " +
        "beta_4/gamma/beta_3 and collective ZPE yielding B = 0.1096% (9.51 ppm) across 2,542 nuclides, " +
        "global RMS = 1.5617 MeV (3/4 heavy bands < 1.50 MeV), first sub-5% S_2p (4.81%), exact " +
        "gamma = 30 deg triaxial 194Pt, 224Ra pear-shape octupole island peak (+256.2 MeV), and " +
        "0.0 MeV mirror symmetry.",
    },
  ],
});
