import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tau-leptonic-universality",
  title:
    "Lepton universality from the $T_{3,5}$ weak vertex",
  tags: [
    "tau-decay",
    "lepton-universality",
    "weak-vertex",
    "branching-ratio",
    "hecke-algebra",
    "markov-trace",
    "T35",
    "factorized-model",
  ],
  lean: { ref: "qou:QOU.Archimedean.tau_leptonic_universality_real",
    validation: "not_checked",
  },
  uses: ["meqou-standard-model:prop:lepton-continuant-recurrence", "meqou-standard-model:rem:force-knot-identification"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager: \"Repair the tau-decay page (wrong theorem cited, two conditions missing) and the beta-decay page (a false condition, a claim that is too wide)?\" \"Yes, repair both (Recommended)\". The cited theorem is the case of the real logarithm. The algebraic identity behind it, tau_leptonic_universality, holds over any ordered commutative ring. In Lean the shared factor weakVertexTraceSq is one nonzero number; it stands for the constant $C$ times the squared trace, and its relation to the trace is the assumption of the model. The path in the 2026-08-07 note below is an old one. Texts and reasons: docs/audits/2027-01-02-weak-vertex-repairs-and-genus-four-pair.md." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`lean/QOU/Archimedean/tau_leptonic_universality.lean` uses " +
        "`Real.log`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
