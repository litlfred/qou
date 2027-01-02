import { definition } from "../../schema/builders";

export default definition({
  label: "def:lipkin-nogami-shared-core-qbeta-qalpha",
  renamedFrom: ["conj:lipkin-nogami-shared-core-qbeta-qalpha"],
  title:
    "The model's choice of Strutinsky-smoothed Lipkin--Nogami number projection on the $(1, C_K(q_0), \\tfrac{11}{500})$ Mayer--Jensen spectrum, Hartree--TFSD atomic rearrangement, and Pauli particle-core plus particle-hole symmetric pair blocking",
  lean: {
    ref: "qou:QOU.Nuclear.LipkinNogamiIsobaricAndAlphaDifference.LipkinNogamiIsobaricAndAlphaClass",
  },
  uses: [
    "thm:lipkin-nogami-shared-core-qbeta-qalpha",
    "prop:framing-spin-orbit-belt-scale",
    "thm:nilsson-deformed-shell-and-oddodd-pairing",
    "prop:cottingham-np-split",
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
    "meqou-foundations:prop:hexadecapole-axisymmetric-jet-shape-factors",
  ],
  cites: [
    "bardeen-cooper-schrieffer1957",
    "bohr-mottelson-pines1958",
    "nilsson1955",
    "strutinsky1967",
    "mayer1955",
    "thomas1927-tf",
    "roberts1968",
    "scott1952",
    "schwinger1981",
    "lipkin1960", "nogami1964", "pradhan-nogami-law1973"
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
    "fitted-input",
    "lipkin-nogami",
    "pairing",
    "pauli-blocking",
    "hartree-tfsd",
    "beta-decay",
    "alpha-decay",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Item 3 added with the switch of the production calculation to the proved deformation cost (owner card taps 2027-01-02 11:49Z, \"Switch, and open the PR\", and 12:10Z, \"Yes, both, in the same PR\"). Before, the calculation added half of each term to the binding." },
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), under the one-rule relabelling of the same day: the block fixes a choice of the model, so it is a definition. The Lean class is kept as the formal statement of the choice. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`LipkinNogamiIsobaricAndAlphaClass` in `QOU/Nuclear/LipkinNogamiIsobaricAndAlphaDifference.lean`, `0` global instances, constructive integer consistency witness `trivialModelLipkinNogamiIsobaricAndAlpha`) for assignment `w9a1`, separating the proved Stage-T2 BCS number-variance positivity, single-shell Racah--Lipkin--Nogami exactness, sub-critical pairing stabilization, species-resolved four-parity differences, shared-core quadratic shape-relaxation identities, and Pauli core-blocking sign laws of `thm:lipkin-nogami-shared-core-qbeta-qalpha` from the physical CAL-1/2/3 scale identifications evaluated in `rem:lipkin-nogami-shared-core-qbeta-qalpha-comparison`.",
    },
  ],
});
