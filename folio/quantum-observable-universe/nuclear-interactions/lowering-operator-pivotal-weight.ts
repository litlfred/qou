import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lowering-operator-pivotal-weight",
  title: "The down-to-up operator has weight $q^{-2}$ on one leg, and $q^{-4}$ or $1$ on two",
  lean: { ref: "qou:QOU.Nuclear.NeutronTransitionLegs.dual_both_legs" },
  proofs: ["prf:lowering-operator-pivotal-weight"],
  uses: ["def:beta-decay-skein", "def:down-quark"],
  tags: ["beta-decay", "pivotal-element", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, beta-decay cluster). Lean, sorry-free, on function kernels: `NeutronTransitionLegs.ad_F`, `ad_E`, `ad_dual_F`, `one_leg`, `dual_both_legs` (a), `hermitian_both_legs` (b). The Lean operator `E` is the transpose of `F`, entry by entry." },
  ],
});
