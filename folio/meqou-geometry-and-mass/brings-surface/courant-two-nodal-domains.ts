import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:courant-two-nodal-domains",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.courant_two_nodal_domains_of_strict_third_domain_gap",
    validation: "leanok",
  },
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
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 variational core (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.courant_two_nodal_domains_of_strict_third_domain_gap`): proves the explicit orthogonal Courant test combination `u = m_2 f_1 - m_1 f_2` satisfies `m_2 m_1 - m_1 m_2 = 0`, `N_u > 0`, and `E_u <= lam_1 N_u`, ruling out a third nodal domain under strict Rayleigh minimality (`0` sorry). Continuum PDE unique continuation remains honestly cited via `provedIn` (`courant-hilbert1953`)." },
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Cited, not proved here. The Lean statement for closed hyperbolic surfaces is `QOU.BringsSurface.TriangleSurface.CourantTwoDomains`; it is an explicit hypothesis of the theorems that use it. The bibliographic data of the two sources come from the bibliographies of arXiv:2302.02540v3 and arXiv:2008.00677 and from EuDML; the section numbers were not checked against the books. Bean qou-eezr tracks a Lean proof.",
    },
  ],
});
