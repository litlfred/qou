import { definition } from "../../schema/builders";

export default definition({
  label: "def:isotope-knot",
  defines: ["isotope-knot"],
  title: "Isotope as a knot variant of fixed proton block",
  lean: { ref: "qou:QOU.BraidsAndKnots.IsotopeKnot",
    validation: "not_checked",
  },
  uses: [
    "def:atom-knot",
  ],
  cites: [],
  tags: [
    "isotope",
    "knot",
    "proton-block",
    "neutron-block",
    "categorical",
  ],
});
