import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-four-ideal-tetrahedra",
  title:
    "Four ideal tetrahedra of shapes $\\theta, \\varepsilon, \\varepsilon, \\theta$ triangulate $\\mathbb{H}^3$ modulo Riley's group of $5_2$",
  lean: {
    ref: "qou:QOU.Archimedean.FiveTwoFourTetrahedra.four_tetrahedra_tile",
    validation: "leanok",
  },
  uses: ["prop:ideal-gluing-presentation", "meqou-foundations:prop:pre-archimedean-five-two-bloch-class"],
  proofs: ["prf:five-two-four-ideal-tetrahedra"],
  cites: ["riley1972"],
  tags: ["five-two-knot", "ideal-tetrahedron", "gluing-equations", "poincare-polyhedron"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "New block (issue #20490, bean qou-ff52): this triangulation was cited on the page of the pre-Archimedean 5_2 class. Lean, no hypothesis left, standard axioms: `QOU/Core/FiveTwoFourTetrahedra.lean` over a commutative ring (`ffGluing`, `edge_equations`, `ffWord`, `ffWord_hol`, `ffFace`, `ffCusp`, `closure_ffWord`) and `QOU/Transcendental/MassTheory/FiveTwoFourTetrahedra/` (`ffShape_im_pos`, `ff_angle_sums`, `D54_conditions`, `four_tetrahedra_tile`); item 4 is `D52_conditions` with the same instance. Poincaré's theorem is the proved instance `idealPoincarePolyhedron`. The gluing was found by a search over the 2–3 moves of `ftGluing`; the search is not part of the proof. Whether it is combinatorially the layered triangulation of the Farey word RL (bean qou-yvyd) is not claimed.",
    },
  ],
});
