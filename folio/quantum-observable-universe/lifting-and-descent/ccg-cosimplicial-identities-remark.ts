import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:ccg-cosimplicial-identities",
  label: "rem:ccg-cosimplicial-identities-remark",
  title: "Reduction of the cosimplicial identities to disjoint-support commutation",
  uses: ["def:ccg-cosimplicial-identities", "lem:descent"],
});
