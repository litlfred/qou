import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:split-hecke-plancherel-weights",
  label: "rem:plancherel-weight-boundedness-interpretation",
  title: "The q-deformed weight $\\widetilde{w}_\\lambda$, and significance for mass-tower computations",
  uses: [
    "meqou-foundations:prop:split-hecke-plancherel-weights",
  ],
});
