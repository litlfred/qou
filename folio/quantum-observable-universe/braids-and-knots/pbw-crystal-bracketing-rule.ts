import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:pbw-crystal-bracketing-rule",
  title: "The bracketing rule for $\\tilde f_i$ on PBW monomials of a simply braided word",
  lean: { ref: "qou:QuantumWeight.PBWCrystal.Bracketing.theorem_4_5",
    validation: "not_checked",
  },
  cites: ["salisbury-schultze-tingley2017"],
  proofs: ["prf:pbw-crystal-bracketing-rule"],
  tags: ["crystal-graph", "pbw-basis", "quantum-group", "lusztig-braid-action", "kashiwara-operators"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/PBWCrystal/SimplyBraided.lean (on PBWCrystal/Bracketing.lean and PBWCrystal/Saito.lean), no sorry and no axiom. QuantumWeight.PBWCrystal.Bracketing.theorem_4_5 is the whole statement: the first conjunct is the congruence, the second the uniqueness. Hypotheses: PosDef, Laced, Good, AtZero, KashiwaraOps for every i, Long C w (reduced word of w0), Simply C i w L. The bracket string is brackets, the rule is rule (Block.eps, Block.phi with toNat, Block.act); the combinatorial half is chain, the algebraic half is QuantumWeight.PBWCrystal.Lusztig.transition and QuantumWeight.PBWCrystal.Lusztig.f_PP. Notation follows thm:saito-pbw-crystal-basis (PR 20522): once that block is on main, this block should follow it and use it." },
  ],
});
