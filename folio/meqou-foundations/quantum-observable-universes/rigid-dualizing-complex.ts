import { definition } from "../../schema/builders";

export default definition({
  label: "def:rigid-dualizing-complex",
  defines: ["rigid-dualizing-complex"],
  title: "Rigid dualizing complex",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.RigidDualizingComplex",
    validation: "not_checked",
  },
  uses: ["def:frobenius-hopf-aether"],
  cites: ["yekutieli-zhang1999-auslander-dualizing",
    "yekutieli2010",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-23",
      body:
        "Item 2 previously gave the rigidifying isomorphism as $\\omega_A \\simeq R\\mathrm{Hom}_{A^e}(A, A^e)$. " +
        "That complex is the inverse dualizing complex; rigidity is " +
        "$\\omega_A \\simeq R\\mathrm{Hom}_{A^e}(A, \\omega_A \\otimes \\omega_A)$ (Van den Bergh 1997; " +
        "Yekutieli–Zhang 1999). Corrected (issue #9179).",
    },
    {
      kind: "caveat",
      date: "2026-12-23",
      body:
        "Item 3 is the dualizing property of Yekutieli and Zhang. It replaces a duality for all finitely generated bimodules " +
        "whose terms were not defined; for $\\mathcal{O}_q(\\mathrm{SU}(2))$ such a duality is `thm:van-den-bergh-duality-oq-su2`. " +
        "The Lean definition has all three conditions, for a complex whose one nonzero term is flat over the base ring; complexes " +
        "with more than one nonzero term are not covered. `thm:rigid-dualizing-examples` gives two examples.",
    },
  ],
  tags: ["dualizing-complex", "derived-category", "yekutieli", "self-duality"],
});
