import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transseries-instanton-dominance",
  title: "Beyond-all-orders dominance of exponential terms over perturbative monomials in depth-one transseries",
  lean: { ref: "qou:QOU.Observations.TransseriesDepthOne.abs_instanton_lt" },
  uses: [],
  cites: ["ecalle1981", "costin2020"],
  tags: ["resurgence", "transseries", "hahn-series", "ordered-group"],
});
