import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "rem:gram-weighted-qvalue",
  renamedFrom: ["prop:gram-weighted-qvalue"],
  title:
    "Gram-weighted $\\mathcal{Q}_q$-value from Frobenius norm of conversion channels",
  tags: [
    "q-value",
    "gram-matrix",
    "frobenius-norm",
    "beta-decay",
    "garside-element",
    "hecke-algebra",
    "adjoint-character",
  ],
  lean: { ref: "qou:QOU.Archimedean.gram_weighted_qvalue",
    validation: "leanok",
  },
  uses: ["def:typed-garside-element", "meqou-geometry-and-mass:prop:frobenius-gram-matrix", "def:transfer-matrix-operator"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/gram-weighted-qvalue-0.svg", blockIndex: 0, hash: "e0796ffcc473" },
    { mime: "image/svg+xml", url: "rendered/gram-weighted-qvalue-1.svg", blockIndex: 1, hash: "40e60ce79281" },
    { mime: "image/svg+xml", url: "rendered/gram-weighted-qvalue-2.svg", blockIndex: 2, hash: "367b6ac8e0a7" },
  ],

});
