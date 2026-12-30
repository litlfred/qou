import { proof } from "../../schema/builders";

export default proof({
  label: "prf:operator-selection-lp",
  title: "Proof of Knot operator selection as linear program with LP duality",
  authorNotes: [
    { kind: "caveat", date: "2026-08-24", body: "**The program is degenerate and does not select an operator.** Because the NF basis begins with the identity, `G[1][j] = tr_M(1 . b_j) = t_j`: the first row of the Gram matrix IS the objective vector, so the Frobenius positivity constraint at i = 1 is `t.x >= 0`, the objective bounded below by its own constraint. The optimal value is therefore identically 0 for every n, every q and every trace convention, and `y_0* = 0` follows by strong duality (Lean: `MarkovGramDegenerate.lean`). The minimisers form a positive-dimensional face (>= 6 vertices at n = 3, in mirror pairs), so no distinguished `Phi*` exists, and NF(B_3) is feasible but not optimal, with objective tr_M(B_3) ~ 0.9986 against an optimum of 0. Computed in `computations/meson/operator_selection_lp_objective_audit.py`. A replacement objective needs the author's intent." },
  ],
  uses: ["prop:operator-selection-lp"],
});
