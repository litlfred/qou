import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:courant-two-nodal-domains",
  title: "Courant's nodal domain theorem for the first eigenvalue",
  uses: [],
  cites: ["courant-hilbert1953", "cheng1976"],
  provedIn: {
    cite: "courant-hilbert1953",
    locator:
      "Courant's nodal domain theorem (in the chapter on eigenvalue problems, on the nodes of eigenfunctions). For closed Riemannian manifolds it is the statement used in Fortier Bourque and Petri, arXiv:2302.02540v3, proof of Lemma 9.2, and in Cheng 1976",
  },
  tracking: ["qou-eezr"],
  tags: ["spectral-geometry", "laplacian", "nodal-domains"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Cited, not proved here. The Lean statement for closed hyperbolic surfaces is `QOU.BringsSurface.TriangleSurface.CourantTwoDomains`; it is an explicit hypothesis of the theorems that use it. The bibliographic data of the two sources come from the bibliographies of arXiv:2302.02540v3 and arXiv:2008.00677 and from EuDML; the section numbers were not checked against the books. Bean qou-eezr tracks a Lean proof.",
    },
  ],
});
