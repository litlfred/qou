import { remark } from "../../schema/builders";

export default remark({
  label: "rem:demand-stability-beta-scaling",
  interprets: "prop:demand-stability",
  title: "Beta decay, inductive scaling and the nuclide grid",
  uses: ["prop:demand-stability", "prop:neutron-qvalue-symbolic"],
  cites: ["ame2020"],
  tags: ["beta-decay", "demand", "transfer-matrix", "multiprecision"],
});
