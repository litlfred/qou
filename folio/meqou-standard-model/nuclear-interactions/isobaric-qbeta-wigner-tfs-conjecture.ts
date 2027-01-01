import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:isobaric-qbeta-wigner-tfs",
  title:
    "Conditional identification of the inelastic Cottingham free-neutron endpoint, categorical Hartree--Thomas--Fermi--Scott atomic rearrangement scale, and shared-$A$ Hellmann--Feynman Nilsson--Wigner isobaric operator",
  lean: {
    ref: "qou:QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement.IsobaricQBetaWignerTFSClass",
  },
  tracking: ["qou-w7a5"],
  uses: [
    "thm:isobaric-perturbation-wigner-and-atomic-rearrangement",
    "thm:nilsson-deformed-shell-and-oddodd-pairing",
    "prop:cottingham-np-split",
    "prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
    "prop:simplicial-jm4-topological-regime-boundary",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "cottingham1963",
    "walker-loud-carlson-miller2012",
    "wigner1937",
    "nilsson1955",
    "bohr-wheeler1939",
    "thomas1927-tf",
    "roberts1968",
    "scott1952",
  ],
  tags: [
    "beta-decay",
    "cottingham-formula",
    "thomas-fermi",
    "wigner-su4",
    "nilsson-model",
    "isobaric-perturbation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`IsobaricQBetaWignerTFSClass` in `QOU/Nuclear/IsobaricPerturbationWignerAndAtomicRearrangement.lean`, `0` global instances, constructive integer consistency witness `trivialModelIsobaricQBetaWignerTFS`) for bean `qou-w7a5`, separating the proved Stage-T2 algebraic theorems of `thm:isobaric-perturbation-wigner-and-atomic-rearrangement` from the physical Cottingham free-neutron endpoint, categorical Hartree--Thomas--Fermi--Scott atomic rearrangement scale, and shared-A Hellmann--Feynman Nilsson--Wigner--single-Yukawa isobaric operator evaluated in `rem:isobaric-perturbation-wigner-and-atomic-rearrangement-comparison`.",
    },
  ],
});
