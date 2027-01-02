import { remark } from "../../schema/builders";

export default remark({
  label: "rem:unified-2548-nuclide-topological-atlas-weld-comparison",
  title:
    "Proton-anchored zero-parameter evaluation of the unified $2{,}548$-nuclide ($A = 2\\dots 270$) simplicial topological atlas weld across $1{,}119$ exothermic $Q_\\alpha$ emitters, $1{,}013$ isobaric $Q_{\\beta^-}$ transitions including ${}^3\\mathrm{H} \\to {}^3\\mathrm{He}$, and ${}^8\\mathrm{Be} / {}^5\\mathrm{He} / {}^5\\mathrm{Li}$ unbound resonances",
  interprets: "meqou-standard-model:thm:unified-2548-nuclide-topological-atlas-weld",
  uses: [
    "meqou-standard-model:def:unified-2548-nuclide-topological-atlas-weld",
    "meqou-standard-model:prop:simplicial-jm4-topological-regime-boundary",
    "meqou-standard-model:thm:droplet-isobaric-and-davies-nix-slope-laws",
    "meqou-standard-model:thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
    "meqou-foundations:prop:hexadecapole-axisymmetric-jet-shape-factors",
  ],
  cites: [
    "ame2020",
    "nubase2020",
    "codata2022",
    "pdg2024",
    "wigner1937",
    "ikeda-takigawa-horiuchi1968",
    "saito1969",
    "froman1957",
    "cottingham1963",
    "nolen-schiffer1969",
    "davies-nix1976",
    "walker-loud-carlson-miller2012",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/unified_2548_nuclide_topological_atlas_weld_probe.py",
    witness:
      "computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "simplicial-homology",
    "nuclear-binding",
    "alpha-decay",
    "beta-decay",
    "beryllium-8",
    "tritium",
    "comparison-boundary",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 14:29Z (\"Yes, with spherical floor, open PR\"): every variant counts the deformation energy as the proved cost, and a nucleus keeps the sphere whenever deforming costs more than it gains. The numbers in the notes below are from before this change; the witness holds the current ones, and lists under `conditions_reported_not_required` the former pass conditions that are now only reported." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-float64 four-arm comparison witness (`computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json`, `0` fitted parameters, `selected = none`, pre-registered in `computations/nuclear/PREREGISTRATION_unified_2548_nuclide_topological_atlas_weld.md`) for bean `qou-w8a5`: evaluates all `2,548` measured non-estimated `A >= 2` AME2020 nuclides (`A = 2..270`: `2,542` canonical bulk rows plus `3He, 4He, 4H, 4Li, 5H, 6H`), achieving `0.5604%` median (`1.1312%` mean, `0.9951%` energy-weighted, `0.005706%` nuclear rest-mass median) across all `2,548` nuclides on single-Yukawa, cutting `A = 2..11` binding median error from `14.090%` (unspliced) to `2.6396%` (`1.8818%` on `|N - Z| <= 2`; `A = 2..16` median `1.9797%`, valley `1.1865%`), certifying `B(4He) = 29.1029 MeV > 0`, `B(8Be) = 56.8477 MeV` (`+0.6164%`), `Q_alpha(8Be -> 2 4He) = +1.3580 MeV > 0`, `S_n(5He) = -2.3337 MeV < 0`, `S_p(5Li) = -2.0827 MeV < 0`, `S_n(4H) = -10.7157 MeV < 0`, `S_p(4Li) = -11.5252 MeV < 0`, self-consistent `Q_alpha` across `1,051` (`18.77%` median on single-Yukawa; `0.6920 dex` 6-emitter prolate+BCS WKB on double-Yukawa; `208Pb < 0` stable) and `1,119` exothermic emitters (`19.93%`), and unified isobaric `Q_{beta^-}` across all `1,013` measured `A >= 2` transitions (`9.745%` median, `622.58 keV` mean vs `673.89 keV` unspliced, `1,006 / 1,013` exothermic, `3H -> 3He = 24.639 keV` vs AME2020 `18.592 keV`).",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 Nuclear Mission 7 integration (PR #22115, NuclearCollectiveModeThresholdAndUnifiedSub14MeVBridge; downstream macroscopic consistency F29/F49, 105/95-dps dual-engine witness, 0.0 MeV mirror symmetry, fake_retirements = 0): microscopic 0s/0p/sd Pauli collective-mode threshold unifying RMS = 1.3745 MeV, 4/4 heavy bands < 1.50 MeV, and A = 2-16 = 2.49% (8.569 ppm) in arm_7, plus all-time record RMS = 1.3676 MeV (8.508 ppm) in arm_9, sub-11% Q_alpha = 10.90% in arm_8, and A = 2-16 = 2.28% in arm_6.",
    },
  ],
});
