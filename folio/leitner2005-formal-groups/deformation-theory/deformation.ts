import { definition } from "../../schema/builders";

export default definition({
  label: "def:deformation",
  title: "Definition 2.1.1 (Deformations)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.Deformation", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `Leitner2005.Thesis.Deformation A n` records the maps $\\star_i$ as $k$-bilinear maps on $A$ with $\\star_0 = \\cdot$, associativity of $\\star_\\lambda$ coefficientwise modulo $\\lambda^{n+1}$, and $1$ as the unit; `Equivalent` is 2.1.1.4 and `IsTrivial` is 2.1.1.5. Taking the unit of $\\star_\\lambda$ to be $1$ is a choice of the formalisation; the thesis says only \"unital\"." },
  ],
  tags: ["deformation", "formal-deformation"],
  uses: [],
  cites: ["leitner2005"],
});
