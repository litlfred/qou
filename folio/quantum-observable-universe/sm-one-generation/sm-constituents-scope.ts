import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-constituents-scope",
  title: "What the completeness covers",
  tags: ["completeness", "assumptions"],
  uses: ["prop:sm-constituents-complete"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (project chat, 05:06 ET): \"with 'Pull all definitions back to the category' that also lets us show completeness for SM of identified constituents\". Relative to the assumptions table rem:sm-fc-assumptions; the operator-level comparison is prop:qou-flat-d4-operator-exhaustion. Epic qou-x2v3." },
  ],
});
