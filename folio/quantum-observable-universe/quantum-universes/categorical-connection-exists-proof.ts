import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-connection-exists",
  title: "Proof of existence of categorical connections",
  uses: ["prop:categorical-connection-exists"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Rewritten for the narrowed statement (commutative model): explains the Lean proof exists_kaehler_universal (Leibniz rule, universal property via liftKaehlerDifferential, spanning). The former witness ∇₀ = d appealed to a differential-calculus axiom whose Lean form was vacuous." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «Lean: `QOU.CategoricalConnection.exists_kaehler_universal`, from Mathlib's `KaehlerDifferential.D` (item 1), `Derivation.liftKaehlerDifferential` with `liftKaehlerDifferential_comp` and `liftKaehlerDifferential_unique` (item 2), and `KaehlerDifferential.span_range_derivation` (item 3).»" },
  ],
});
