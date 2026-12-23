import { introduction } from "../../schema/builders";

// §0.1 Key results (owner card 2026-12-01, A2 + A3 + timeless-present voice
// directive): plain-English mathematical and empirical outcomes with unit-free
// comparisons and natural epistemic status, separated from the unheaded lead.
export default introduction({
  label: "prose:intro-key-results",
  renamedFrom: ["sec:introduction-overview-key-results"],
  // Plain, intuition-first voice (owner 2026-12-04); checked by skills/local/plain-voice.md.
  tags: ["introduction", "plain-voice"],
  uses: [
    "prose:accuracy-dashboard",
    "prop:koide-fibre-generation-weight",
    "sec:introduction-named-choices",
    "thm:jones-markov-trace",
    "prose:intro-sm-completeness-synopsis",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "conj:physics-sm-completeness-against-qou",
    "prop:colour-strand-count",
    "prop:even-strand-generation",
    "prop:hypercharge-fermat-cubic",
    "prop:three-generations-even-ladder",
    "prop:quark-top-row-from-weight-symmetry",
    "prop:transcription-fibre-rank-two",
    "def:photon",
    "conj:alpha-em-two-loop-bloch-schwinger",
  ],
  // Accuracy figures in the .md are Liquid references into this file, which the
  // scorecard generator writes from the same witnesses as ACCURACY.md (issue #10853).
  computation: {
    engine: "python+mpmath",
    status: "experimental",
    script: "scripts/generate-accuracy-scorecard.py",
    witness: "computations/accuracy/accuracy-headlines.witness.json",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "computation.status verified -> experimental: the witness records no check that could fail (work item qou-vfy1). Owner card tap 07:11:21Z 2026-12-23, verbatim option \"Relabel both as experimental\" on \"Relabel two 'verified' compute results whose witness checks nothing?\"." },
  ],
});
