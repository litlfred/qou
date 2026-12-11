import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:knot-indexed-convolution-grid",
  renamedFrom: ["prop:knot-indexed-convolution-grid"],
  title:
    "Placement of the algebraic knot-indexed convolutions at depth 0 of the bi-filtration grid",
  lean: {
    ref: "qou:QOU.BraidKnot.KnotIndexedConvolutionGrid.placement_depth",
    validation: "not_checked",
  },
  uses: [
    "def:hq-bi-filtration",
    "thm:jones-markov-trace",
    "prop:hoefsmit-seminormal-form",
  ],
  tracking: ["qou-55ub"],
  cites: [],
  tags: [
    "bi-filtration",
    "knot-indexed-convolution",
    "placement-table",
    "categorical-linking",
    "EW-interface-knot",
    "graded-mikusinski",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Kind changed proposition -> conjecture (owner card 2026-12-11, \"Apply all\"): the Lean placement_depth is a constant lookup table and proves nothing about the operations, so the result is not proved in the sense of the three-way rule. The argument is kept as the remark rem:knot-indexed-convolution-grid-argument. Formalisation bean qou-55ub.",
    },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `prop:vol-through-tau` from uses: the volume functor is cited in one row of the placement table; the depth-0 placement is proved by case analysis (Lean `existing_operations_depth_zero`) and does not use the factorisation through tau (owner: propagation runs both ways)." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:joint-galois-braid-action` from uses: the placement uses only the bi-filtration grid; commutation of the joint Galois and braid actions plays no role in it." },
  ],
});
