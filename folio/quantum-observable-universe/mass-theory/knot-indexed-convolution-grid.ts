import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:knot-indexed-convolution-grid",
  tracking: ["qou-55ub"],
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
      body: "Kind changed proposition -> conjecture (owner card 2026-12-11, \"Apply all\"): the Lean placement_depth is a constant lookup table and proves nothing about the operations, so the result is not proved in the sense of the three-way rule. The argument is kept in the proof block `prf:knot-indexed-convolution-grid` (the merge with origin/main kept main's block, so the planned label rem:knot-indexed-convolution-grid-argument was not created). Formalisation bean qou-55ub.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-55ub. The Lean placement_depth is a def on an enum and its only theorem is rfl on that lookup table, which cannot back a proved result. The narrative argument (values stay in Q(q)) appears sound; the bean asks for its Lean formalisation, after which the block returns to a proposition.",
    },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `prop:vol-through-tau` from uses: the volume functor is cited in one row of the placement table; the depth-0 placement is proved by case analysis (Lean `existing_operations_depth_zero`) and does not use the factorisation through tau (owner: propagation runs both ways)." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:joint-galois-braid-action` from uses: the placement uses only the bi-filtration grid; commutation of the joint Galois and braid actions plays no role in it." },
  ],
});
