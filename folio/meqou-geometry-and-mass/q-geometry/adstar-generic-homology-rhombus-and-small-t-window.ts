import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:adstar-generic-homology-rhombus-and-small-t-window",
  title:
    "Closed-walk homology, unitary axis-pair and planar rhombus bounds on $A_d^*$, and the Faà di Bruno small-$t$ analytic window",
  lean: {
    ref: "qou:QOU.StandardModel.AdStarGenericAndSmallTWindowBridge.adstar_generic_homology_rhombus_and_small_t_window_package",
  },
  uses: ["meqou-foundations:def:aether-parameter"],
  cites: [],
  proofs: ["prf:adstar-generic-homology-rhombus-and-small-t-window"],
  tags: [
    "simplicial-lattice",
    "closed-walks",
    "rhombus-eigenvalue",
    "faa-di-bruno",
    "ordered-ring",
    "q-geometry",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over any strictly linearly ordered commutative ring `R` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` binders) in `QOU/StandardModel/AdStarGenericAndSmallTWindowBridge.lean` (`adstar_generic_homology_rhombus_and_small_t_window_package`). Kept strictly particle-free in Volume IB (`q-geometry`); numerical $d = 2..6$ benchmarks and $L = 4$ $A_4^*$ small-$t$ evaluations live in Volume III (`rem:adstar-generic-homology-rhombus-and-small-t-window-comparison`).",
    },
  ],
});
