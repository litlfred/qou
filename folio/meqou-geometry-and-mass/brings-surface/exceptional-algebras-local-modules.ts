import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exceptional-algebras-local-modules",
  title: "The modules over the algebras of type $E_6$ and $E_8$, and the local ones",
  tags: ["ade", "fusion-category", "separable-algebra", "temperley-lieb", "braided-category"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.exceptional_algebras_local_modules",
    validation: "not_checked",
  },
  uses: ["prop:exceptional-algebras-level-k"],
  proofs: ["prf:exceptional-algebras-local-modules"],
  cites: ["kirillov-ostrik2002"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, in lean/HeckeTemperleyLieb/TLAlgebraStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-23", body: "Issue #18382, bean qou-kos1. E8 is modules_eight, E6 is modules_six (HeckeTemperleyLieb/TLExceptionalModules.lean). Steps 1 and 2: TLPathCategory (pathCat), TLPathModules (conn_pathCat), exists_rep_of_dual. Steps 3 and 4: MathlibExt/CategoryTheory/Monoidal/LinPresheafModule.lean (exists_eq_comp, dominated), split_pathCat. Step 5: LinPresheafLocal.lean (isLocal_iff), TLLocalModules (isUnit_sub). Step 6: pairs_eight, pairs_six. Step 7: LinPresheafLocal.local_dominated. The general statement for any bipartite graph is exists_isModuleList." },
  ],
});
