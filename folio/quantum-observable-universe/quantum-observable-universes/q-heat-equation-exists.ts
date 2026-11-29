import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `QHeatEquation.exists_solution` exhibits the identically zero solution of the $q$-heat equation; existence of a solution with prescribed initial data $u(0) = u_0$ is not formalised." },
  ],
  label: "prop:q-heat-equation-exists",
  title: "Existence and uniqueness for the $q$-heat equation",
  lean: { ref: "qou:QOU.QHeatEquation.exists_solution",
    validation: "not_checked",
  },
  uses: ["def:q-heat-equation"],
  proofs: ["prf:q-heat-equation-exists"],
  tags: ["existence", "q-heat-equation", "well-posedness"],
});
