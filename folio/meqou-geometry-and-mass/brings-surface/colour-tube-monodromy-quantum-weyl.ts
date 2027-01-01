import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-tube-monodromy-quantum-weyl",
  title: "The colour tube's branch-point monodromy is a quantum Weyl operator, up to equivalence",
  uses: ["def:colour-tube-casimir-monodromy", "meqou-foundations:prop:quantum-weyl-colour-swap", "prop:drinfeld-kohno-theorem"],
  cites: ["toledano-laredo2000", "lusztig1993"],
  lean: {
    ref: "qou:KZHolonomy.quantumWeyl_monodromy",
    validation: "leanok",
  },
  tags: ["colour", "monodromy", "casimir-connection", "quantum-weyl-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Proved in Lean for $\\mathfrak{sl}_{m+1}$ and every $m$ (`KZHolonomy.quantumWeyl_monodromy`, `QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/QuantumWeylMonodromy.lean`; bean qou-t3cm). Here $m = 2$. This supersedes the note of 2026-12-15, and part 2 (numerical $h$) goes beyond the cited theorem. The Lean sums run over ordered pairs, so the Lean formal variable is $h/2$ and `casimirRep hx (h/2)` is the monodromy for the coupling $h$. $\\mathcal{U}_q$-modules are weight modules with finitely many weights. The sheet map and the loop around a simple zero are not formalised: the last sentence uses only that conjugate braids act by conjugate operators. Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-15", body: "Cited result: Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1 (proved for sl_n; here n = 3). The Lean formalisation is tracked by bean qou-t3cm. Owner card tap 17:28:49Z 2026-12-15, option \"Casimir connection definition\" (thread \"Define and report the T3 braid conjectures\", issue #14939)." },
  ],
});
