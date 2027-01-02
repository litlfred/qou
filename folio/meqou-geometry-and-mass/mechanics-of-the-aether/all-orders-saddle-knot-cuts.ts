import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:all-orders-saddle-knot-cuts",
  renamedFrom: ["thm:all-orders-saddle-and-knot-cut-separation"],
  title: "Three-tier rational saddle growth, amphichiral Galois parity of $4_1$ cumulants, and five-knot cut separation",
  lean: { ref: "qou:QOU.Core.AllOrdersSaddleAndGenericKnotCuts.all_orders_saddle_and_knot_cut_separation", validation: "leanok" },
  proofs: ["prf:all-orders-saddle-knot-cuts"],
  uses: [],
  cites: ["zagier2010", "garoufalidis2018", "bettin-drappeau2019", "lawvere1973", "bugeaud2004"],
  tags: ["lawvere-cuts", "kashaev-invariant", "saddle-point", "asymptotic-expansion", "hyperbolic-volume"],
});
