import { definition } from "../../schema/builders";

export default definition({
  label: "def:skew-poisson",
  title: "Definition 6.2.4 (Skew Poisson; strictly non-commutative, redefined)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsStrictlyNoncommutative'", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `IsStrictlyNoncommutative'` is 6.2.4.2 for a $k$-bilinear map on generators. Condition 6.2.4.1(a) is the Gröbner–Shirshov property that `Leitner2005.dist_groebner_shirshov_presentation` concludes for $\\mathrm{Dist}(G)$; as a standalone condition on $\\star_1$ it is not formalised." },
  ],
  tags: ["skew-poisson", "strictly-noncommutative", "groebner-shirshov"],
  uses: ["rem:no-biderivation", "def:multiplicative-basis", "def:first-order-conditions"],
  cites: ["leitner2005"],
});
