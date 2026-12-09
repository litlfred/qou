import { table } from "../../schema/builders";

/**
 * Term-by-term reader-facing ledger of all 27 gauge-invariant operator terms of
 * the massive-neutrino Standard Model Lagrangian L_SM (25 minimal renormalizable
 * massless-nu monomials + 2 right-handed / seesaw neutrino terms) and the 26
 * Dirac-nu (+2 Majorana = 28) free parameters they carry, evaluated at the
 * proton-pinned q_0^{(p)} = 1.109978582751380808.
 */
export default table({
  label: "tbl:intro-sm-26-parameters",
  title:
    "Term-by-term derivation status of the 27-term Standard Model Lagrangian and its 26 parameters (including massive neutrinos)",
  uses: [
    "app:standard-model",
    "prose:sm-params-intro",
    "def:three-calibration-discipline",
    "rem:epistemic-status-of-calibrations",
    "def:gauge-action-groupoid",
    "conj:sm-gauge-truncation",
    "prop:transcription-fibre-rank-two",
    "prop:colour-strand-count",
    "prop:confinement-sdp",
    "prop:even-strand-generation",
    "prop:fermi-pair-wedge",
    "prop:strand-slot-separates-gen1",
    "prop:strand-count-from-bring",
    "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
    "prop:bring-twist-flips-hypercharge",
    "prop:hecke-sign-channel-is-fermi",
    "conj:sm-colour-stabilizer-action",
    "prop:categorical-proton-unique",
    "prop:neutral-lepton-fixes-charges",
    "prop:hypercharge-fermat-cubic",
    "conj:weinberg-angle-categorical",
    "conj:weak-axial-cabibbo-cayley",
    "prop:odd-strands-force-chirality",
    "prop:tau-leptonic-universality",
    "prop:em-coupling-fixed-point",
    "conj:alpha-em-two-loop-bloch-schwinger",
    "conj:electroweak-higgs-torus-link-triplet",
    "conj:electroweak-vev-fixed-point",
    "prop:koide-fibre-generation-weight",
    "conj:muon-lepton-relation",
    "thm:muon-n5-connector-and-frechet",
    "conj:type-b-higgs-pole-split",
    "conj:decay-energy-scale",
    "conj:borromean-diquark-quadrupole-split",
    "chap:observations",
    "prose:accuracy-dashboard",
    "sec:introduction-named-choices",
  ],
  cites: ["codata2022", "pdg2024", "flag2024"],
  tags: ["introduction", "standard-model", "lagrangian", "parameters", "summary-table"],
});
