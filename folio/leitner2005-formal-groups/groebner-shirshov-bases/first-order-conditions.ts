import { definition } from "../../schema/builders";

export default definition({
  label: "def:first-order-conditions",
  title: "Definition 3.2.4 (Filtered, strictly non-commutative, internal symmetry, strongly multiplicative, skewed)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsFiltered", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): in `Leitner2005/Thesis/Basic.lean`, 3.2.4.1 is `IsFiltered`, 3.2.4.2 is `IsStrictlyNoncommutative` (as printed) and `IsStrictlyNoncommutative'` (the reading of Definition 6.2.4.2), 3.2.4.3 is `HasInternalSymmetry` and 3.2.4.5 is `IsSkewed`, all for a $k$-bilinear map $\\star_1\\colon A\\to A\\to A$. 3.2.4.4 is the existing `FormalGroup.StrongMult.IsStronglyMultiplicative μ Δ π` (`Leitner2005/RingTheory/FormalGroup/StrongMultiplicativity.lean`), an equation of linear maps. The qou package's `StronglyFiltered` and `HasInternalSymmetry` (`MathlibExt/SplayPoisson.lean`) state the same two conditions for Poisson structures on a splay." },
  ],
  tags: ["filtered", "strictly-noncommutative", "internal-symmetry", "strong-multiplicativity", "skewed"],
  uses: [],
  cites: ["leitner2005"],
});
