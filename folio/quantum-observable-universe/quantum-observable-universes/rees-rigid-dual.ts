import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "Yekutieli and Zhang 1999, Theorem 6.2, item 1, obtains the rigid dualizing complex of an algebra $A$ over a field with a " +
        "noetherian connected filtration from a balanced dualizing complex of its Rees algebra. This theorem covers algebras that are " +
        "finitely generated as modules, over every commutative ring, with $\\tilde\\omega[1]$ in place of the balanced complex. Item 4 " +
        "is an equivalence, because the definition asks for finite injective dimension and nothing else in it depends on $R$. " +
        "Items 2 and 3 of their theorem, on the Auslander and Cohen–Macaulay conditions, are not treated.",
    },
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "In Lean: item 1 is `rees_finite_projective`, `exists_eq_of_evalAt_eq_zero` and `grMk_eq_zero_iff_X`; item 2 is " +
        "`exists_omega_fibre`; item 3 is `exists_extOneEquiv`, `exists_groundRigid` and `ker_projective_line`; item 4 is " +
        "`line_isRigidDualizing_iff` and `IsDualFibre.injectiveDimension`. The files are in `MathlibExt/RigidDual/`. Finite global " +
        "dimension of $R$ means in Lean that all modules have projective dimension less than one fixed number.",
    },
  ],
  label: "thm:rees-rigid-dual",
  title: "The rigid dual of the Rees algebra of a filtered algebra",
  proofs: ["prf:rees-rigid-dual"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.rees_rigid_dual",
    validation: "not_checked",
  },
  uses: ["def:rigid-dualizing-complex", "thm:dual-rigid-bimodule", "thm:rigid-dualizing-examples"],
  cites: ["yekutieli-zhang1999-auslander-dualizing"],
  tags: ["dualizing-complex", "rees-algebra", "filtration"],
});
