import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:depth-2-identification-bloch-suslin",
  renamedFrom: ["conj:depth-2-identification-bloch-suslin"],
  title:
    "Dilogarithms modulo products and $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$",
  lean: {
    ref: "qou:QOU.Transcendental.MassTheory.depth_two_identification_bloch_suslin",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:bloch-suslin-depth-two-models", "def:weight-two-dilogarithm-model"],
  cites: ["bloch2000", "suslin1991"],
  tags: [
    "bloch-suslin",
    "k_3-indecomposable",
    "depth-2-identification",
    "keystone-discharge",
    "graded-mikusinski",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-d61q, issue #20628). In the Lean statement the number field is the field of fractions of a commutative domain of characteristic zero that is finite over the integers (`IsNumberOrder`), $r_2$ is `ComplexHoms.pairCount`, and $K_3^{\\mathrm{ind}} \\otimes \\mathbb{Q}$ is `KTheory.RationalKInd K 3`." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link to the formalisation-notes appendix (prop:li11-depth-reduction now links back here): \"; its symbol-level form for $\\mathrm{Li}_{1,1}$ is proved over any commutative ring in [the weight-2 depth reduction of $\\mathrm{Li}_{1,1}$](#prop:li11-depth-reduction)\"" },
  ],
});
