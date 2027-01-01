import { remark } from "../../schema/builders";

export default remark({
  label: "rem:stokes-least-action",
  title: "The Stokes theorem and least action",
  interprets: "prop:dirac-action-minimum",
  uses: [
    "prop:dirac-action-minimum",
    "rem:yekutieli-stokes",
    "prop:categorical-self-duality",
    "def:categorical-dirac-operator",
    "def:quantum-observable-universe",
  ],
  cites: ["yekutieli2015"],
  tags: ["stokes", "least-action", "flatness"],
});
