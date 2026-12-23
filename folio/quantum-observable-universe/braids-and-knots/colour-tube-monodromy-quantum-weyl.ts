import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-tube-monodromy-quantum-weyl",
  title: "The colour tube's branch-point monodromy is a quantum Weyl operator, up to equivalence",
  uses: ["def:colour-tube-casimir-monodromy", "prop:quantum-weyl-colour-swap"],
  cites: ["toledano-laredo2000", "lusztig1993"],
  provedIn: { cite: "toledano-laredo2000", locator: "Theorem 7.1" },
  tracking: ["qou-t3cm"],
  tags: ["colour", "monodromy", "casimir-connection", "quantum-weyl-group", "cited"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Cited result: Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1 (proved for sl_n; here n = 3). The Lean formalisation is tracked by bean qou-t3cm. Owner card tap 17:28:49Z 2026-12-15, option \"Casimir connection definition\" (thread \"Define and report the T3 braid conjectures\", issue #14939)." },
  ],
});
