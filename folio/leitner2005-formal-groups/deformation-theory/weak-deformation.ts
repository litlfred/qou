import { definition } from "../../schema/builders";

export default definition({
  label: "def:weak-deformation",
  title: "Definition 2.1.4 (Weak formal deformation)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.WeakFormalDeformation", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `WeakFormalDeformation 𝒜 B` carries the quotient map $q$ with kernel $\\lambda B$, the $k$-linear $\\iota$, the spanning condition over $k[[\\lambda]]$ and $q\\circ\\iota = \\mathrm{id}$, as in the three numbered conditions." },
  ],
  tags: ["weak-deformation"],
  uses: [],
  cites: ["leitner2005", "yekutieli2003"],
});
