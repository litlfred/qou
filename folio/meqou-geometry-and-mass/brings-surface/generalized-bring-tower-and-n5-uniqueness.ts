import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generalized-bring-tower-and-n5-uniqueness",
  title:
    "Generalized $S_N$ Bring power-sum adjunction-genus tower, minimal-hyperbolic $N = 5$ uniqueness, Bring--Jerrard double-root elimination identity, and universal Hurwitz ceiling",
  lean: {
    ref: "qou:QOU.BringsSurface.GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge.generalized_bring_tower_n5_uniqueness_and_hurwitz_package",
  },
  uses: [
    "thm:descartes",
    "meqou-foundations:def:brings-surface",
    "meqou-foundations:lem:riemann-hurwitz",
  ],
  cites: [
    "bring1786",
    "klein1884ikosaeder",
    "hurwitz1892",
    "hartshorne-1977",
    "edge1978",
  ],
  proofs: ["prf:generalized-bring-tower-and-n5-uniqueness"],
  tags: [
    "brings-surface",
    "algebraic-geometry",
    "hurwitz-bound",
    "bring-jerrard",
    "curve-tower",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any commutative ring `R` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` or `Matrix` binders) in `QOU/BringsSurface/GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge.lean` (`generalized_bring_tower_n5_uniqueness_and_hurwitz_package`). Kept strictly particle-free in Volume IB (`brings-surface`); 85-dps Hurwitz symmetry-density, hyperbolic-area, and channel-architecture comparisons live in Volume III (`rem:generalized-bring-tower-and-n5-uniqueness-comparison`).",
    },
  ],
});
