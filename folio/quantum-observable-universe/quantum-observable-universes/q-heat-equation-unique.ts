import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Restated as a conjecture (result-completeness case b, bean qou-mpxa) after the proof-narrative-lean-equiv review by agent:rc-drain-nz-2026-12-07 found the Lean vacuous: QHeatEquation.unique_solution only shows that equal dq_u gives equal dt_u. The claim is a classical theorem (linear ODE on finite-dimensional spaces) and the argument in rem:q-heat-equation-unique-argument is complete, so this is a placeholder for a proof: formalising it returns the block to a proposition." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QHeatEquation.unique_solution proves only that two q-heat equations with equal q-Laplacian image have equal time derivative; existence and uniqueness of the solution with π_j u(t) = exp(−tΔ_q|_{V_j})π_j u_0 are not formalised." },
    { kind: "caveat", date: "2026-11-21", body: "The Lean `QHeatEquation.unique_solution` proves a weaker statement: two `QHeatEquation` structures with the same q-Laplacian image `dq_u` have the same time derivative `dt_u`. It does not formalise the initial-value uniqueness stated in the .md. Statement and proof rewritten 2026-11-21 (round-trip audit pass 2, C01): the space, the operator and the notion of solution are now explicit, and the old reliance on semisimplicity is removed." },
  ],
  label: "conj:q-heat-equation-unique",
  renamedFrom: ["prop:q-heat-equation-unique"],
  tracking: ["qou-mpxa"],
  title: "Existence and uniqueness of solutions of the $q$-heat equation on a direct sum of finite-dimensional spaces",
  lean: { ref: "qou:QOU.QHeatEquation.unique_solution",
    validation: "not_checked",
  },
  uses: ["conj:q-heat-equation-exists"],
  tags: ["uniqueness", "q-heat-equation"],
});
