import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-link-t2n-genus",
  title: "The torus links $T(2,n)$: components, Conway polynomial and Seifert genus",
  uses: ["def:braid-closure"],
  proofs: ["prf:torus-link-t2n-genus"],
  lean: { ref: "qou:QOU.Observations.TorusLinkT2nConway.t28_facts" },
  cites: ["seifert1935", "lickorish1997", "cromwell1989"],
  tags: ["torus-link", "genus-3", "conway-polynomial", "seifert-surface", "braid-closure"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Knot-theoretic side of conj:higgs-t28, split out by the braid-pullback series (brief I; owner \"work newly tractable\", 2026-12-15). Lean QOU/Observations/TorusLinkT2nConway.lean: `swap_pow_eq_one_iff` (1), `conway`, `conway_monic_natDegree`, `conway_even`, `conway_eight` (2), `seifert_euler_char` (the integer arithmetic of the Euler characteristic count in 3), `t28_facts` (the case n = 8). Cited, not formalised: the Conway skein relation with its normalisation (so that the recursion `conway` is the Conway polynomial of T(2,n)), components = cycles of the braid permutation, and the lower bound deg ∇ ≤ 2g + μ − 1 (Seifert-matrix formula). Axioms propext, Classical.choice, Quot.sound." },
  ],
});
