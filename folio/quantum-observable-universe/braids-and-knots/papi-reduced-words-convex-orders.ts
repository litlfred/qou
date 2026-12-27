import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:papi-reduced-words-convex-orders",
  title: "Papi's theorem: reduced words of the longest element are the convex orders",
  lean: { ref: "qou:MathlibExt.RootSystem.Papi.papi",
    validation: "not_checked",
  },
  cites: ["papi1994", "salisbury-schultze-tingley2017"],
  proofs: ["prf:papi-reduced-words-convex-orders"],
  tags: ["papi-theorem", "convex-order", "reduced-word", "longest-element", "root-system", "weyl-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/RootSystem/Papi.lean, no sorry and no axiom, Mathlib-only imports. The bijection is papi (Set.BijOn (order b) {reduced words of w0} {convex orders}); existence and uniqueness of w0 are exists_isLongest and IsLongest.eq; the forward direction is isConvexList_roots / isConvex_order, the inverse is IsConvexList.exists_word (via head_simple and rotate), injectivity is roots_injective." },
  ],
});
