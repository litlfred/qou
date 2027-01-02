import { remark } from "../../schema/builders";

export default remark({
  label: "rem:surface-symmetry-skin-and-alpha-quartet-comparison",
  title:
    "Empirical comparison: seven-variant parameter-free ablation across $2{,}548$ bindings, $1{,}013$ $Q_{\\beta^-}$ transitions, $1{,}051$ $Q_\\alpha$ emitters, and $37$ $T = 1/2$ mirror doublets",
  interprets: "meqou-standard-model:thm:surface-symmetry-skin-and-alpha-quartet",
  uses: [
    "meqou-standard-model:thm:surface-symmetry-skin-and-alpha-quartet",
    "def:surface-skin-exchange-quartet-terms",
    "prop:exchange-and-skin-lower-mirror-splitting",
    "rem:alpha-decay-gamow-tunneling",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
    "meqou-foundations:prop:hexadecapole-axisymmetric-jet-shape-factors",
  ],
  cites: [
    "ame2020",
    "myers-swiatecki1969",
    "danielewicz2003",
    "nolen-schiffer1969",
    "strutinsky1967",
    "froman1957",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py",
    witness:
      "computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "nuclear-physics",
    "symmetry-energy",
    "nolen-schiffer",
    "strutinsky",
    "alpha-decay",
    "beta-decay",
    "benchmarks",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 14:29Z (\"Yes, with spherical floor, open PR\"): every variant counts the deformation energy as the proved cost, and a nucleus keeps the sphere whenever deforming costs more than it gains. The numbers in the notes below are from before this change; the witness holds the current ones, and lists under `conditions_reported_not_required` the former pass conditions that are now only reported." },
    { kind: "note", date: "2027-01-01", body: "Corrected a misprint: c_FS = (5/4)(3/(2 pi))^(2/3) = 0.763609 (the witness value), not 0.764204. No other number changed." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-fit seven-arm ablation comparison (`fitted_parameters = 0`, `selected = 'none'`) for `thm:surface-symmetry-skin-and-alpha-quartet` and `conj:surface-symmetry-skin-and-alpha-quartet-hypothesis`, certified in `computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json`.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-7 integration of PR #21953 (QOU.Nuclear.SymmetryEnergyAndRProcessWaitingPointBridge; " +
        "witness symmetry-energy-and-rprocess-waiting-points.witness.json): unified (J, L, K_sym) " +
        "clearing Oertel/CREX/RCNP/NICER bands, 78Ni S_2n (-0.004 MeV) and 208Pb Delta_2n " +
        "(-0.014 MeV) vs AME2020, and GW170817 kilonova Saha equilibrium locking all 3/3 solar " +
        "r-process abundance peaks (80Zn, 130Cd, 195Tm).",
    },
  ],
});
