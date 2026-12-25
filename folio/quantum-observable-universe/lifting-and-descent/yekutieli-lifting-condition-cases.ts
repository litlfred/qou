import { remark } from "../../schema/builders";

export default remark({
  label: "rem:yekutieli-lifting-condition-cases",
  title: "The Quantum Lifting Condition holds for central extensions of groups and of gerbes",
  interprets: "def:yekutieli-lifting-condition",
  cites: ["yekutieli2010"],
  uses: ["def:yekutieli-lifting-condition"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:yekutieli-lifting-condition (bean cldt, clarity-defn-tight): the group-level proposition with its proof and the gerbe-level statement, unchanged." },
  ],
});
