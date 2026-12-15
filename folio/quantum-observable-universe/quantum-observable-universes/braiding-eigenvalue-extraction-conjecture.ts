import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braiding-hecke-scalars",
  renamedFrom: ["conj:braiding-eigenvalue-extraction-conjecture"],
  title: "The braiding acts by scalars and satisfies the Hecke relation",
  uses: ["prop:braiding-eigenvalue-extraction", "thm:su2-emergence", "def:aether-parameter"],
  cites: ["kassel1995"],
  tags: ["braiding", "eigenvalue", "hecke-algebra", "schur"],
  proofs: ["prf:braiding-hecke-scalars"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.BraidingSchurScalars" },
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (bean qou-ga2n). Owner card tap 17:00:17Z 2026-12-15, verbatim option \"q2 = 1 (q = ±1)\" on \"How should the braiding block state the symmetric case, given q = −1 also occurs?\" (thread \"Derive conjectures from braid relations\"). The old last clause, that $c_{V,V}^2 = \\mathrm{id}$ forces $q = 1$, was false as written: minus the flip is symmetric, is in the Hecke normalisation, and has $q = -1$. Lean: `QOU.BraidingSchur.acts_by_scalars`, `hecke_relation`, `sq_eq_one_of_symmetric`, `eq_one_or_neg_one_of_symmetric`, `neg_one_occurs`." },
  ],
});
