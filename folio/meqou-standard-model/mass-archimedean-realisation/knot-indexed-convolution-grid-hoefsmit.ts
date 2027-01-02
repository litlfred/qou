import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-indexed-convolution-grid-hoefsmit",
  renamedFrom: ["conj:knot-indexed-convolution-grid-hoefsmit"],
  title: "Placement of the Hoefsmit pairing at depth 0 of the bi-filtration grid",
  uses: [
    "prop:knot-indexed-convolution-grid",
    "meqou-geometry-and-mass:def:hq-bi-filtration",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
  ],
  cites: ["hoefsmit1974"],
  tags: ["bi-filtration", "knot-indexed-convolution", "placement-table", "hoefsmit", "seminormal-form"],
  proofs: ["prf:knot-indexed-convolution-grid-hoefsmit"],
  lean: { ref: "qou:QOU.BraidKnot.HoefsmitEveryItem.hoefsmit_grid_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnot.HoefsmitEveryItem.hoefsmit_grid_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21301." },
    { kind: "status", date: "2026-12-24", body: "The last step is now proved in Lean (PR 18723, issue #18722): `seminormalRepEndOf_eq_conj_seminormalRep`, `seminormalRep_surjective`, `trace_seminormalRep` and `ratData_surjective` in `BraidKnotOctonion/SeminormalCouplingFree.lean`. All couplings with the same products give conjugate representations, onto the endomorphisms, with the character of the shape. This supersedes \"cited from Hoefsmit, not formalised here\" in the note of 2026-12-15; hoefsmit1974 stays cited for the scaling. Text changed on the owner's card of 2026-12-24." },
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (issue #14945, class-B braid pullback; bean qou-55ub). Owner card tap 17:32:25Z 2026-12-15, verbatim option \"That, plus bin refuted blocks\" on \"Open a draft math PR proving the four new braid lemmas from the table?\" (thread \"Pull back the other mixed-language conjectures\"). Lean: `QOU.BraidKnot.SeminormalRationalField.ratData` (Hoefsmit's data over RatFunc ℚ at q = X), `qpow2_ne_one`, `hd`; the relations are `QOU.BraidKnot.SeminormalGeneral.gen_sq`, `gen_braid`, `gen_comm`. That this representation is the irreducible of shape λ is cited from Hoefsmit, not formalised here." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status: \"A Lean proof needs the rational form of the seminormal matrices, which is not yet formalised.\" (Superseded 2026-12-15: the rational form is now formalised.)" },
  ],
});
