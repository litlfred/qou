import { definition } from "../../schema/builders";

export default definition({
  label: "def:co-group-object",
  title: "Definition 4.1.7 (Co-group objects)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsInfinitesimal", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: co-group objects are not restated; the ref is to the infinitesimal condition of 4.1.7.2. A co-group object in commutative $k$-algebras is a commutative Hopf algebra (Mathlib `HopfAlgebra`)." },
  ],
  tags: ["co-group-object", "hopf-algebra"],
  uses: ["def:group-object", "def:infinitesimal"],
  cites: ["leitner2005"],
});
