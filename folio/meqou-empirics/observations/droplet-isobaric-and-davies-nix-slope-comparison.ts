import { remark } from "../../schema/builders";

export default remark({
  label: "rem:droplet-isobaric-and-davies-nix-slope-comparison",
  title:
    "Empirical comparison of Davies--Nix Maxwell $1/r$ Coulomb, $\\kappa_{SS}(q_0) = \\tfrac{9}{4} q_0^{-1}$ droplet stiffening, derived $Q_\\alpha^{\\mathrm{der}}$ across $1{,}051$ emitters, and end-to-end Fr\\\"oman prolate WKB half-lives",
  interprets: "meqou-standard-model:thm:droplet-isobaric-and-davies-nix-slope-laws",
  uses: [
    "meqou-standard-model:thm:droplet-isobaric-and-davies-nix-slope-laws",
    "meqou-standard-model:def:droplet-isobaric-and-davies-nix-slope",
    "meqou-standard-model:thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "meqou-standard-model:def:prolate-fcc-quadrupole-wkb",
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/davies_nix_droplet_qalpha_slope_probe.py",
    witness:
      "computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json",
    status: "verified",
    requires: ["mpmath", "flint"],
  },
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "davies-nix1976",
    "myers-swiatecki1969",
    "danielewicz2003",
    "bohr-wheeler1939",
    "rasmussen-segall1956",
    "froman1957",
    "gamow1928",
  ],
  tags: [
    "nuclear-binding",
    "alpha-decay",
    "ame2020",
    "benchmark",
    "coulomb-energy",
    "droplet-model",
    "prolate-deformation",
    "wkb",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 14:29Z (\"Yes, with spherical floor, open PR\"): the prolate variants count the deformation energy as the proved cost; Variant 5 takes the lower-energy shape and now feeds the half-lives; Variant 4 keeps the wrong sign as a labelled control." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned comparison-boundary evaluation (`0` fitted parameters, `0` `float64`, `0` model-mixing) backed by `computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json` and `QOU/Nuclear/DropletIsobaricAndSlopeLaws.lean` (bean `qou-w5n1`).",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-8 integration of PR #21972 (QOU.Nuclear.GiantMonopoleResonanceAndIncompressibilityBridge; " +
        "witness giant-monopole-resonance-and-incompressibility.witness.json): softened RMF arms " +
        "hitting RCNP K_tau = -550 +/- 100 MeV at -0.17 sigma (HLS) and +0.14 sigma (N44), 208Pb " +
        "GMR 14.00 vs 13.96 MeV (+0.19 sigma), and 1.76-1.80% median across all 7 RCNP/TAMU " +
        "landmarks (vs linear Walecka +75.7%).",
    },
  ],
});
