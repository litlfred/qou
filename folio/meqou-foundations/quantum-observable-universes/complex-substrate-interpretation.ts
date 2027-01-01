import { remark } from "../../schema/builders";

export default remark({
  label: "rem:complex-aether-interpretation",
  renamedFrom: ["rem:complex-substrate-interpretation"],
  title: "Complex aether deformation parameter and positivity of the trace",
  interprets: "def:aether-parameter",
  uses: [
    "thm:comodule-universe",
    "ex:aether-parameter-su2",
    "rem:q-laplacian-interpretation",
    "def:quantum-observable-universe",
    "thm:universe-with-given-loop-value",
    "prop:positive-trace-real-parameter",
  ],
  tags: ["complex-q", "observability", "chirality", "interpretation"],
  cites: ["lusztig1993"],
});
