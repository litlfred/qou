import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chebyshev-degree-genus",
  title: "Proof that Chebyshev degree equals Seifert genus",
  lean: { ref: "qou:QOU.BraidsAndKnots.ChebyshevDegreeGenus.chebyshev_degree_genus_every_item" },
  uses: ["lem:chebyshev-degree-genus"],
});
