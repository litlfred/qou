import { definition } from "../../schema/builders";

export default definition({
  label: "def:time-difference",
  title: "The time difference of a process",
  tags: ["category-theory", "braid", "twist", "time"],
  defines: ["time-difference"],
  lean: {
    ref: "qou:MathlibExt.TimeDifference.timeDiff",
    validation: "not_checked",
  },
  uses: ["def:categorical-time", "prop:categorical-time-calculus"],
  cites: [],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Notation from the owner card of 2026-12-29 10:24Z, option verbatim \"d_T, with ∫ab and ∫a d_T b\". The construction needs subtraction of morphisms, so it is not part of def:quantum-universe." },
  ],
});
