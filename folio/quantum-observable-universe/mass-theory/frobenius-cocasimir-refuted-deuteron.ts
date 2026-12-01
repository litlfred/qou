import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:frobenius-cocasimir-refuted-deuteron",
  title:
    "Frobenius co-Casimir $\\Delta_\\lambda$ ansatz refuted at the deuteron",
  uses: [],
  lean: {
    ref: "qou:QOU.BraidKnot.DeltaLambdaRefutation.coCasimir_refuted_deuteron",
  },
  computation: {
    engine: "mpmath",
    script: "computations/rho_k_h3a_co_casimir.py",
    witness: "computations/rho-k-h3a-co-casimir.witness.json",
    status: "verified",
  },
  tags: [
    "delta-lambda",
    "refutation",
    "co-casimir",
    "gap-a",
    "deuteron",
    "formalize-the-refutation",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:rho-prefactor-structural` from uses: the refutation is a direct comparison of the co-Casimir sum with the deuteron target (Lean `coCasimir_refuted_deuteron`); the structural prefactor rule is the alternative it motivates, not an input (owner: propagation runs both ways)." },
  ],
});
