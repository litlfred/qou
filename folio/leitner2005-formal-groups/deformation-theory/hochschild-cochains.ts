import { definition } from "../../schema/builders";

export default definition({
  label: "def:hochschild-cochains",
  title: "Definition 2.1.2 (Hochschild cochains)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.HochschildCochain", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `HochschildCochain A n` is the type of $k$-multilinear maps $A^n \\to A$, which is $\\mathrm{Hom}_k(A^{\\otimes n}, A)$; `hochschildDiff` is the coboundary of Remark 2.1.3.1 written out, not through the Gerstenhaber bracket." },
  ],
  tags: ["hochschild-cohomology"],
  uses: [],
  cites: ["leitner2005"],
});
