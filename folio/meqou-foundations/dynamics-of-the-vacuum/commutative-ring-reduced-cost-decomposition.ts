import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:commutative-ring-reduced-cost-decomposition",
  title: "Reduced-cost decomposition over any commutative ring",
  lean: {
    ref: "qou:QOU.MathlibInfra.ConfinementLayerTower.reduced_cost_decomposition",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:commutative-ring-reduced-cost-decomposition"],
  cites: ["buchberger2006", "graver1975", "dantzig-wolfe1960"],
  tags: ["confinement-tower", "toric-groebner", "reduced-cost", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Mathematical reduced-cost identity extracted from Annex F (`alg:confinement-tower-chamber-gs`) with its complete proof (`prf:commutative-ring-reduced-cost-decomposition`); `theorem` kind is justified by the explicit proof and Lean declaration `QOU.MathlibInfra.ConfinementLayerTower.reduced_cost_decomposition` (`validation: \"not_checked\"` preserved from source). The Annex F block remains an `algorithm` specifying the five-layer computational procedure and cites this theorem without duplicating `lean.ref`.",
    },
  ],
});
