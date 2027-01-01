import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-kashaev-invariants",
  title: "The Kashaev invariants of a torus knot and the volume conjecture for torus knots",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.torus_knot_kashaev",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero", "thm:torus-knot-coloured-jones", "conj:kashaev-volume-conjecture", "meqou-geometry-and-mass:prop:torus-link-simplicial-volume-zero"],
  cites: ["kashaev-tirkkonen2014", "dubois-kashaev2007"],
  proofs: ["prf:torus-knot-kashaev-invariants"],
  tags: ["volume-conjecture", "kashaev", "torus-knot", "partial-theta", "asymptotics", "classical"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Lean (bean qou-tjcj): `torus_knot_kashaev` in `QOU/Transcendental/BraidsAndKnots/TorusKnotKashaev.lean` states the four items, with N = d + 1. Item 1 is `kashaevEnh_openInv`; item 2 is `kashaev_expansion` (`CrewPartialTheta/KashaevGrowth/Expansion.lean`), from `value_eq` (the boundary value), `EvenPeriodic.limit_formula` (the transformation), `EvenPeriodic.tendsto_ray_real_zero` (R_N -> 1) and `dual_value` (the finite sum `flatSum`); items 3 and 4 are `kashaev_growth`. The expansion was also compared numerically with the values of the polynomials for T(2,3), T(3,4), T(2,5), T(4,9) and 50 <= N <= 201.",
    },
  ],
});
