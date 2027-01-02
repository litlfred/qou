import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lipkin-nogami-shared-core-qbeta-qalpha-comparison",
  title:
    "Proton-anchored zero-parameter evaluation of Lipkin--Nogami number projection, shared-core isobaric shape relaxation with Hartree--TFSD atomic rearrangement, and Pauli pair-core blocking across $1{,}013$ $Q_{\\beta^-}$ transitions, $1{,}051$ $Q_\\alpha$ emitters, and six trans-lead WKB half-lives",
  interprets: "meqou-standard-model:thm:lipkin-nogami-shared-core-qbeta-qalpha",
  uses: [
    "meqou-standard-model:def:lipkin-nogami-shared-core-qbeta-qalpha",
    "meqou-standard-model:prop:framing-spin-orbit-belt-scale",
    "meqou-standard-model:thm:nilsson-deformed-shell-and-oddodd-pairing",
    "meqou-standard-model:thm:composite-beta-shape-and-benchmark-upgrade",
    "meqou-standard-model:prop:cottingham-np-split",
    "meqou-standard-model:def:decay-energy-scale",
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
    "meqou-foundations:prop:hexadecapole-axisymmetric-jet-shape-factors",
  ],
  cites: [
    "ame2020",
    "nubase2020",
    "codata2022",
    "pdg2024",
    "bardeen-cooper-schrieffer1957",
    "bohr-mottelson-pines1958",
    "gallagher-moszkowski1958",
    "nilsson1955",
    "strutinsky1967",
    "mayer1955",
    "nolen-schiffer1969",
    "davies-nix1976",
    "froman1957",
    "thomas1927-tf",
    "scott1952",
    "schwinger1981",
    "ame2020tables",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py",
    witness:
      "computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "lipkin-nogami",
    "pairing",
    "pauli-blocking",
    "beta-decay",
    "alpha-decay",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-02",
      body: "Owner card taps 2027-01-02 11:49Z (\"Switch, and open the PR\") and 12:10Z (\"Yes, both, in the same PR\"): in all six variants the deformation energy lowers the binding by (5/4 pi) C_2 beta_2^2 + (9/4 pi) C_4 beta_4^2 (`prop:quadrupole-axisymmetric-jet-shape-factors`, `prop:hexadecapole-axisymmetric-jet-shape-factors`); before, half of each term was added. The rule was fixed before the comparison (`computations/probes/deformation_stiffness/PREREGISTRATION.md`, Addendum 2).",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Certified at 85 dps (`WORK_DPS = 95`, `QOU_WITNESS_STRICT_FLOAT64=1`, `fitted_parameters = 0`, `selected = none`) in `computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json` across all `2,548` measured `A >= 2` AME2020 bindings (`0.5561%` median on `Y1`), `1,013` unified / `1,009` canonical composite `Q_{beta^-}` transitions (`9.7035%` / `9.5859%` under LN number projection; `9.6683%` / `9.6272%` combined; scored neutron), `1,051` `Q_alpha` emitters (`18.436%` `Y1`, `16.401%` `A >= 150`; `22.473%` `DN`, `19.790%` `A >= 150`), and `6` trans-lead/actinide Fröman+BCS WKB half-lives (`0.3588 dex` median / `0.6945 dex` mean on `DN`; `1.0035 dex` median on `Y1`).",
    },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner card tap 2027-01-01 19:26Z: the pairing equations are solved at each nucleus's own mass number (`QOU/Nuclear/PairingTableOwnMass.lean`) and, for `A <= 16`, the better-bound of the two proton fillings is taken (`QOU/Nuclear/StrongPlacementMirror.lean`). Every number on this page is read from the witness of that rerun; the 2026-12-09 note above gives older values.",
    },
  ],
});
