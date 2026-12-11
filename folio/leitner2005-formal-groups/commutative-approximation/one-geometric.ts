import { definition } from "../../schema/builders";

export default definition({
  label: "def:one-geometric",
  title: "Definition 6.1.1 (1-geometric formal groups)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsOneGeometric", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `IsOneGeometric` is stated at the level of distribution algebras: commutative one-dimensional sub-bialgebras whose ordered products give a $k$-module isomorphism onto $\\mathrm{Dist}(G)$. This is the form in which the definition is used (Remark 6.1.2.1, Proposition 6.2.2); the formal-variety statement of 6.1.1.1 is not formalised." },
  ],
  tags: ["one-geometric", "one-parameter-subgroups"],
  uses: [],
  cites: ["leitner2005"],
});
