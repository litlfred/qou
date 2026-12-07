import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:neutron-prediction-comparison",
  label: "rem:neutron-prediction-comparison-interpretation",
  title: "Shell-structure reading of the neutron-prediction residuals",
  tags: [
    "stability-cubic",
    "neutron-number",
    "beta-stability",
    "shell-structure",
    "interpretation",
  ],
  uses: ["rem:neutron-prediction-comparison"],
});
