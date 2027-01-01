import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hoefsmit-is-surreal-construction",
  title: "Proof of Hoefsmit seminormal form is Conway's $\\{L \\mid R\\}$ construction",
  uses: ["prop:hoefsmit-is-surreal-construction", "meqou-foundations:prop:hoefsmit-seminormal-form", "meqou-foundations:def:braid-hecke-sign-sequence", "meqou-foundations:thm:surreal-conway-gonshor-expansion"],
  cites: ["gonshor1986", "conway1976", "hoefsmit1974"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The birthday statement is now proved in Lean, not cited: `birthday_hoefsmitGonshor` and `conway_gonshor_sign_expansion`, on the surreal numbers of Mathlib. This supersedes the pending items in the notes below." },
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declaration proves injectivity of $t \\mapsto s(t)$ and of $\\Phi$, the length $n - 1$, the values $0$ at $n = 0, 1$, the value $n - 1$ on the one-row tableau (positive for $n \\ge 2$), the append rule for row-1 and row-2 extensions, and the missing word for $n \\ge 3$. The evaluation $g$ is defined there as the fold over the word described above, with values in $\\mathbb{Q}$, which is the codomain of the statement. $\\square$" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): - formalising the YJM-tableau tree structure (in Mathlib:\n  `Combinatorics.YoungTableau` plus a `successor` relation);\n- formalising Gonshor's sign-sequence-to-surreal map (open in\n  Mathlib's `SetTheory.Game.Surreal` development);\nThe Lean stub axiomatises the embedding pending these prerequisites." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «(cited \\cite{gonshor1986}; Lean statement pending)»" },
  ],
});
