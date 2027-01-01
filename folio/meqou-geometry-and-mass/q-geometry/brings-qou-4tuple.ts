import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:brings-surface",
  label: "rem:brings-qou-4tuple",
  title: "QOU data for Bring's surface",
  uses: [
    "meqou-foundations:ex:c-quantum-observable-universe",
    "meqou-foundations:def:brings-surface",
    "meqou-foundations:def:so3-generators",
  ],
  cites: ["blair2010", "dragomir-tomassini2006"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Lagrange resolvents](#rem:lagrange-resolvents)) (link retargeted to the earlier block that defines the transform)" },
  ],
});
