import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean (block sibling): hecke_baer_star_generic proves the proposition ring-first, sorry-free: any ring with a proper involution that is semisimple (every left ideal a direct summand) has every left annihilator equal to A·p and every right annihilator equal to p·A for projections p. The proof splits A = L ⊕ l(L*) for L = l(S), the two halves meeting in 0 by properness; it uses no field, no dimension count and no Wedderburn *-isomorphism, and the antilinearity of the involution is not needed. H_n(q) with σ_i* = σ_i⁻¹ is the case of the proposition, with (S) and (P) as its hypotheses. not_hecke_baer_star_generic_sketch shows properness cannot be dropped (M_2 over Z/2 with the transpose is not Baer-*).",
    },
  ],
  label: "prop:hecke-baer-star-generic",
  title:
    "Iwahori--Hecke algebra $H_n(q)$ is a Baer-*-ring at generic $q$",
  lean: {
    ref: "qou:QOU.BraidKnot.HeckeBaerStarGeneric.hecke_baer_star_generic",
    validation: "not_checked",
  },
  // rem:vc-as-depth-2-instance dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: ["meqou-foundations:prop:hecke-semisimple-criterion"],
  cites: [],
  tags: [
    "baer-star",
    "hecke-algebra",
    "wedderburn",
    "bar-involution",
    "projection-generated",
    "annihilator-structure",
    "graded-mikusinski-foundation",
  ],
});
