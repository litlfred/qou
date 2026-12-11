import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-langlands-dual",
  defines: ["q-langlands-dual"],
  lean: { ref: "qou:QOU.QLanglandsDual", validation: "not_checked" },
  title: "$q$-Langlands dual group",
  uses: [
    "quantum-observable-universe:def:quantum-gauge-group",
    "quantum-observable-universe:def:quantum-su2",
  ],
  tags: ["geometric-langlands", "langlands-dual", "quantum-group"],
});
