import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gm-automorphisms",
  title: "The automorphisms of the multiplicative group are $\\pm 1$",
  lean: { ref: "qou:MathlibExt.LaurentGroupLike.gm_endomorphisms",
    validation: "not_checked",
  },
  uses: ["prop:aether-parameter-formal-group"],
  proofs: ["prf:gm-automorphisms"],
  tags: ["multiplicative-group", "group-like", "bar-involution", "automorphism"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-swcp: `gm_endomorphisms` (`lean/MathlibExt/LaurentGroupLike.lean`) states all four items, with the coproduct of the tensor square and the endomorphisms as maps that commute with it. New: the ring needs only that $0$ and $1$ are its only idempotents (it was a domain), and part 4 shows that this is needed." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/GmAutomorphisms.lean: isGroupLike_iff, algHom_T_eq_of_isGroupLike, eq_one_or_neg_one_of_surjective, isGroupLike_T (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
