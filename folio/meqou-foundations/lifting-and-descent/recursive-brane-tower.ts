import { definition } from "../../schema/builders";

export default definition({
  label: "def:recursive-brane-tower",
  defines: ["recursive-brane-tower"],
  lean: { ref: "qou:TangentAlgebra.tower", validation: "not_checked" },
  title: "Recursive Brane Tower",
  tags: ["brane-tower", "jet-bundle", "frobenius-hopf"],
  examples: ["ex:recursive-brane-tower-su2"],
  uses: ["prop:jet-prolongation", "def:categorical-jet"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "lean.ref moved from the abstract structure `QOU.RecursiveBraneTower`, which takes levels and maps as fields, to `TangentAlgebra.tower`, which constructs them. Lean takes $A$ a commutative Hopf algebra over a commutative ring $R$ and works with $R$-modules, not in $\\mathbf{C}$; the identification $A_n = \\mathcal{O}(T^n G)$ is not formalised." },
  ],
});
