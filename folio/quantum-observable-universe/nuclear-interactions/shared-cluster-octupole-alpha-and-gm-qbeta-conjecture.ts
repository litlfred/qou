import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:shared-cluster-octupole-alpha-and-gm-qbeta",
  title:
    "Conditional identification of the $2 \\times 2$ parity-doublet $Y_{30}$ octupole coupling, polar-$\\Lambda_{\\mathrm{FCC}}$ $Y_{40}$ hexadecapole compliance stiffness, and signed Land\\'e--Nordheim Gallagher--Moszkowski spin-exchange scale",
  lean: {
    ref: "qou:QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta.SharedClusterOctupoleAlphaAndSpinProjectedBetaClass",
  },
  uses: [
    "thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
    "conj:isobaric-qbeta-wigner-tfs",
    "thm:composite-beta-shape-and-benchmark-upgrade",
  ],
  cites: [
    "bohr-wheeler1939",
    "mayer1949",
    "nilsson1955",
    "gallagher-moszkowski1958",
    "behrens-buhring1971",
    "moller1995",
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
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`SharedClusterOctupoleAlphaAndSpinProjectedBetaClass` in `QOU/Nuclear/SharedClusterOctupoleAlphaAndSpinProjectedBeta.lean`, `0` global instances, constructive integer consistency witness `trivialModelSharedClusterOctupoleAlphaAndSpinProjectedBeta`) for bean `qou-w8a1`, separating the proved Stage-T2 ring and ordered-ring theorems of `thm:shared-cluster-octupole-alpha-and-spin-projected-beta` from the physical parity-doublet octupole scale, polar-FCC hexadecapole compliance scale, signed Landé--Nordheim Gallagher--Moszkowski spin-exchange coupling, and Behrens--Bühring three-dimensional benchmark half-lives evaluated in `rem:shared-cluster-octupole-alpha-and-spin-projected-beta-comparison`.",
    },
  ],
});
