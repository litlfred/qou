import { remark } from "../../schema/builders";

export default remark({
  label: "rem:yekutieli-lifting-condition-cases",
  title: "The Quantum Lifting Condition holds for central extensions of groups and of gerbes",
  interprets: "def:yekutieli-lifting-condition",
  lean: { ref: "qou:CentralExtension.tower_lifting_every_item" },
  cites: ["yekutieli2010"],
  uses: ["def:yekutieli-lifting-condition"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elwz. Lean: MathlibExt/CentralExtensionTowerLift.lean, the proposition on groups, for arbitrary central extensions. The gerbe case is prop:yekutieli-lifting, with its own Lean theorem." },
    { kind: "status", date: "2026-12-25", body: "Split from def:yekutieli-lifting-condition (bean cldt, clarity-defn-tight): the group-level proposition with its proof and the gerbe-level statement, unchanged." },
  ],
});
