import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-connection-exists",
  title: "Proof of existence of categorical connections",
  uses: ["prop:categorical-connection-exists"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Rewritten for the narrowed statement (commutative model): explains the Lean proof exists_kaehler_universal (Leibniz rule, universal property via liftKaehlerDifferential, spanning). The former witness ∇₀ = d appealed to a differential-calculus axiom whose Lean form was vacuous." },
  ],
});
