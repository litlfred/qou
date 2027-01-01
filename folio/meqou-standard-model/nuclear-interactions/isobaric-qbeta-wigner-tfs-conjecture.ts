import { definition } from "../../schema/builders";

export default definition({
  label: "def:isobaric-qbeta-wigner-tfs",
  renamedFrom: ["conj:isobaric-qbeta-wigner-tfs"],
  title:
    "The model's choice of the inelastic Cottingham free-neutron endpoint, categorical Hartree--Thomas--Fermi--Scott atomic rearrangement scale, and shared-$A$ Hellmann--Feynman Nilsson--Wigner isobaric operator",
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
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), under the one-rule relabelling of the same day: the block fixes a choice of the model, so it is a definition. The Lean class is kept as the formal statement of the choice. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`IsobaricQBetaWignerTFSClass` in `QOU/Nuclear/IsobaricPerturbationWignerAndAtomicRearrangement.lean`, `0` global instances, constructive integer consistency witness `trivialModelIsobaricQBetaWignerTFS`) for bean `qou-w7a5`, separating the proved Stage-T2 algebraic theorems of `thm:isobaric-perturbation-wigner-and-atomic-rearrangement` from the physical Cottingham free-neutron endpoint, categorical Hartree--Thomas--Fermi--Scott atomic rearrangement scale, and shared-A Hellmann--Feynman Nilsson--Wigner--single-Yukawa isobaric operator evaluated in `rem:isobaric-perturbation-wigner-and-atomic-rearrangement-comparison`.",
    },
  ],
});
