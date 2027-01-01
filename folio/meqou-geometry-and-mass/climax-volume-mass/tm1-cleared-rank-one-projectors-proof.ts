import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tm1-cleared-rank-one-projectors",
  title: "Proof of the cleared rank-one $\\mathrm{TM}_1$ projector identities",
  of: "prop:tm1-cleared-rank-one-projectors",
  uses: ["prop:tm1-cleared-rank-one-projectors"],
});
