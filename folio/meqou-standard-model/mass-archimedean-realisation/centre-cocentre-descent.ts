import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:centre-cocentre-descent",
  title:
    "Centre–cocentre splitting: $A = Z(A)\\oplus[A,A]$ gives a unique descended/transient split that every trace sees only through its central part",
  lean: {
    ref: "qou:QOU.MassCore.CentreCocentre.centre_cocentre_descent",
  },
  uses: ["meqou-foundations:def:hochschild-homology", "meqou-foundations:def:descent-involution", "meqou-foundations:prop:hecke-semisimple-criterion"],
  cites: [],
  tags: ["mass-endomorphism", "centre", "cocentre", "trace", "descent", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "`centre_cocentre_descent` proves the seven items together. Item 6 is stated for $\\prod_\\lambda \\mathrm{End}(M_\\lambda)$ with $M_\\lambda$ free of rank $d_\\lambda$ and for any algebra isomorphic to it; for $H_n(q)$ over a commutative ring in which $q$, the sums $1 + q^2 + \\dots + q^{2(k-1)}$ for $2 \\le k \\le n$ and the numbers $d_\\lambda$ are units, the isomorphism is `UniformSplitting.splitting`. Item 7 holds for every $n \\ge 2$ over every nontrivial commutative ring. Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "caveat", date: "2026-12-01", body: "(Superseded 2026-12-23.) Lean pending (Hecke Wedderburn identification in item 6): the sibling .lean proves the matrix-algebra splitting $M_d(K) = K\\cdot 1 \\oplus [M_d(K), M_d(K)]$ with $\\pi_Z(x) = d^{-1}\\mathrm{tr}(x)\\cdot 1$ (centreSub_matrix_eq_span_one, commSpan_matrix_eq_ker_trace, isCompl_matrix_fin, desc_matrix_fin_eq) and the finite matrix-product formula $\\pi_Z(x) = \\sum_\\lambda d_\\lambda^{-1}\\chi^\\lambda(x)\\,e_\\lambda$ (isCompl_pi_matrix, desc_pi_matrix_eq) over any commutative ring in which the block dimensions are invertible; the classical split-semisimple isomorphism $H_n(q) \\cong \\bigoplus_\\lambda M_{d_\\lambda}(K)$ over $\\mathbb{Q}(q)$ (Dipper--James 1986; Geck--Pfeiffer 2000) remains cited." },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-23.) The Lean declaration trace_eq_trace_desc proves item 3, $\\tau(x) = \\tau(x^{\\mathrm{desc}})$ for every trace $\\tau$; items 1, 2, 4, 5 and the matrix/Wedderburn core of item 6 are proved by sibling declarations in the same file (decomp, decomp_unique, desc_idem, desc_mul_central, desc_map_auto, desc_map_anti, refl_involutive, isCompl_matrix_fin, desc_matrix_fin_eq, isCompl_pi_matrix, desc_pi_matrix_eq) and are not reached from this reference." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , so \"descended\" in the sense of [QOU mass formula as descent decomposition of the mass endomorphism](#conj:mass-categorical-descent) must mean $\\pi_Z$, not $\\hat\\tau_n$" },
    { kind: "note", date: "2026-11-20", body: "(Superseded 2026-12-23.) Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): that the matrices satisfy the Hecke presentation is verified by hand, not in Lean." },
    {
      kind: "status",
      date: "2026-11-16",
      body: "(Superseded 2026-12-23.) Proved algebraic core of conj:mass-categorical-descent (issue #8094). Items 1-5 and 7, together with the matrix-algebra and finite-matrix-product splitting of item 6 (2026-12-01), are sorry-free in the sibling .lean over a generic commutative ring (lean-direct exit 0; axioms propext, Classical.choice, Quot.sound). The split-semisimple Hecke Wedderburn identification in item 6 remains cited.",
    },
  ],
});
