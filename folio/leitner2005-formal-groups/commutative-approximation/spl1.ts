import { definition } from "../../schema/builders";

export default definition({
  label: "def:spl1",
  title: "Definition 6.1.5 (The category SPL1)",
  lean: { ref: "leitner2005:Leitner2005.SkewedPoissonStructure", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `Leitner2005.SkewedPoissonStructure` (= `QOU.FormalGroups.SplayPoisson`) is a Poisson structure with internal symmetry on the free product (splay) of commutative algebras $A_i$; it is the arXiv preprint's form of this data \\cite{leitner2006}, on the splay rather than on $TX$, and it assumes skew-symmetry and the Jacobi identity, which $\\star_1$ here need not satisfy. A partial match; existing declaration, not re-checked." },
  ],
  tags: ["skew-poisson", "category", "strong-multiplicativity"],
  uses: ["def:fgl1", "def:skew-poisson", "def:first-order-conditions", "rem:strong-multiplicativity-descends"],
  cites: ["leitner2005", "leitner2006"],
});
