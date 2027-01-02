import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager: \"Repair the tau-decay page (wrong theorem cited, two conditions missing) and the beta-decay page (a false condition, a claim that is too wide)?\" \"Yes, repair both (Recommended)\". The Lean bundle now also gives the determinant of $T_{mix}$; the formula of the proof for a product of matrices is chain_of_scalar, applied to delta_beta_scalar and delta_beta_scalar_nn. Proved by hand only, not in Lean: that (1, -h) is the only pair for the inverse crossing, the remarks on the coefficient rings, and that the mixed weight is not a group element for q different from 1 and -1. Texts and reasons: docs/audits/2027-01-02-weak-vertex-repairs-and-genus-four-pair.md." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration beta_decay_transfer_matrix proves the traces and determinants of the three crossing matrices $T_{pp}, T_{nn}, T_{mix}$, the equal-spacing identity $T_{mix} - T_{nn} = T_{pp} - T_{mix}$, and (theorem delta_beta_scalar) that this common difference is the scalar matrix $\\tfrac12(q - q^{-1})\\mathbb{I}$, stated fraction-free as $2\\Delta_\\beta = (q - q^{-1})\\mathbb{I}$. The opening paragraph, outside the italic statement, models beta decay by inserting $T_{3,5}$; no relation between that insertion and $\\Delta_\\beta$ is formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:beta-decay-transfer-matrix",
  title:
    "Beta decay as a universal matrix-valued polynomial in $q$",
  tags: [
    "beta-decay",
    "transfer-matrix",
    "polynomial",
    "q-deformed",
    "skein",
    "hecke",
    "universal",
    "matrix",
  ],
  lean: { ref: "qou:QOU.Archimedean.BetaDecayTransfer.beta_decay_transfer_matrix",
    validation: "not_checked",
  },
  uses: ["prop:skein-polynomial-transfer-matrix", "def:beta-decay-skein"],
});
