import { remark } from "../../schema/builders";

export default remark({
  label: "rem:framing-spin-orbit-shell-and-yukawa-mirror-coulomb-comparison",
  title:
    "Proton-anchored 85-dps magic-shell closure benchmarks across $2{,}542$ nuclides and single-Yukawa surface-diffuseness Coulomb across $36$ mirror pairs",
  interprets: "meqou-standard-model:prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
  uses: [
    "meqou-standard-model:prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
    "meqou-standard-model:conj:framing-spin-orbit-and-yukawa-mirror-coulomb",
    "conj:folded-yukawa-shell-term",
  ],
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "mayer1949",
    "haxel-jensen-suess1949",
    "nolen-schiffer1969",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/spin_orbit_magic_shell_and_yukawa_mirror_coulomb_probe.py",
    witness:
      "computations/probes/spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "spin-orbit",
    "magic-numbers",
    "mirror-nuclei",
    "coulomb",
    "yukawa-potential",
    "comparison-boundary",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): OneDensity" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [the framing spin--orbit and Yukawa mirror-Coulomb conjecture](#conj:framing-spin-orbit-and-yukawa-mirror-coulomb) | forward-link [the folded-Yukawa shell-term conjecture](#conj:folded-yukawa-shell-term)" },
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps proton-pinned zero-float64 comparison witness (`computations/probes/spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe.witness.json`, `probe-float64-guard` clean, `nonexact-compute` 0 hits) for bean `qou-ac6s`: evaluates `eta_TD = 4.83550823e-4`, `E_TD = 0.45370224 MeV` (`+32.6666 MeV` on doubly-magic `208Pb`), on the production mass table (site-sum Coulomb) cuts `2,542`-nuclide binding error from `15.92%` mean / `16.32%` median to `14.08%` mean / `14.40%` median (pre-shell magic-distance slope `-0.7990 -> -0.5411 MeV/step`); on the 15 December 2026 ball-Coulomb ($c = q_0^2$) table, kept as a labelled comparison arm (owner card 2026-12-27, issue #20862), the same cut reads `5.84%` / `5.41%` to `4.53%` / `3.85%` (`-0.7617 -> -0.5038 MeV/step`); verifies `A10` `StrongChargeSymmetric` elimination of the `30.99 MeV` `40Ar/40Ti` placement asymmetry, and cuts `36`-mirror-pair (`A = 5..75`) Coulomb median error from `23.16%` to `2.51%` (`1.83%` / `1.78%` double-folded) while flattening Spearman `rho(A >= 11)` from `+0.566` (`FAIL >= 0.4`) to `+0.299` (`PASS < 0.4`) and curing `5He/5Li` (`-7.76% -> -0.68%`) and `3H/3He` (`-22.16% -> -15.52%` at bulk `d = (3/2) lambda_bar_pi`, `-0.97%` at `T = 0` holonomy spacing `q_0^2 lambda_bar_pi`).",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-11 integration of PR #22007 (QOU.Nuclear.NuclearMagneticMomentsSchmidtSachsAndQuadrupoleBridge; " +
        "witness nuclear-magnetic-moments-schmidt-sachs-and-quadrupole.witness.json): exact isovector " +
        "MEC cancellation (1.98% aligned median), opposite-sign Arima-Horie 209Bi 78.82% closure, " +
        "and Helm invariance (177Hf +0.89%).",
    },
  ],
});
