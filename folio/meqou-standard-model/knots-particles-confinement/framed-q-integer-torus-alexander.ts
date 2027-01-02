import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:framed-q-integer-torus-alexander",
  title: "Differences of framed $q$-integers are the Alexander polynomials of the $(2, 2n+1)$ torus knots",
  lean: { ref: "qou:QOU.BraidsAndKnots.QIntegerAlexanderTorus.framed_q_integer_every_item",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:q-step", "meqou-foundations:prop:one-variable-alexander-torus"],
  cites: ["rolfsen", "lickorish1997"],
  proofs: ["prf:framed-q-integer-torus-alexander"],
  tags: ["q-integer", "alexander-polynomial", "torus-knot", "trefoil", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidsAndKnots.QIntegerAlexanderTorus.framed_q_integer_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21258." },
    { kind: "status", date: "2026-12-27", body: "Bean qou-evtw. lean.ref now names one theorem that states every item, in lean/QCalculus/QIntegerAlexanderTorus.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/QIntegerAlexanderTorus.lean (namespace QOU.BraidsAndKnots.QIntegerAlexanderTorus), no sorry and no axiom. Part 1 is framedQInt_sub_eq_alexanderTorus2 (lean.ref); part 2 is one_add_mul_alexanderTorus2, one_add_mul_alexanderTorus2_odd and one_add_mul_framedQInt_sub; part 3 is alexanderTorus2_bar_symm; part 4 is alexanderTorus2_trefoil and alexanderTorus2_five_one. framedQInt_sub_eq_zero_iff_alexander_root is the immediate consequence noted after the statement. The Lean defines alexanderTorus2 as the polynomial sum; that it is the Alexander polynomial of T(2,m) is prop:one-variable-alexander-torus-links (MathlibExt.AlexanderOneVariable.isAlexander_torus, bean qou-t2ax)." },
  ],
});
