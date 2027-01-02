import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:staircase-shell-weight",
  title: "The staircase block has Markov trace zero at $z = q^3/(q^2+1)$",
  tags: ["staircase-partition", "magic-numbers", "markov-weight", "sigma-shell"],
  uses: [
    "def:staircase-partition",
    "prop:markov-weight-vanishing-order",
    "meqou-foundations:prop:wenzl-markov-trace-weights",
  ],
  lean: { ref: "qou:QOU.MassTheory.StaircaseShellWeight.staircase_shell_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.MassTheory.StaircaseShellWeight.staircase_shell_every_item (QOU/MassTheory/StaircaseShellEveryItem.lean); before, it named shell_expression_eq_zero only. The field of the earlier version is now a commutative ring in which q^2 + 1 is a unit. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    {
      kind: "note",
      date: "2026-12-27",
      body: "(Superseded 2026-12-28.) Replaces the former conj:sigma-shell-from-beta-chain-derivation (shell magnitude C y |chi| / |tr| on the staircase block); audit verdict FALSE of 2026-11-28 (conjecture-audit-M2). Lean QOU/MassTheory/StaircaseShellWeight.lean: magic_triangular_iff (part 1), staircase_weight_eq_zero and shell_expression_eq_zero (part 2). It excludes the staircase construction only; other definitions of a shell term are not touched. Literature: the vanishing on three rows is the known two-row support of the Markov trace at this z (Wenzl 1988, Jones 1987); the count of staircases is a finite check.",
    },
  ],
});
