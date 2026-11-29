import { definition } from "../../schema/builders";

export default definition({
  label: "def:dvps",
  title: "Definition 4.2.6 (Co-commutative; divided power sequence)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsDVPS", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `IsDVPS b` says a basis $b$ indexed by finitely supported multi-indices has $\\Delta(b_I) = \\sum_{J+K=I} b_J\\otimes b_K$. The same hypothesis appears as `hΔ` in `QOU.FormalGroups.cartier` (qou package), which proves the Cartier step for such bialgebras." },
  ],
  tags: ["divided-powers", "dvps", "cocommutative"],
  uses: ["def:bialgebra"],
  cites: ["leitner2005"],
});
