import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-heat-equation-exists",
  renamedFrom: ["rem:q-heat-equation-exists-argument"],
  title: "Proof of existence of a formal solution of the $q$-heat equation",
  uses: ["prop:q-heat-equation-exists"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The argument is the human version of the Lean in q-heat-equation-exists.lean (issue #14544): expSol_isSolution for the divided-power series, exists_unique_ordinary and factorial_smul_coeff for the ordinary series. The previous heuristic remark (eigenfunction expansion, convergence over C) is in the Recycle Bin at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-qheat-conjecture-form/." },
  ],
});
