import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tau-assignment-tower-square",
  title: "Proof of the $\\tau$-assignment tower square",
  of: "prop:tau-assignment-tower-square",
  uses: [
    "prop:tau-assignment-tower-square",
    "thm:jones-markov-trace",
    "prop:coxeter-parabolic-transversal",
  ],
  cites: ["jones1987", "kassel1995"],
  lean: {
    ref: "qou:QOU.Machinery.HeckeGeneral.tauAssignment_tower_square",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved verbatim from prose): **Formal counterpart.** Items 1 to 5, with the non-injectivity on the cokernel at $H_4$, are the conjuncts of `tauAssignment_tower_square`. The general-Coxeter part of the second paragraph is formalised in the declarations that follow: pair dependence at $A_3$ in `tauAssignment_pair_dependent`; coherence along diagram automorphisms and conjugation in `tauAssignment_diagram_coherent` and `tauAssignment_conj_coherent`; the swap in `tauAssignment_swap_no_target_transition`; naturality on the groupoid in `tauAssignmentNat` and `tauAssignmentGroupoidNat`; and pasting and the trace on orbits in `tauAssignment_paste` and `cellMarkovTrace_pairCoherent`." },
  ],
});
