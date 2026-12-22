import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-phase-boundaries-semialgebraic",
  title: "Confinement phases: finitely many boundaries, and an analytic stability index under non-degeneracy",
  uses: ["prop:confinement-sdp", "prop:confinement-phase-stratification", "prop:shell-closure-stability"],
  cites: ["bochnak-coste-roy1998", "alizadeh-haeberly-overton-1997"],
  provedIn: { cite: "bochnak-coste-roy1998", locator: "Thm 2.2.1, Prop 2.1.7; with Alizadeh-Haeberly-Overton 1997 for item 2" },
  tracking: ["qou-t3cf"],
  tags: ["phase", "phase-boundary", "semialgebraic", "strict-complementarity", "cited"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Cited result. Items 1 and 3 of conj:confinement-phase-boundaries, restated on pinned data: item 1 by Tarski-Seidenberg (Bochnak-Coste-Roy, Thm 2.2.1 and Prop 2.1.7 on semialgebraic subsets of the line), item 3 by Alizadeh-Haeberly-Overton 1997 (a non-degenerate, strictly complementary optimum has a non-singular optimality Jacobian) together with the analytic implicit function theorem. Lean formalisation tracked by bean qou-t3cf. Owner card tap 17:28:42Z 2026-12-15, option \"Pin the data, add non-degeneracy\" (thread \"Define and report the T3 braid conjectures\", issue #14939)." },
  ],
});
