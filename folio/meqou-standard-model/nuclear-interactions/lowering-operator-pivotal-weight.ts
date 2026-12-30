import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lowering-operator-pivotal-weight",
  title: "The down-to-up operator has weight $q^{-2}$ on one leg, and $q^{-4}$ or $1$ on two",
  lean: { ref: "qou:QOU.Nuclear.NeutronTransitionLegs.lowering_operator_every_item" },
  proofs: ["prf:lowering-operator-pivotal-weight"],
  uses: ["def:beta-decay-skein", "def:down-quark"],
  tags: ["beta-decay", "pivotal-element", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.NeutronTransitionLegs.lowering_operator_every_item (QOU/Nuclear/LoweringOperatorEveryItem.lean); before, it named dual_both_legs only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, beta-decay cluster). Lean, sorry-free, on function kernels: `NeutronTransitionLegs.ad_F`, `ad_E`, `ad_dual_F`, `one_leg`, `dual_both_legs` (a), `hermitian_both_legs` (b). The Lean operator `E` is the transpose of `F`, entry by entry." },
  ],
});
