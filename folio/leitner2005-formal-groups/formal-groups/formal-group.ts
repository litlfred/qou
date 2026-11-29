import { definition } from "../../schema/builders";

export default definition({
  label: "def:formal-group",
  title: "Definition 4.1.2 (Formal group)",
  lean: { ref: "qou:QOU.FormalGroups.FormalGroupLaw", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: only the formal group laws are formalised (`QOU.FormalGroups.FormalGroupLaw`); their isomorphism classes, which is what this definition takes a formal group to be, are not. The ref names the objects whose classes these are." },
  ],
  tags: ["formal-group"],
  uses: ["def:formal-group-law"],
  cites: ["leitner2005"],
});
