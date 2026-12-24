import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hecke-quadratic-generic-loop",
  title: "The crossing satisfies a Hecke quadratic with $p^4 \\neq 1$ exactly at a generic loop value",
  proofs: ["prf:hecke-quadratic-generic-loop"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.hecke_quadratic_iff_generic_loop",
    validation: "not_checked",
  },
  uses: ["def:quantum-observable-universe", "def:snake-identity", "prop:quantum-observable-universe-exists", "thm:kauffman-crossing", "thm:kauffman-fusion"],
  tags: ["braiding", "hecke-quadratic", "loop-value", "chirality", "fundamental-object"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-24",
      body: "The generic loop value is a named hypothesis, not an axiom (owner card 2026-12-24, option 'Named hypothesis'). Lean: QOU/MassTheory/BridgeALoopValue.lean and MathlibExt/RankTwoCrossing.lean. The finite existence model has loop value squared equal to 4 (qFaithful_loopScalar_sq) and no quadratic (qFaithful_not_heckeCrossing). No chiral model with a generic loop value is built in Lean yet. Audit: docs/audits/2026-12-23-bridge-a-locality-and-independence.md. Beans qou-3ewg, qou-xp08.",
    },
  ],
});
