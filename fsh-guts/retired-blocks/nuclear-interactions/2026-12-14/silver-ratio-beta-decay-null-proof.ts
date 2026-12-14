import { proof } from "../../schema/builders";

export default proof({
  label: "prf:silver-ratio-beta-decay-null",
  title: "Proof that the net difference vanishes exactly at $q = 1$ and the silver mean",
  uses: ["prop:silver-ratio-beta-decay-null", "prop:neutron-qvalue-symbolic"],
});
