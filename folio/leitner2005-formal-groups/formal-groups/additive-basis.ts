import { definition } from "../../schema/builders";

export default definition({
  label: "def:additive-basis",
  title: "Definition 4.2.9 (Additive basis, total degree)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.totalDegree", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `totalDegree I` is $\\sum_i I_i$ for a finitely supported multi-index; the additive basis itself is the basis of `QOU.FormalGroups.Dist` given by `Finsupp.single I 1`." },
  ],
  tags: ["additive-basis", "total-degree"],
  uses: ["rem:additive-basis-of-dist"],
  cites: ["leitner2005"],
});
