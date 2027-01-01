import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:all-orders-saddle-knot-cuts",
  title: "Three-tier rational saddle growth, amphichiral Galois parity of $4_1$ cumulants, and five-knot cut separation",
  lean: { ref: "qou:QOU.Core.AllOrdersSaddleAndGenericKnotCuts.all_orders_saddle_and_knot_cut_separation" },
  uses: [],
  cites: ["zagier2010", "garoufalidis2018", "bettin-drappeau2019", "lawvere1973", "bugeaud2004"],
  tags: ["lawvere-cuts", "kashaev-invariant", "saddle-point", "asymptotic-expansion", "hyperbolic-volume"],
});
