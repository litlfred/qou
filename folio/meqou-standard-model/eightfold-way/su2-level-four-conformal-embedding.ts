import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:su2-level-four-conformal-embedding",
  title: "Why level four: the conformal embedding into SU(3) at level one",
  lean: {
    ref: "qou:QOU.EightfoldWay.FlavourLevelFourConformal.su2_level_four_conformal_embedding",
    validation: "trivial",
  },
  uses: ["prop:su2-level-four-local-modules", "meqou-geometry-and-mass:prop:commutative-algebras-away-from-roots"],
  cites: ["kirillov-ostrik2002"],
  tags: ["eightfold-way", "conformal-embedding", "dynkin-index"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `su2_level_four_conformal_embedding` proves natural-number arithmetic (the Dynkin indices $4, 1, 0$ and the cleared central-charge equation, which holds iff $\\ell = 1$) and, at real $q > 1$, the two inequalities $q^{24} > 1$ and $q^4 [5]_q > 5 q^4$. The restriction rule and central-charge formula are cited, and the absence of a real-$q$ analogue of $L_0 \\oplus L_4$ rests on the cited proposition prop:commutative-algebras-away-from-roots, not on this declaration. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-27", body: "The statement at real q no longer cites a criterion for etale algebras: it is prop:commutative-algebras-away-from-roots (issue #20532, bean qou-etrq); the hypothesis at real q > 1 is isUnit_pow_sub_one_of_one_lt in HeckeTemperleyLieb/TLGenericCommAlgebra.lean." },
  ],
});
