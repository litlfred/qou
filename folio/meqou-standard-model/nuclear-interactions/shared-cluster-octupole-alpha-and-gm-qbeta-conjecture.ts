import { definition } from "../../schema/builders";

export default definition({
  label: "def:shared-cluster-octupole-alpha-and-gm-qbeta",
  renamedFrom: ["conj:shared-cluster-octupole-alpha-and-gm-qbeta"],
  title:
    "The model's choice of the $2 \\times 2$ parity-doublet $Y_{30}$ octupole coupling, polar-$\\Lambda_{\\mathrm{FCC}}$ $Y_{40}$ hexadecapole compliance stiffness, and signed Land\\'e--Nordheim Gallagher--Moszkowski spin-exchange scale",
  lean: {
    ref: "qou:QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta.SharedClusterOctupoleAlphaAndSpinProjectedBetaClass",
  },
  uses: [
    "thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
    "def:isobaric-qbeta-wigner-tfs",
    "thm:composite-beta-shape-and-benchmark-upgrade",
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
    "meqou-foundations:prop:hexadecapole-axisymmetric-jet-shape-factors",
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
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 14:29Z (\"Yes, with spherical floor, open PR\"): the deformation term is the proved cost (2L+1)/(4 pi) C_L beta_L^2 for L = 2, 4, in place of the gain (2L+1)/(8 pi) C_L beta_L^2, with the sphere kept when deforming costs more than it gains." },
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), under the one-rule relabelling of the same day: the block fixes a choice of the model, so it is a definition. The Lean class is kept as the formal statement of the choice. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`SharedClusterOctupoleAlphaAndSpinProjectedBetaClass` in `QOU/Nuclear/SharedClusterOctupoleAlphaAndSpinProjectedBeta.lean`, `0` global instances, constructive integer consistency witness `trivialModelSharedClusterOctupoleAlphaAndSpinProjectedBeta`) for bean `qou-w8a1`, separating the proved Stage-T2 ring and ordered-ring theorems of `thm:shared-cluster-octupole-alpha-and-spin-projected-beta` from the physical parity-doublet octupole scale, polar-FCC hexadecapole compliance scale, signed Landé--Nordheim Gallagher--Moszkowski spin-exchange coupling, and Behrens--Bühring three-dimensional benchmark half-lives evaluated in `rem:shared-cluster-octupole-alpha-and-spin-projected-beta-comparison`.",
    },
  ],
});
