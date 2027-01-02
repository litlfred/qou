import { proof } from "../../schema/builders";

export default proof({
  label: "prf:isospin-zero-pairs-exchange-count",
  of: "prop:isospin-zero-pairs-exchange-count",
  title: "Proof: A state with $Z \\le N$ and lowest isospin contains $\\tfrac12 Z(N+1)$ pairs of isospin zero",
  uses: ["prop:isospin-zero-pairs-exchange-count"],
  lean: { ref: "qou:QOU.Nuclear.IsospinExchange.pairDefect_of_lowerOp_eq_zero" },
});
