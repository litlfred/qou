import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.SystoleTorus.systole_torus_every_item (BraidKnotOctonion/SystoleTorusEveryItem.lean); before, it named casimir only. It covers the two elements of the group with their traces, a model of the quantum torus with independent monomials, the relations, the central element, the relations and the Casimir element of AW(3), the parameters of the spherical family, the irreducible N-dimensional representation and the Chebyshev values for every odd N, and the shears. Cited: that the algebra presents the skein algebra of the punctured torus, and that the sphere at sigma = 0 is the equatorial Podles sphere. Axioms propext, Classical.choice, Quot.sound at most. Issue #21381." },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Owner card tap 2026-12-07 17:59Z (\"PR + paper remark\"). Computations: `computations/probes/bring_surface_braids/`, `bring_q_geodesics/`, `bring_podles_parameter/`, `bring_skein_rep/`. The relations, the Casimir and the boundary centrality are Lean; the AW(3) match and the root-of-unity representation are exact computations; sigma = 0 as the equatorial Podles sphere is cited.",
    },
    { kind: "note", date: "2026-12-09", body: "(Superseded 2026-12-28.) Relocated from the block prose by the one-voice drain (qou-6dtd): Status: the relations, the central element and Fricke's identity for Bring are proved in Lean; the $AW(3)$ match and the root-of-unity representation are exact computations; that $\\sigma = 0$ gives the equatorial Podles sphere is cited and not checked here." },
  ],
  label: "rem:bring-systole-torus-skein",
  title: "The skein algebra of Bring's systole torus",
  lean: { ref: "qou:QOU.SystoleTorus.systole_torus_every_item", validation: "not_checked" },
  tags: ["brings-surface", "quantum-teichmuller", "skein-algebra", "podles-sphere", "askey-wilson"],
  uses: ["meqou-foundations:def:brings-surface"],
  cites: [
    "chekhov-fock1999",
    "bonahon-wong2011",
    "bullock-przytycki2000",
    "koornwinder2007aw3",
    "koornwinder1993",
    "podles1987",
    "bonahon-wong2016",
  ],
});
