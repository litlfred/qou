import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-vacuum-monoid",
  title: "Vacuum monoid and vacuum ring",
  tags: ["glossary", "category-theory", "monoidal"],
  uses: ["rem:glossary-monoidal-category"],
  defines: ["vacuum-monoid", "vacuum-ring"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10: \"\"vacuum ring\" / \"vacuum monoid\" (Recommended)\". **Mathlib reference.** `CategoryTheory.End (𝟙_ C)`; commutative monoid instance `MathlibExt.endUnitCommMonoid`, commutative ring instance `MathlibExt.endUnitCommRing` (preadditive). Not $E_0$, which is the hadronic energy scale." },
  ],
});
