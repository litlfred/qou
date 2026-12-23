import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:vacuum-ring-sqrt-q",
  title: "The standard rank-two braiding with a cup and a cap gives a square root of $q$",
  proofs: ["prf:vacuum-ring-sqrt-q"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.vacuum_ring_square_root",
    validation: "not_checked",
  },
  uses: ["def:snake-identity", "def:aether-parameter", "prop:quantum-observable-universe-exists", "prop:vacuum-ring-sqrt-q-criterion"],
  tags: ["vacuum-ring", "aether-ring", "braiding", "inertia", "ribbon"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "Proved, with the hypothesis made explicit that the braiding of the fundamental object is r c_q in a basis. Lean: MathlibExt/QuantumSL2/HalfTwist.lean (the cup slides past a third strand), and VacuumRingSqrtQCriterion.loopSquare_of_sqrt for item 3. The conjecture asked for t^2 = delta + 2 epsilon with delta the loop value. For a pair that satisfies the snake identity the loop value is -(q + q^-1), so the condition holds for d = -delta; for +delta it fails for the pair (Q, -17/4), where q = 4.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body:
        "Narrowed (owner card 2026-12-22 10:57Z, \"PR and narrow the conjecture\"; owner 10:59Z, \"We are supposed to work over quadratic extension of vacuum ring with q\"): the conjecture is now a condition on the vacuum ring, over any commutative ring: epsilon^2 = 1 and a unit t with t^2 = delta + 2 epsilon (over a domain, delta + 2 or delta - 2 a unit square), Lean class `VacuumRingLoopSquare`, no instance. prop:vacuum-ring-sqrt-q-criterion proves it equivalent, over any commutative ring (owner 11:19Z, \"And what not commring R?\"), to a unit square root of q in the aether ring `AetherExt K δ` (`vacuumRingSqrtQ_iff`), and shows the condition fails for the pair (Q, delta = -17/4), the loop value -A^2 - A^-2 at A = 2; that is not a ribbon model refuting the conjecture. For delta = A^2 + A^-2 the condition holds whenever A + A^-1 or A - A^-1 is a unit (independent review, 2026-12-22). Issue #17190.",
    },
    {
      kind: "note",
      date: "2026-12-16",
      body:
        "Owner Q1 Option 2 (#15279): relocated from Chapter I.1 to Chapter I.2 immediately after def:aether-parameter and aligned over the aether ring k_q = k[x]/(x^2 - \\delta x + 1) (removing the earlier prose conflation q \\in End(1)).",
    },
    {
      kind: "note",
      date: "2026-12-12",
      body:
        "Tracked by bean qou-6fmd: what proves, refutes or supersedes this conjecture. Lean class `VacuumRingSqrtQ`, no instance, over a generic commutative ring; it supplies the u of `ChainSymbolPremise` in `KinematicInertiaEquivalence.lean` (PR #13827, issue #13826), under which the one-strand chain mass equals u times the shell inertia.",
    },
  ],
});
