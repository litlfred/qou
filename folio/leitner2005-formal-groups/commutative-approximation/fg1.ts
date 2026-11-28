import { definition } from "../../schema/builders";

export default definition({
  label: "def:fg1",
  title: "Definition 6.1.3 (The category FG1)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsOneGeometric", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: the category is not formalised; the ref is to its objects' defining condition." },
  ],
  tags: ["one-geometric", "category"],
  uses: ["def:one-geometric"],
  cites: ["leitner2005"],
});
