import { introduction } from "../../schema/builders";

// §0.1 Key results (owner card 2026-12-01, A2 + A3 + timeless-present voice
// directive): plain-English mathematical and empirical outcomes with unit-free
// comparisons and natural epistemic status, separated from the unheaded lead.
export default introduction({
  label: "prose:intro-key-results",
  renamedFrom: ["sec:introduction-overview-key-results"],
  // Plain, intuition-first voice (owner 2026-12-04); checked by skills/local/plain-voice.md.
  tags: ["introduction", "plain-voice"],
  cites: ["codata2022"],
  uses: [
    "prose:accuracy-dashboard",
    "meqou-standard-model:prop:koide-fibre-generation-weight",
    "sec:introduction-named-choices",
    "thm:jones-markov-trace",
    "prose:intro-sm-completeness-synopsis",
    "meqou-annexes:thm:qou-operator-exhaustion-vs-physics-sm",
    "meqou-annexes:thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "meqou-annexes:conj:physics-sm-completeness-against-qou",
    "prop:split-bundle-five-unique",
    "meqou-annexes:prop:even-strand-generation",
    "prop:levi-grading-fermat-cubic",
    "meqou-standard-model:prop:three-generations-even-ladder",
    "meqou-annexes:prop:quark-top-row-from-weight-symmetry",
    "prop:transcription-fibre-rank-two",
    "meqou-standard-model:def:photon",
    "meqou-empirics:def:alpha-em-two-loop-bloch-schwinger",
    "meqou-empirics:def:lepton-equipartition",
    "meqou-empirics:def:muon-lepton-relation",
    "meqou-empirics:def:cottingham-np-split",
    "meqou-empirics:ident:type-b-higgs-pole-split",
    "meqou-empirics:ident:electroweak-vev-fixed-point",
    "meqou-empirics:def:pion-length-scale-maps",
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
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager: \"Correct two introduction pages on Bring's surface: the axioms leave the genus free, and choices fix genus 4 (now they say 'force g at least 1' and 'proved')?\" \"Yes, correct both (Recommended)\". Reasons: docs/audits/2027-01-02-genus-from-the-braid-clock.md, section 7." },
    { kind: "status", date: "2027-01-01", body: "Mission 8 nuclear figures and the r-process peaks relabelled as comparisons, not derived: they rest on an imported Strutinsky smoothing (order 4, width 6/5 hbar omega_0, two selected parameters). Owner card tap 16:46:30Z 2027-01-01, verbatim option \"Move them to comparisons\". No value changed." },
    { kind: "status", date: "2026-12-31", body: "Synced intro-key-results.md with post-Train-8 accuracy-dashboard.md (719d467b443) and N5 calibration wording (593f2b63f1f): updated m_mu to Route-III Dedekind-eta screened (+0.41 ppb / 0.017 sigma, keeping unscreened 211 ppb caveat), Delta m_np to Pathway A1 (+35.4 eV / 0.038 ppm m_n, conditional on Cottingham + Type-B splits) + tau_n (878.26 s, 0.28 sigma), 2,542-nuclide atlas to Mission 8 zero-fit (8.16 ppm rest mass, 0.0941% binding, 1.34 MeV RMS A>=50, conditional decays), Pion-Compton NN scattering lengths (a_t, a_s), 12-digit a_e, 15-digit H 1S-2S, 9-channel Gamma_H, and explicit external-formula caveats; replaced 'fits hypernuclei' with 'matches hypernuclei'." },
    { kind: "status", date: "2026-12-24", body: "Plain-voice external-audience refresh syncing intro-key-results.md with ACCURACY.md Refresh #4 (accuracy-headlines.witness.json Liquid keys: EW dashboard m_H/M_W/sin^2 theta_W/1/alpha, 9.87 ppm 2,542-nuclide relativistic lattice rest-mass atlas, 4/4 dipole polarizabilities, solar r-process peaks A=80/130/196, hypernuclei + 2.06 M_sun neutron stars, BBN Y_p / CMB r_s(z_*) / EWPT T_c / GW150914 ringdown) and the 10-choice N-table (all existing links, Liquid keys, and epistemic caveats preserved verbatim)." },
    { kind: "status", date: "2026-12-23", body: "computation.status verified -> experimental: the witness records no check that could fail (work item qou-vfy1). Owner card tap 07:11:21Z 2026-12-23, verbatim option \"Relabel both as experimental\" on \"Relabel two 'verified' compute results whose witness checks nothing?\"." },
  ],
});
