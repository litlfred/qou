import { definition } from "../../schema/builders";

export default definition({
  label: "def:weak-deformation-data",
  title: "Definition 2.1.5 (First order data)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.IsWeakDeformationData", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `IsWeakDeformationData D π` says that for all $a_1, a_2$ and every $c$ with $\\iota(a_1)\\iota(a_2) - \\iota(a_2)\\iota(a_1) = \\lambda c$ we have $q(c) = \\pi(a_1,a_2)$ (corrected 2026-12-04 to match the Lean, which quantifies over every such $c$). It is stated as a relation because of the suspected erratum on well-definedness below." },
  ],
  tags: ["weak-deformation", "first-order-data"],
  uses: ["def:weak-deformation"],
  cites: ["leitner2005"],
});
