import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:knot-indexed-convolution-grid-hoefsmit",
  tracking: ["qou-55ub"],
  title: "Placement of the Hoefsmit pairing at depth 0 of the bi-filtration grid",
  uses: [
    "prop:knot-indexed-convolution-grid",
    "def:hq-bi-filtration",
    "prop:hoefsmit-seminormal-form",
  ],
  cites: ["hoefsmit1974"],
  tags: ["bi-filtration", "knot-indexed-convolution", "placement-table", "hoefsmit", "seminormal-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status: \"A Lean proof needs the rational form of the seminormal matrices, which is not yet formalised.\"" },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:knot-indexed-convolution-grid (bean qou-55ub, fill-lean wave): the trace and coupling items are proved in Lean there; this item needs the seminormal representation with rational entries (Hoefsmit's rescaled form), i.e. a Lean statement about matrix entries, and stays a conjecture tracked by qou-55ub.",
    },
  ],
});
