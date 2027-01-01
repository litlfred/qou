import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:genus-filtration-ideal",
  label: "rem:genus-filtration-interpretation",
  title: "Formal coordinates and the $d_q^2$ curvature at genus level $g+1$",
  tags: [
    "genus",
    "obstruction",
    "yekutieli",
    "formal-coordinates",
    "dq-squared",
    "brings-surface",
  ],
  uses: ["prop:genus-filtration-ideal", "lem:hecke-genus-curvature", "meqou-foundations:prop:categorical-dq-squared-curvature"],
  cites: ["yekutieli2010"],
});
