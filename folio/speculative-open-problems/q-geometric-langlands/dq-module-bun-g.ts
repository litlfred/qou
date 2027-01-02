import { definition } from "../../schema/builders";

export default definition({
  label: "def:dq-module-bun-g",
  defines: ["dq-module-bun-g"],
  lean: { ref: "qou:QOU.DqModuleBunG", validation: "leanok" },
  title: "$\\mathcal{D}_q$-modules on $\\mathrm{Bun}_G$",
  uses: [],
  cites: ["benzvi-nadler2016-betti"],
  tags: ["geometric-langlands", "betti", "twisted-sheaves", "q-deformation"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean: `QOU/QGeometricLanglands/DqModule.lean`. Lean defines the last paragraph, D_q-modules on a category with a central loop (`DqMod`). The stack of bundles, its determinant line bundle, singular support and the equivalence between constructible sheaves and functors on exit paths are not in Lean. The definition is Ben-Zvi and Nadler's; the group and the stack stay classical." },
  ],
});
