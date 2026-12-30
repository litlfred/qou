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
    "meqou-standard-model:prop:koide-fibre-generation-weight",
    "sec:introduction-named-choices",
    "thm:jones-markov-trace",
    "prose:intro-sm-completeness-synopsis",
    "meqou-annexes:thm:qou-operator-exhaustion-vs-physics-sm",
    "meqou-annexes:thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "meqou-annexes:conj:physics-sm-completeness-against-qou",
    "meqou-annexes:prop:colour-strand-count",
    "meqou-annexes:prop:even-strand-generation",
    "meqou-annexes:prop:hypercharge-fermat-cubic",
    "meqou-standard-model:prop:three-generations-even-ladder",
    "meqou-annexes:prop:quark-top-row-from-weight-symmetry",
    "prop:transcription-fibre-rank-two",
    "meqou-standard-model:def:photon",
    "meqou-empirics:conj:alpha-em-two-loop-bloch-schwinger",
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
    { kind: "status", date: "2026-12-24", body: "Plain-voice external-audience refresh syncing intro-key-results.md with ACCURACY.md Refresh #4 (accuracy-headlines.witness.json Liquid keys: EW dashboard m_H/M_W/sin^2 theta_W/1/alpha, 9.87 ppm 2,542-nuclide relativistic lattice rest-mass atlas, 4/4 dipole polarizabilities, solar r-process peaks A=80/130/196, hypernuclei + 2.06 M_sun neutron stars, BBN Y_p / CMB r_s(z_*) / EWPT T_c / GW150914 ringdown) and the 10-choice N-table (all existing links, Liquid keys, and epistemic caveats preserved verbatim)." },
    { kind: "status", date: "2026-12-23", body: "computation.status verified -> experimental: the witness records no check that could fail (work item qou-vfy1). Owner card tap 07:11:21Z 2026-12-23, verbatim option \"Relabel both as experimental\" on \"Relabel two 'verified' compute results whose witness checks nothing?\"." },
  ],
});
