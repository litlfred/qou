import { proposition } from "../../schema/builders";

/**
 * Combiner recursion. With cv(A) := tr_M(beta_atom), adding one nucleon
 * multiplies the atom trace by w(A) = (z + d_{A-1}) P_nu(z): the new bond
 * factor times the new nucleon's trace. A corollary of the atom-trace
 * factorisation (QOU.Mass.AtomTraceFactorisation.tr_atomWord).
 */
export default proposition({
  label: "prop:operator-valued-combiner-convergence",
  title:
    "Combiner recursion: the Markov trace of the atomic braid " +
    "peels one nucleon at a time",
  proofs: ["prf:operator-valued-combiner-convergence"],
  uses: ["def:atomic-braid"],
  cites: ["jones1987"],
  defines: [],
  lean: {
    ref: "qou:QOU.Mass.CombinerRecursion.operator_valued_combiner_convergence",
  },
  tags: [
    "combiner",
    "binding-tower",
    "markov-trace",
    "atom-trace-factorisation",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Proved and restated as a proposition, owner card tap 22:28:45Z 2026-12-22, option \"Proposition, open the PR\" (issue #14939, qou-qkev). Lean: QOU.Mass.CombinerRecursion.tr_atomWord_succ (any braided tower), tr_atomWord_succ_colimit (Hecke colimit, any Markov trace family), tr_atomWord_telescope; a corollary of QOU.Mass.AtomTraceFactorisation.tr_atomWord. Superseded wording: the 2026-12-22 conjecture form (cv(A) := tr_M, with the single-crossing paragraph saying no LR-only weight models the join and no candidate was stated) and the earlier LR-multiplicity candidate weight; the old Lean class QOU.BraidKnot.OperatorValuedCombiner.WenzlAOperator, whose field was the recursion itself, is no longer the reference. The label prefix moved from conj: to prop:." },
    { kind: "status", date: "2026-12-22", body: "Restated with cv(A) := tr_M(beta_atom), owner card 11:01:22Z 2026-12-22, option \"Use the Markov trace tr_M\"; the single-crossing join is recorded in the statement and no candidate weight is preregistered, owner card 11:21:10Z, option \"Keep open, no test now\" (issue #14939, qou-qkev). The earlier candidate w(A) (LR multiplicities times the content-sum eigenvalue of the double braiding, computations/probes/peel_weight_combiner/PREREGISTRATION.md) modelled a double-braiding interface, not the single crossing the canonical word uses; the preregistered run stopped at step one (RESULT.md in the same directory)." },
    { kind: "status", date: "2026-12-15", body: "Candidate w(A) stated and preregistered (computations/probes/peel_weight_combiner/PREREGISTRATION.md) by owner card tap 17:27:56Z 2026-12-15, option \"Candidate formula, preregistered test\" (issue #14939). The exact test for A = 2, 3 has not been run; tracked by qou-qkev." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"which is not proved; the Lean class that states it has no instance.\"" },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-qkev. The Lean takes the boxed recursion as the class field WenzlAOperator.branching_recursion and only unwinds it by induction (hypothesis equals conclusion); cv(A) and w(A) are not defined from the atomic braid.",
    },
  ],
});
