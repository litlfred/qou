import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:staircase-shell-weight",
  title: "The staircase block has Markov trace zero at $z = q^3/(q^2+1)$",
  tags: ["staircase-partition", "magic-numbers", "markov-weight", "sigma-shell"],
  uses: [
    "def:staircase-partition",
    "prop:markov-weight-vanishing-order",
    "prop:y-lambda-closed-form-wenzl-bridge",
  ],
  lean: { ref: "qou:QOU.Transcendental.MassTheory.StaircaseShellWeight.shell_expression_eq_zero" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Replaces the former conj:sigma-shell-from-beta-chain-derivation (shell magnitude C y |chi| / |tr| on the staircase block); audit verdict FALSE of 2026-11-28 (conjecture-audit-M2). Lean QOU/Transcendental/MassTheory/StaircaseShellWeight.lean: magic_triangular_iff (part 1), staircase_weight_eq_zero and shell_expression_eq_zero (part 2). It excludes the staircase construction only; other definitions of a shell term are not touched. Literature: the vanishing on three rows is the known two-row support of the Markov trace at this z (Wenzl 1988, Jones 1987); the count of staircases is a finite check.",
    },
  ],
});
