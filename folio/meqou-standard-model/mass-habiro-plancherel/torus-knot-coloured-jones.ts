import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-coloured-jones",
  title: "The coloured Jones polynomials of the torus knots",
  lean: {
    ref: "qou:QOU.Mass.QuantumSl2.Alg.coloured_jones_torus_knots",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:torus-knot-n-dim-jones", "prop:habiro-trefoil-cyclotomic-expansion", "thm:knot-cyclotomic-expansion"],
  cites: ["rosso-jones1993", "morton1995", "murakami-murakami2001", "habiro2008"],
  proofs: ["prf:torus-knot-coloured-jones"],
  tags: ["coloured-jones", "torus-knot", "trefoil", "rosso-jones", "classical", "knot-invariant", "commutative-ring"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Lean (bean qou-tjcj): `coloured_jones_torus_knots` in `BraidKnotOctonion/TorusKnotColouredJones/TorusKnots.lean` states the three items, with N = d + 1 and the braid `torusBraid n t` on n + 1 strands. `jonesPoly` is the coloured Jones polynomial of `MathlibExt/KashaevJones` (Murakami--Murakami normalisation, value in Z[T, T^-1], T = u). Steps: `DoubleBraiding` (`tau_eq`), `FullTwist` and `BraidFullTwist` (the scalar), `Isotypic` and `WeightTraces` (traces on highest weight vectors), `Rotation` (the count at u = 1), `MathlibExt/FiniteOrderTrace.lean` (the constant a_c, over every commutative ring), `TorusTrace`, `RossoJones` (`jonesPoly_torus`, `jonesPoly_eq_torusJones`), `TwoStrands` (`jonesPoly_two`, `colouredJones_trefoil`).",
    },
  ],
});
