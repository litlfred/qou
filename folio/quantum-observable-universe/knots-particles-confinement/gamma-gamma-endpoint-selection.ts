import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gamma-gamma-endpoint-selection",
  title: "Endpoint confinement and two-photon selection across baryon, lepton, and Hopf-meson channels",
  lean: {
    ref: "qou:QOU.Confinement.gamma_gamma_endpoint_selection_full",
    validation: "not_checked",
  },
  uses: [
    "def:q-step",
    "def:photon",
    "def:borromean-baryon",
    "prop:lepton-meson-torus-knot-dictionary",
    "def:confined-particle",
    "def:collision-transition",
    "prop:photon-pair-cubic",
    "def:categorical-meson",
  ],
  tags: [
    "confinement",
    "gamma-gamma",
    "tunnelling",
    "meson",
    "hopf-link",
    "borromean",
    "photon",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Lean ref repointed from the library capstone, stated only for $1 < q \\le 23/20$ at the Markov weights, to QOU.Confinement.gamma_gamma_endpoint_selection_full (gamma-gamma-endpoint-selection.lean), which collects the library results at the ranges the statement gives: full-twist invariance, the Borromean criterion for every unit q, the $V^k$ table at any weight with $y_{(2,1)} > 0$, the lepton zero-character locus and the Hopf mesons for every $q > 0$, $\\sigma_0^{-2}\\sigma_1$ for $q > 1$, and the superseded $T(2,5)$ word. Not collected: blockwise-conjugation invariance as a conjunct (proved in the library as reading3Confined_conj_iff), and the non-existence of a scalar two-photon factorisation of a single $\\Delta_3$; the neutral two-photon identities enter only for $1 < q \\le 23/20$." },
  ],
});
