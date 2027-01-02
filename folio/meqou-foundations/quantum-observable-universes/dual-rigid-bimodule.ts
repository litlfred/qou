import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-23",
      body:
        "The theorem is about bimodules, that is, complexes in degree $0$. Uniqueness of rigid dualizing complexes among all complexes " +
        "in $D(A^e)$ (Yekutieli and Zhang 1999) is not proved here and not used. The statement replaces a remark after " +
        "`thm:aether-self-duality` that cited or outlined these facts for a finite algebra over a field.",
    },
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "In Lean the groups $\\mathrm{Ext}^i$ are Mathlib's `CategoryTheory.Abelian.Ext` in the category of modules, for any choice of " +
        "`HasExt`; one exists because module categories have enough projectives. The steps are in `MathlibExt/RigidDual/`.",
    },
  ],
  label: "thm:dual-rigid-bimodule",
  title: "The dual of a finite projective algebra is its rigid dualizing bimodule",
  proofs: ["prf:dual-rigid-bimodule"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.dual_rigid_bimodule",
    validation: "not_checked",
  },
  uses: ["def:rigid-dualizing-complex", "thm:aether-self-duality"],
  cites: ["yekutieli-zhang1999-auslander-dualizing"],
  tags: ["self-duality", "dualizing-complex", "frobenius"],
});
