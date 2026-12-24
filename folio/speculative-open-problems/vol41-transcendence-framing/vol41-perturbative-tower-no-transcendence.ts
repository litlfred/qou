import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vol41-perturbative-tower-no-transcendence",
  title: "The loop expansion adds no transcendence beyond the leading complex volume",
  cites: ["dimofte-garoufalidis-2013", "garoufalidis-yoon-2024"],
  uses: ["rem:vol41-weight-two-requirements", "quantum-observable-universe:prop:two-bridge-one-loop-torsion"],
  tags: ["transcendence", "volume-conjecture", "loop-expansion", "trace-field"],
});
