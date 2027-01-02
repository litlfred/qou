import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:germ-commutator-q-curvature",
  title:
    "Germ-commutator of two observations equals the $q$-curvature on the loop",
  uses: [
    "def:probe-increment",
    "speculative-open-problems:def:q-flat-connection",
    "rem:two-observer-parallelogram",
  ],
  proofs: ["prf:germ-commutator-q-curvature"],
  lean: {
    ref: "qou:QOU.LocalQ.germ_commutator_q_curvature",
  },
  tags: [
    "observation",
    "q-connection",
    "curvature",
    "local-substrate",
    "substrate-parameter",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "Item (b) of the Lean `germ_commutator_q_curvature` is short: under the fixed-increment hypotheses the curvature reduces to `ab − ba` by substitution, and `[1 + a, 1 + b] = [a, b]` is a noncommutative-ring identity. Item (a), the structure equation and the annihilation of doubly flat sections, is the substantive part, so the block is not marked trivial. Caveat recorded under the RT-3 rank-3 review (owner card 2026-12-29); bean qou-da6d." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.LocalQ.germ_commutator_q_curvature. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
    {
      kind: "note",
      date: "2026-06-16",
      body: "Route 2a of the local-q programme (docs/scope/2026-06-16-local-q-evolution-routes.md): promotes the two-observer-parallelogram δq(p) to the q-curvature 2-form. Lean is self-contained over an abstract non-commutative ring, build-verified sorry-free (v4.24.0) via lean-direct against the restored lake-cache oleans. The identity [δq₁,δq₂]=F_q is unconditional (verified over an abstract ring); since 2026-12-08 F_q is also proved equal to the curvature K = σ₂(A₁)A₂ − σ₁(A₂)A₁ of the pair of q-flat connections ∇ᵢ = τᵢ − (1+δqᵢ), K being characterised by the structure equation (commutator_eq_qflat_curvature, QFlatPair.structure_equation). The def:q-flat-connection cone is conjecture-free (def↔def with q-local-system), so uses[] records it without demoting the verified proposition.",
    },
  ],
});
