import { definition } from "../../schema/builders";

export default definition({
  label: "def:fgl1",
  title: "Definition 6.1.4 (The category FGL1)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsOneGeometric", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: the category is not formalised; the ref is to its objects' defining condition." },
  ],
  tags: ["one-geometric", "category"],
  uses: ["def:fg1"],
  cites: ["leitner2005"],
});
