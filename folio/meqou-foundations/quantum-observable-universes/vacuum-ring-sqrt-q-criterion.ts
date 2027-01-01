import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-ring-sqrt-q-criterion",
  title: "When the aether ring contains a square root of $q$",
  lean: {
    ref: "qou:QOU.Observations.VacuumRingSqrtQCriterion.vacuum_ring_root_criterion",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "cor:vacuum-ring"],
  proofs: ["prf:vacuum-ring-sqrt-q-criterion"],
  cites: ["kauffman1987"],
  tracking: ["qou-6fmd"],
  tags: ["vacuum-ring", "aether-ring", "ribbon", "square-root", "kauffman-bracket"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Machine-checked (lean-direct, `0` `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` only) over the canonical aether ring `AetherExt K δ` (owner ruling 2026-12-17) in `QOU/Observations/VacuumRingSqrtQCriterion.lean`: `one_add_sq`, `sub_one_sq`, `qRoot_relation`, `sqrt_of_loopSquare`, `loopSquare_of_sqrt`, `exists_mul_self_eq_qRoot_iff` (any commutative ring), `loopSquare_iff_of_isDomain`, `qRoot_isUnit`, `vacuumRingSqrtQ_iff`, `kauffman_add_two`, `kauffman_sub_two`, `kauffman_root`, `not_loopSquare_at_A_two`, `not_vacuumRingSqrtQ_at_A_two`. Owner card 2026-12-22 10:57Z, \"PR and narrow the conjecture\"; owner 10:59Z, \"We are supposed to work over quadratic extension of vacuum ring with q\"; owner 11:19Z, \"And what not commring R?\". Issue #17190.",
    },
  ],
});
