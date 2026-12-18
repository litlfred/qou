import { remark } from "../../schema/builders";

export default remark({
  label: "rem:global-gluing-twisted-quantization",
  title: "Global gluing and twisted quantization",
  uses: ["prop:global-gluing"],
  cites: ["yekutieli2015-twisted-dq"],
  tags: ["yekutieli", "twisted-quantization", "global-gluing"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Moved here from item 2 of prop:global-gluing (owner standing rule 2026-12-11, rule 3: unproved trailing claim to a remark). Yekutieli's twisted quantization theorem is proved for smooth algebraic varieties, so it does not by itself apply in the smooth setting of the proposition." },
  ],
});
