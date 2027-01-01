import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-phase-boundaries-semialgebraic",
  title: "Confinement phases: finitely many boundaries, and an analytic stability index under non-degeneracy",
  lean: {
    ref: "qou:QOU.Confinement.confinement_phases",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:prop:rational-wedderburn-sdp-semialgebraic-loci","prop:confinement-sdp", "prop:confinement-phase-stratification", "prop:shell-closure-stability"],
  cites: ["bochnak-coste-roy1998", "alizadeh-haeberly-overton-1997"],
  tracking: ["qou-t3cf"],
  tags: ["phase", "phase-boundary", "semialgebraic", "strict-complementarity"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean (bean qou-t3cf, round 5): the two facts taken as read are now proved, so QOU.Confinement.confinement_phases covers the whole statement. QOU.Confinement.isPositiveTrace_opTrace and isPositiveTrace_piTrace: the operators on a finite-dimensional real inner product space, with the adjoint and the trace, form a star algebra with a positive faithful trace, and a finite product of such algebras (over any ordered commutative ring) has one, so a sum of matrix blocks is covered without fixing coordinates. QOU.Confinement.isOpen_strictlyFeasible: with equations independent of q and block entries continuous on the open locus, the strictly feasible set is open (compactness of the unit sphere). QOU.Confinement.analyticOnNhd_of_nondegenerate_blocks states item 2 for a sum of operator blocks. The optimal pair need not be unique. The citations remain as attribution only." },
    { kind: "status", date: "2026-12-22", body: "Lean (bean qou-t3cf): QOU.Confinement.confinement_phases proves both items, and both tools they rest on, which Mathlib lacks. Item 1: the Tarski-Seidenberg theorem (QOU.RealAlgebraic.IsDefinable.exists) over an ordered commutative ring with polynomial IVT, then finitely many boundary points of the strict-feasibility set in an open generic locus, with block entries N/d for polynomials N, d. Item 2: the one-parameter analytic implicit function theorem (QOU.Transcendental.Analysis.exists_analyticAt_implicit) and the injectivity of the linearised optimality system (QOU.Confinement.IsOptimalPair.linearised_eq_zero), stated in a finite-dimensional real star algebra with a positive faithful trace; the optimal pair need not be assumed unique. Taken as read, not formalised: a sum of matrix blocks with the matrix trace is such an algebra, and the openness of the strict-feasibility set, which is prop:confinement-phase-stratification." },
    { kind: "status", date: "2026-12-15", body: "Cited result. Items 1 and 3 of conj:confinement-phase-boundaries, restated on pinned data: item 1 by Tarski-Seidenberg (Bochnak-Coste-Roy, Thm 2.2.1 and Prop 2.1.7 on semialgebraic subsets of the line), item 3 by Alizadeh-Haeberly-Overton 1997 (a non-degenerate, strictly complementary optimum has a non-singular optimality Jacobian) together with the analytic implicit function theorem. Lean formalisation tracked by bean qou-t3cf. Owner card tap 17:28:42Z 2026-12-15, option \"Pin the data, add non-degeneracy\" (thread \"Define and report the T3 braid conjectures\", issue #14939)." },
  ],
});
