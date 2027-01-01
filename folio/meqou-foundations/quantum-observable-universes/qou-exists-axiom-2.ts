import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "`UqSl2Mod.spin_one_invariants` (`lean/MathlibExt/UqSl2SpinOne.lean`) proves all four parts: the invariants over a commutative ring, the identification of the adjoint module with $V_1$ at $q = 1$, the $U_q(\\mathfrak{sl}_2)$ statement for any unit $q$, and the stable submodules and simple type-1 modules over a commutative ring in which every $q^m - 1$ is a unit. Part 1 alone, over a commutative ring, is also `exists_axiom_2_observability`; it is kept because the fibre-adjoint involution uses it. This resolves the two notes below." },
    { kind: "caveat", date: "2026-12-08", body: "The Lean theorem proves the Lie-algebra statement over a commutative ring. The identification of the adjoint module with $V_1$ and the $U_q(\\mathfrak{sl}_2)$ statement at generic $q$ are in the remark and cited, not formalised." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «this quantum statement is cited; its Lean statement is pending.»" },
  ],
  label: "lem:qou-exists-axiom-2",
  lean: { ref: "qou:UqSl2Mod.spin_one_invariants",
    validation: "leanok",
  },
  title: "Axiom N1 — the invariants of the spin-1 module, classical and quantum",
  tags: ["observability", "adjoint-action", "lie-algebra", "sl2", "quantum-group"],
  uses: [],
  proofs: ["prf:qou-exists-axiom-2"],
});
