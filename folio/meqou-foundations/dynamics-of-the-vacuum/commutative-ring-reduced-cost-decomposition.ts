import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:commutative-ring-reduced-cost-decomposition",
  title: "Reduced-cost decomposition over any commutative ring",
  lean: {
    ref: "qou:QOU.MathlibInfra.ConfinementLayerTower.reduced_cost_decomposition",
    validation: "not_checked",
  },
  uses: [],
  cites: ["buchberger2006", "graver1975", "dantzig-wolfe1960"],
  tags: ["confinement-tower", "toric-groebner", "reduced-cost", "ring-first"],
});
