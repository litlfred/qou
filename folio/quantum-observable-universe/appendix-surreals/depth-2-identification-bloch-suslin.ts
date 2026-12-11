import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:depth-2-identification-bloch-suslin",
  renamedFrom: ["prop:depth-2-identification-bloch-suslin"],
  tracking: ["qou-d61q", "qou-c6tz"],
  title:
    "Depth-2 identification of $G^{(2)}(\\mathcal{H}_q)$ with $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$ via Bloch--Suslin",
  uses: ["prop:borel-partial-resolution"],
  cites: ["bloch2000", "suslin1991", "gangl2016-weight4"],
  tags: [
    "bloch-suslin",
    "k_3-indecomposable",
    "depth-2-identification",
    "keystone-discharge",
    "graded-mikusinski",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding projected a map and its inverse supplied as fields of a context class over free types, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-c6tz. Its argument block prf:depth-2-identification-bloch-suslin went to fsh-guts with it (retired-blocks/appendix-surreals/2026-12-11-empty-lean/)." },
    { kind: "status", date: "2026-12-08", body: "Demoted from prop: to conj: (owner card 2026-12-08, 'Fix all 16 in one math PR'). Steps 1 and 2 of the argument are the theorems of Bloch and Suslin (with Borel's regulator theorem); Step 3, the archimedean image of $\\mathrm{Li}_2^q$ and the generation of the depth-2 piece by the $\\mathrm{Li}_2^q(z)$, is this paper's step and is not proved. The Lean ref projects two fields of the uninstantiated class Depth2IdentificationContext. Tracking: qou-d61q." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration depth_2_identification proves only that a map and an inverse supplied by the context structure Depth2IdentificationContext are mutually inverse, by projecting the structure's fields; the identification of the depth-2 quotient with $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$ via the Bloch group and Suslin's isomorphism is not formalised." },
  ],
});
