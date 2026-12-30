import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gamma-gamma-endpoint-selection",
  title: "Endpoint confinement and two-photon selection across baryon, lepton, and Hopf-meson channels",
  lean: {
    ref: "qou:QOU.Confinement.gamma_gamma_endpoint_selection_full",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:q-step",
    "def:photon",
    "def:borromean-baryon",
    "def:lepton-meson-torus-knot-dictionary",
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
    { kind: "status", date: "2026-12-08", body: "Lean ref QOU.Confinement.gamma_gamma_endpoint_selection_full (gamma-gamma-endpoint-selection.lean) states every clause at the ranges the statement gives: invariance under equal block characters, blockwise conjugation and the full twist; the Borromean criterion for every unit q; the $V^k$ table, islands, endpoint runs and empty stepwise selection over any ordered commutative ring whenever $0 < h^2$ and $10h^2 \\le 1$ (vertexChain_package_ring), with $1 < q \\le 23/20$ as one instance; the lepton zero-character locus; no scalar two-photon factorisation of $\\Delta_3$ on the three blocks (electron_not_two_photon) and the Temperley--Lieb one for $q \\ne 1$; the neutral two-photon identities in every algebra over a commutative ring with $\\sigma_0^2 = h\\sigma_0 + 1$, for every $b$ with $(1+h^2)b = -h$ (two_photon_neutral_ring); the Hopf mesons and their stabilisations. The three block identities for $\\Delta_3$ are hypotheses: the Wedderburn decomposition of $H_3(q)$ itself is not formalised. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
