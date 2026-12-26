import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-multiplicity-three-unique",
  title: "The only three-dimensional multiplicity space of the fibre's tensor powers",
  lean: { ref: "qou:QOU.EightfoldWay.SpinMultiplicityThreeUnique.spinMult_eq_three_iff" },
  uses: ["def:flavoured-quantum-observable-universe", "prop:sym2-gate-three-dim-object", "prop:schur-weyl-eightfold"],
  tags: ["eightfold-way", "temperley-lieb", "ballot-numbers", "rank-three", "lead"],
  proofs: ["prf:spin-multiplicity-three-unique"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 6). Covers SpinMultiplicityThreeUnique. Recorded as a lead (owner card 2026-12-04, keep as a lead, W stays postulated). The Lean is pure combinatorics on the ballot numbers C(n,k) - C(n,k-1) with 1 <= k, 2k <= n; the identification of these numbers with Temperley-Lieb multiplicity spaces (Schur-Weyl / TL duality, dim V = 2) is cited. The gluon reading of the (3,1) block is a corpus reading, not part of the theorem. Nothing here derives W. Sorry-free; natural numbers." },
  ],
});
