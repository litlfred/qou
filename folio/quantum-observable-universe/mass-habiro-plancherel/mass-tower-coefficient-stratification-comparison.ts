import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-tower-coefficient-stratification-comparison",
  interprets: "conj:mass-tower-coefficient-stratification",
  title: "Comparison of the stratified mass coefficients with measurement",
  uses: ["conj:mass-tower-coefficient-stratification"],
});
