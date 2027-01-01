import { remark } from "../../schema/builders";

export default remark({
  label: "rem:huygens-q-geodesic-caustic-and-belt-folding",
  interprets: "prop:huygens-q-geodesic-caustic-and-belt-folding",
  title:
    "Physical mechanism: Huygens $q$-geodesics, focal cellular nucleation, and tetrahedral belt roofs in heavy $\\alpha$-decay",
  uses: [
    "prop:huygens-q-geodesic-caustic-and-belt-folding",
    "meqou-foundations:def:categorical-reeb",
    "meqou-foundations:def:categorical-q-reeb-flow",
    "meqou-foundations:prop:jet-prolongation",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge",
  ],
  cites: [
    "huygens1690",
    "arnold-gusein-zade-varchenko1988",
    "regge1961",
    "mayer1949",
    "gamow1928",
    "arnold-gusein-zade-varchenko1985",
  ],
  tags: [
    "huygens-principle",
    "q-geodesic",
    "focal-caustic",
    "regge-calculus",
    "magic-numbers",
    "alpha-decay",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-01",
      body:
        "Expository companion to prop:huygens-q-geodesic-caustic-and-belt-folding addressing the owner questions of 2026-12-01: (1) why Huygens kite tails follow q-geodesics in q-spacetime and blow up into cellular diamonds at the focal caustic p_0; (2) why two-tetrahedron single-hinge folds generate smooth harmonic-oscillator glue [2, 8, 20, 40, 70, 112] whereas 5-vs-6 tetrahedral Regge buckling and closed 2(K+1) torus-knot belts (T_{3,4}, T_{2,9}, T_{3,5}) generate the (28, 50, 82, 126) magic roofs governing heavy alpha-decay Q_alpha jumps.",
    },
  ],
});
