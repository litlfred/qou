import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:permutohedral-anstar-covering-kissing-and-voronoi",
  title:
    "Permutohedral $A_n^*$ covering-to-packing ratio, deep-hole sum of squares, $A_4^*$ covering advantage over $D_4$, and kissing-number inequalities across $n = 1 \\dots 8$",
  lean: {
    ref: "qou:QOU.Geometry.GeneralTowerPermutohedralAnStarCoveringKissingAndVoronoiBridge.permutohedral_anstar_covering_kissing_and_voronoi_package",
    validation: "leanok",
  },
  uses: [
    "thm:adstar-generic-homology-rhombus-and-small-t-window",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "conway-sloane1991",
    "conway-sloane1997",
    "conway-torquato2006-tetrahedra",
  ],
  proofs: ["prf:permutohedral-anstar-covering-kissing-and-voronoi"],
  tags: [
    "permutohedron",
    "voronoi",
    "sphere-covering",
    "kissing-number",
    "a4-star",
    "q-geometry",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strict linearly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/Geometry/GeneralTowerPermutohedralAnStarCoveringKissingAndVoronoiBridge.lean` (`permutohedral_anstar_covering_kissing_and_voronoi_package`). Kept strictly particle-free in Volume IB (`q-geometry`); the 90-dps dual-engine numerical audit and $n = 1..8$ covering-versus-packing comparison live in Volume IV (`rem:permutohedral-anstar-covering-kissing-and-voronoi-comparison`).",
    },
  ],
});
