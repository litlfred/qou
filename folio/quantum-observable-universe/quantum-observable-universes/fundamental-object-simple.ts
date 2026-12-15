import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fundamental-object-simple",
  title: "The fundamental object is simple (named choice N68)",
  uses: ["def:quantum-observable-universe", "def:fundamental-object", "prop:quantum-observable-universe-exists"],
  cites: ["wigner1939"],
  tags: ["fundamental-object", "fusion", "named-choice", "conditional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "**Named choice N68, adopted, not derived** (owner card answer 2026-12-14, thread 'Prove the fusion rule with semisimplicity', verbatim \"V0 simple + cite Podleś\"; owner, verbatim, \"QOU axioms should not mention O_q(SU2)!!!!!!!\" and \"should not mention even q!\"). The statement is the bare condition End_C(V₀) = R·id_{V₀}, for the distinguished fundamental object V₀ of def:quantum-observable-universe (V = τ(V₀) is its transcription; owner card 2026-12-14 'Yes, open the notation PR'). def:fundamental-object alone does not imply it (it asks only for a volume form and coform; V ⊕ V is a counterexample to the definition, though not to axiom 5, Λ²V ≅ 1). No derivation from the full axioms is given. It is the hypothesis of conj:fusion-from-simple-fundamental-object (bean qou-6amf). Record: docs/audits/2026-12-08-bridge-a-p1-from-aether.md §2g.",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"N68 is the hypothesis of the [fusion conjecture](#conj:fusion-from-simple-fundamental-object), which would make the two-strand centraliser a product of two copies of $R$.\" (forward link; the fusion conjecture already links back to N68.)" },
    { kind: "note", date: "2026-12-15", body: "Independence of the axioms proved (owner card 2026-12-15, thread 'Rank tractable gaps in the N-table top hierarchy', verbatim \"Lean + audit PR, N68 stays counted\"). Lean: `QOU.QFaithfulWitness.exists_qou_fundamental_not_simple` in `QOU/Core/FundamentalObjectNotSimpleWitness.lean` (sorry-free, standard axioms): the existence witness has a non-scalar idempotent on V₀. Measurability has no Lean carrier; its weight-level readings are `adWeights_sum_zero` and `adWeights_null`. Record: docs/audits/2026-12-15-n68-independent-of-axioms.md." },
  ],
});
