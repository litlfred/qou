import { remark } from "../../schema/builders";

export default remark({
  label: "rem:flavour-rank-three-route-screens",
  title: "Screens on routes to a three-dimensional flavour object",
  lean: { ref: "qou:QOU.EightfoldWay.FlavourRankThreeVirtualReebAndBarGradeCartan.approximate_two_plus_one_flavour_qdim_breaking" },
  uses: [
    "def:flavoured-quantum-observable-universe",
    "prop:sym2-gate-three-dim-object",
    "prop:spin-multiplicity-three-unique",
    "prop:flavour-cartan-third-grading",
  ],
  tags: ["eightfold-way", "rank-three", "flavour-charges", "frobenius-schur", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 6). Covers FlavourRankThreeVirtualReebAndBarGradeCartan, Sections 1 and 3. Inputs: the S3, S4 character values and the S5 degree list [1,4,5,6,5,4,1] are typed in (cited character tables); the Lean checks arithmetic on them. The hook-length reading of dim_q(2,1) = [2]_q and dim_q(3,1) = [3]_q is cited; the Lean identities are ring identities of the defined q-factorials. The 2+1 comparison needs an ordered commutative ring, q*qInv = 1, and q > 1 for the strict inequality. FlavourRankThreeIrrepPremise and BarGradeFlavourCartanPremise are structures with no instance. Section 2 (Demazure transient, Breit-Wigner norm) is not described. Nothing here derives W. Sorry-free." },
  ],
});
