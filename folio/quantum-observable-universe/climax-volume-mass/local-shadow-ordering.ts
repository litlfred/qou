import { definition } from "../../schema/builders";

export default definition({
  label: "def:local-shadow-ordering",
  defines: ["local-shadow-ordering"],
  title: "Local shadow-price ordering $\\preceq_q$",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidKnot.LocalShadowOrdering",
    validation: "not_checked",
  },
  uses: ["def:unstable-atom", "def:knot-operator-energy"],
  tags: [
    "ordering",
    "shadow-price",
    "open-neighborhood",
    "continuity",
    "phase-boundary",
  ],
});
