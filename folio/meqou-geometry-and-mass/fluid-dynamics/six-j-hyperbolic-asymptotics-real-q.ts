import { remark } from "../../schema/builders";

export default remark({
  label: "rem:six-j-hyperbolic-asymptotics-real-q",
  lean: { ref: "qou:QOU.TaylorWoodward.hyperbolic_asymptotics", validation: "leanok" },
  title: "Large-label asymptotics of the quantum $6j$ symbol for real $q$",
  uses: ["meqou-foundations:def:aether-parameter", "prop:quantum-six-j-identities"],
  cites: ["taylor-woodward2005"],
  tags: ["6j-symbols", "hyperbolic-volume", "asymptotics", "scope"],
});
