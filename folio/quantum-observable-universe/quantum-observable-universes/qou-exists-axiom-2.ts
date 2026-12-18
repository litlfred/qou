import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "The Lean theorem proves the Lie-algebra statement over an integral domain with $2 \\neq 0$. The identification of the adjoint module with $V_1$ and the $U_q(\\mathfrak{sl}_2)$ statement at generic $q$ are in the remark and cited, not formalised." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «this quantum statement is cited; its Lean statement is pending.»" },
  ],
  label: "lem:qou-exists-axiom-2",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.exists_axiom_2_observability",
    validation: "not_checked",
  },
  title: "Axiom 2 — the adjoint representation of $\\mathfrak{sl}_2$ has no invariants",
  tags: ["observability", "adjoint-action", "lie-algebra", "sl2"],
  uses: [],
  proofs: ["prf:qou-exists-axiom-2"],
  cites: ["kassel1995", "woronowicz1988"],
});
