import { definition } from "../../schema/builders";

export default definition({
  label: "def:descent-involution",
  defines: ["descent-involution"],
  examples: ["ex:descent-involution-su2"],
  lean: { ref: "qou:QOU.DescentInvolution", validation: "not_checked" },
  title: "Descent projection",
  tags: ["descent", "involution", "idempotent"],
  uses: ["lem:descent"],
});
