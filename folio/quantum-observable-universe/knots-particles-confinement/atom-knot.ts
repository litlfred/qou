import { definition } from "../../schema/builders";

export default definition({
  label: "def:atom-knot",
  defines: ["atom-knot"],
  title: "Atom as a knot via Gröbner normal form",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidKnot.AtomKnot",
    validation: "not_checked",
  },
  uses: ["def:confinement-level"],
  cites: [],
  tags: [
    "atom",
    "knot",
    "groebner-normal-form",
    "block-decomposition",
    "categorical",
  ],
});
