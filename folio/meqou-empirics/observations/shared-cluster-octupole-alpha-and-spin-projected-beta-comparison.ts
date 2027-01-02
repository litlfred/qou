import { remark } from "../../schema/builders";

export default remark({
  label: "rem:shared-cluster-octupole-alpha-and-spin-projected-beta-comparison",
  title:
    "Proton-anchored zero-parameter shared-$(A - 4)$ octupole and hexadecapole $Q_\\alpha$ peel, signed Land\\'e--Nordheim Gallagher--Moszkowski composite $Q_{\\beta^-}$, and three-dimensional Behrens--B\\\"uhring half-life ablation across $1{,}051$ $\\alpha$-emitters, $1{,}009$ $\\beta^-$ transitions, and $2{,}542$ bindings",
  interprets: "meqou-standard-model:thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
  uses: [
    "meqou-standard-model:def:shared-cluster-octupole-alpha-and-gm-qbeta",
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
    "meqou-foundations:prop:hexadecapole-axisymmetric-jet-shape-factors",
  ],
  cites: [
    "ame2020",
    "nubase2020",
    "codata2022",
    "pdg2024",
    "bohr-wheeler1939",
    "mayer1949",
    "nilsson1955",
    "froman1957",
    "bohr-mottelson-pines1958",
    "gallagher-moszkowski1958",
    "cottingham1963",
    "sirlin1967",
    "nolen-schiffer1969",
    "behrens-buhring1971",
    "davies-nix1976",
    "behrens-buhring1982",
    "moller1995",
    "walker-loud-carlson-miller2012",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/shared_alpha_octupole_and_gm_spin_qbeta_probe.py",
    witness:
      "computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "alpha-decay",
    "beta-decay",
    "octupole-deformation",
    "hexadecapole",
    "gallagher-moszkowski",
    "shape-factor",
    "comparison-boundary",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 14:29Z (\"Yes, with spherical floor, open PR\"): every variant counts the deformation energy as the proved cost, and a nucleus keeps the sphere whenever deforming costs more than it gains. The numbers in the notes below are from before this change; the witness holds the current ones, and lists under `conditions_reported_not_required` the former pass conditions that are now only reported." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-float64 eight-arm comparison witness (`computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json`, `0` fitted parameters, `selected = none`, pre-registered in `computations/nuclear/PREREGISTRATION_shared_alpha_octupole_and_gm_spin_qbeta.md`) for bean `qou-w8a1`: verifies shared-(A-4) peel + equilibrium virial sign + 2x2 parity-projected Y30 octupole + polar-FCC Y40 hexadecapole lowering 6-emitter derived-Q_alpha prolate+BCS WKB median |dex| from `2.083 dex` to `0.6921 dex` on double-Yukawa (`1,051`-emitter `Q_alpha` median `25.42% -> 22.71%`, `222Rn = 5.789 MeV`, `226Ra = 5.042 MeV`, `238U = 4.323 MeV`, `208Pb = -0.306 MeV < 0`) and lowering `1,051`-emitter `Q_alpha` median to `18.77%` (`17.04%` on `A >= 150`, `2,542`-nuclide binding median `0.5611%`, `208Pb = -0.0741 MeV < 0`) on single-Yukawa; falsifies `k_skew = 0` (`210Po = 2.939 MeV`, `5.211 dex`) and sub-centroid GM attenuation (`10.28%`, `ee - oo` gap `4.575%`); improves `1,009`-transition composite `Q_{beta^-}` median to `9.727%` (`1,002 / 1,009` exothermic, `ee - oo` gap `3.150%`) under signed Landé--Nordheim Heisenberg spin projection; and upgrades the 6 canonical beta-emitter endpoints from `88.47%` (1D transfer matrix) to `42.82%` (`6 / 6` exothermic, `137Cs = -7.25%`, Behrens--Bühring median `0.2932 dex` at `Q_exp` and `1.067 dex` at `Q_{3D}`).",
    },
  ],
});
