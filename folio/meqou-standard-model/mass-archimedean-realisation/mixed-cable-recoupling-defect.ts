import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mixed-cable-recoupling-defect",
  lean: {
    ref: "qou:QOU.StandardModel.N18Recoupling.mixed_cable_every_item",
    validation: "leanok",
  },
  title: "Recoupling through the hook cable: forced weights and the exact defect of the scalar cut",
  uses: ["meqou-foundations:def:aether-parameter", "rem:mtower-assumed-principles"],
  cites: ["kirillov-reshetikhin1989", "kauffman-lins1994", "temperley-lieb1971"],
  proofs: ["prf:mixed-cable-recoupling-defect"],
  tags: ["mass-tower", "temperley-lieb", "recoupling", "extensivity"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.StandardModel.N18Recoupling.mixed_cable_every_item (QOU/StandardModel/MixedCableEveryItem.lean); before, it named one item only. The recoupling F is now an array and the glued trace is the sum of a_i F_ij b_j F_ji. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Narrative for `QOU/StandardModel/N18MixedCableRecouplingDefect.lean` (owner, 2026-12-17, verbatim: 'add narrative for lean'). Items map to `tl_recoupling_weights` (1), `recoupling_sq` (2), `glued_trace_eq`, `mixed_cable_defect` (3), `mixed_cable_multiplicative_iff` (4), `central_piece_balanced` (5), `generator_site_trace`, `generator_site_defect` (6), `reaction_defect`, `defect_coefficient_forms` (7); `glued_trace_eq_hookF` bridges to `MathlibExt.QuantumSixJ.hookF`. 0 sorry; `mixed_cable_defect` carries Classical.choice through `ring` on a numeral. Named choice N18 stays counted for slot levels; no production formula glues through a mixed cable (grep census, not a proof of absence). Record: docs/audits/2026-12-17-n18-mixed-cable-recoupling-defect.md.",
    },
  ],
});
