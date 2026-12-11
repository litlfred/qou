import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Restated as a conjecture (result-completeness case b, bean qou-q8wh) after the proof-narrative-lean-equiv review by agent:rc-drain-nz-2026-12-07 found the Lean vacuous: QHeatEquation.exists_solution exhibits the zero triple of a record whose dt_u and dq_u are free fields, with no Delta_q and no initial datum. The claim is classical (formal exponential of a linear operator), so this is a placeholder for a proof: formalising it returns the block to a proposition. The former proof is kept as rem:q-heat-equation-exists-argument." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `QHeatEquation.exists_solution` exhibits the identically zero solution of the $q$-heat equation; existence of a solution with prescribed initial data $u(0) = u_0$ is not formalised." },
  ],
  label: "conj:q-heat-equation-exists",
  renamedFrom: ["prop:q-heat-equation-exists"],
  tracking: ["qou-q8wh"],
  title: "Existence of a formal solution of the $q$-heat equation with given initial data",
  lean: { ref: "qou:QOU.QHeatEquation.exists_solution",
    validation: "not_checked",
  },
  uses: ["def:q-heat-equation"],
  tags: ["existence", "q-heat-equation", "well-posedness"],
});
