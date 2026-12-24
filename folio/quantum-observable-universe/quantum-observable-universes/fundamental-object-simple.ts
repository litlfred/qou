import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fundamental-object-simple",
  title: "The fundamental object is simple (former named choice N68)",
  proofs: ["prf:fundamental-object-simple"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.fundamental_object_simple",
    validation: "not_checked",
  },
  uses: ["def:quantum-observable-universe", "def:fundamental-object", "prop:quantum-observable-universe-exists", "thm:fusion-from-simple-fundamental-object"],
  cites: ["wigner1939"],
  tags: ["fundamental-object", "fusion", "named-choice", "braiding"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved over any commutative ring in which q^2 - 1 is not a zero divisor; the counting ring may have zero divisors. The form r c_q of the braiding is a hypothesis: in the q-faithful witness (QOU/Core/QFaithfulObservableUniverseWitness.lean) V is a sum of two weight lines and is not simple, so the axioms alone do not give the statement. Lean: MathlibExt/QuantumSL2/SimpleEnd.lean. The remarks on what it needs are in QOU/StandardModel/N68ChiralityTranscribedSimplicity.lean (faithful_on_end_of_faithful_on_end_tensor, n68_jet_counterexample).",
    },
    {
      kind: "status",
      date: "2026-12-17",
      body: "**N68 retired: merged into the faithfulness hypothesis of prop:fusion-rule-semisimple** (owner card relayed 2026-12-17, verbatim '1 Retire N68 (16→15)'; owner, this session, on switching the block to the derived wording, verbatim 'do so'). Derived on the observable quotient from axiom 5 chirality, rank two and a counting ring without zero divisors; in C it is equivalent to injectivity of τ on End(V₀) and follows from injectivity on End(V₀⊗V₀) by the snake identity. Lean: QOU/StandardModel/N68ChiralityTranscribedSimplicity.lean (n68_transcribed_simplicity_of_chirality, n68_iff_transcription_faithful, faithful_on_end_of_faithful_on_end_tensor, n68_jet_counterexample). Supersedes the 2026-12-14 status note below. Record: docs/audits/2026-12-17-n68-chirality-observable-quotient.md.",
    },
    {
      kind: "status",
      date: "2026-12-14",
      body: "**Named choice N68, adopted, not derived** (owner card answer 2026-12-14, thread 'Prove the fusion rule with semisimplicity', verbatim \"V0 simple + cite Podleś\"; owner, verbatim, \"QOU axioms should not mention O_q(SU2)!!!!!!!\" and \"should not mention even q!\"). The statement is the bare condition End_C(V₀) = R·id_{V₀}, for the distinguished fundamental object V₀ of def:quantum-observable-universe (V = τ(V₀) is its transcription; owner card 2026-12-14 'Yes, open the notation PR'). def:fundamental-object alone does not imply it (it asks only for a volume form and coform; V ⊕ V is a counterexample to the definition, though not to axiom 5, Λ²V ≅ 1). No derivation from the full axioms is given. It is the hypothesis of conj:fusion-from-simple-fundamental-object (bean qou-6amf). Record: docs/audits/2026-12-08-bridge-a-p1-from-aether.md §2g.",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"N68 is the hypothesis of the [fusion conjecture](#conj:fusion-from-simple-fundamental-object), which would make the two-strand centraliser a product of two copies of $R$.\" (forward link; the fusion conjecture already links back to N68.)" },
  ],
});
