import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fundamental-object-simple",
  title: "The fundamental object is simple (named choice N68)",
  uses: ["def:quantum-observable-universe", "def:fundamental-object"],
  cites: ["wigner1939"],
  tags: ["fundamental-object", "fusion", "named-choice", "conditional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "**Named choice N68, adopted, not derived** (owner card answer 2026-12-14, thread 'Prove the fusion rule with semisimplicity', verbatim \"V0 simple + cite Podleś\"; owner, verbatim, \"QOU axioms should not mention O_q(SU2)!!!!!!!\" and \"should not mention even q!\"). The statement is the bare condition End(V) = R·id_V. def:fundamental-object alone does not imply it (it asks only for a volume form and coform; V ⊕ V is a counterexample to the definition, though not to axiom 5, Λ²V ≅ 1). No derivation from the full axioms is given. It is used, through a cited classification of quantum subgroups, to derive the fusion rule prop:fusion-rule-semisimple. Record: docs/audits/2026-12-08-bridge-a-p1-from-aether.md §2g.",
    },
  ],
});
