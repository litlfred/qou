import { definition } from "../../schema/builders";

export default definition({
  label: "def:group-object",
  title: "Definition 4.1.4 (Formal varieties and group objects)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsFormalVariety", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `IsFormalVariety n A` says the topological $k$-algebra $A$ is isomorphic to $k[[x_1,\\dots,x_n]]$ (4.1.4.2, algebraically); group objects (4.1.4.3) are Mathlib's `CategoryTheory.Grp_` in a cartesian monoidal category and are not restated." },
  ],
  tags: ["formal-scheme", "formal-variety", "group-object"],
  uses: ["def:formal-group"],
  cites: ["leitner2005", "lazard1975"],
});
