import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-indexed-convolution-grid-hoefsmit",
  renamedFrom: ["conj:knot-indexed-convolution-grid-hoefsmit"],
  title: "Placement of the Hoefsmit pairing at depth 0 of the bi-filtration grid",
  uses: [
    "prop:knot-indexed-convolution-grid",
    "def:hq-bi-filtration",
    "prop:hoefsmit-seminormal-form",
  ],
  cites: ["hoefsmit1974"],
  tags: ["bi-filtration", "knot-indexed-convolution", "placement-table", "hoefsmit", "seminormal-form"],
  proofs: ["prf:knot-indexed-convolution-grid-hoefsmit"],
  lean: { ref: "qou:QOU.MassTheory.HoefsmitPairingPlacement.knot_indexed_convolution_grid_hoefsmit" },
  authorNotes: [
    { kind: "note", date: "2026-12-19", body: "lean.ref re-pointed from the definition `QOU.BraidKnot.SeminormalRationalField.ratData` to the theorem this block states, `QOU.MassTheory.HoefsmitPairingPlacement.knot_indexed_convolution_grid_hoefsmit` (PR 15481; requested for the PR 13447 proved-result gate, which needs a ref to a theorem). The theorem proves that every seminormal entry and the Hoefsmit pairing lie in any subring containing q, q^{-1} and the inverses of 1 - q^m: placement depth 0. `ratData` remains the concrete rational form over RatFunc Q." },
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (issue #14945, class-B braid pullback; bean qou-55ub). Owner card tap 17:32:25Z 2026-12-15, verbatim option \"That, plus bin refuted blocks\" on \"Open a draft math PR proving the four new braid lemmas from the table?\" (thread \"Pull back the other mixed-language conjectures\"). Lean: `QOU.BraidKnot.SeminormalRationalField.ratData` (Hoefsmit's data over RatFunc ℚ at q = X), `qpow2_ne_one`, `hd`; the relations are `QOU.BraidKnot.SeminormalGeneral.gen_sq`, `gen_braid`, `gen_comm`. That this representation is the irreducible of shape λ is cited from Hoefsmit, not formalised here." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status: \"A Lean proof needs the rational form of the seminormal matrices, which is not yet formalised.\" (Superseded 2026-12-15: the rational form is now formalised.)" },
  ],
});
