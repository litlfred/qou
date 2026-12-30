import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-trefoil-cinquefoil-channel",
  title:
    "Trefoil and cinquefoil on $\\Sigma_4$",
  lean: {
    ref: "qou:QOU.BringChiralCinquefoil.bring_trefoil_cinquefoil_channel",
    validation: "not_checked",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/bring_trefoil_cinquefoil_channel.py",
    witness: [
      "computations/bring-trefoil-cinquefoil-channel.witness.json",
    ],
  },
  uses: [
    "prop:torus-embeddable-complete",
    "prop:genus-maximal-descent",
  ],
  cites: [
    "bolza1887",
  ],
  tags: [
    "brings-surface",
    "torus-knot",
    "trefoil",
    "cinquefoil",
    "chirality",
    "zeta5",
    "quintic",
    "sqrt5",
    "seifert-genus",
    "S5",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Split under the owner card of 2026-12-29 (\"All 8, one PR, record reviews\"; RT-3 rank 3, bean qou-da6d). This label keeps the genus arithmetic; `lean.ref` moved to `bring_trefoil_cinquefoil_channel`. The Gauss sum is now `lem:quintic-gauss-sum-sqrt5`; the order-five orbit fact (`order_five_acts_trivially_on_three`) moved to `rem:bring-trefoil-cinquefoil-channel-interpretation`. The bundle `bring_trefoil_cinquefoil_channel_statement` stays in the sibling." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4, plus new Lean): item 2 keeps the orbit argument, now proved (`order_five_acts_trivially_on_three`); item 3 keeps the Gauss sum and its sign, now proved (`quintic_gauss_sum_eq_sqrt_five`, via $\\cos(2\\pi/5) = (\\sqrt5-1)/4$). The resolvent-weight match and the uniqueness of the quadratic subfield of $\\mathbb{Q}(\\zeta_5)$ (Galois theory, not in Lean) move to `rem:bring-trefoil-cinquefoil-channel-interpretation`. lean.ref names the bundle `bring_trefoil_cinquefoil_channel_statement`.",
    },
  ],
});
