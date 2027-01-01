import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:type-d-algebra-local-modules",
  title: "The modules over the algebras of type $D$, the local ones, and the duality of the split pair",
  tags: ["ade", "fusion-category", "separable-algebra", "temperley-lieb", "braided-category", "local-modules"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TLPathPresheaf.modules_D_dual",
    validation: "not_checked",
  },
  uses: ["prop:type-d-algebra-level-k", "prop:exceptional-algebras-local-modules"],
  proofs: ["prf:type-d-algebra-local-modules"],
  cites: ["kirillov-ostrik2002"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Issue #20502, bean qou-dmod. All parts are modules_D_dual (HeckeTemperleyLieb/TLTypeDDuality.lean); parts 1 and 2 alone are modules_D (TLTypeDModules.lean). Path action on the diagram: actionD, eigen_D, jw_D; multiplicities: rk_end_D (TLTypeDGraph.lean). The general step is exists_isModuleList_of_isUnit (TLLocalModules.lean). Twists: θval_flip. Part 3: slide, opposite, invariant_iff, self_dual, dual_pair (MathlibExt/CategoryTheory/Monoidal/InvariantPairing.lean), braiding_ev, braiding_top, sign_D, monodromy_top, pairings_D, duals_D." },
  ],
});
