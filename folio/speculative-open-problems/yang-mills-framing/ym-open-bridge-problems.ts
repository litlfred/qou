import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ym-open-bridge-problems",
  title: "Open problems separating local $q(x) > 1$ quantum-pressure gaps from continuum Yang--Mills",
  interprets: "conj:yang-mills-mass-gap",
  uses: [
    "conj:yang-mills-mass-gap",
    "rem:ym-coamenability-and-continuum-walls",
    "rem:ym-ns-gm-torsion-coupling",
    "rem:yang-mills-surreal-bound",
  ],
  cites: ["jaffe2006"],
  tags: ["yang-mills", "open-problems", "continuum-limit", "rung-3a"],
});
