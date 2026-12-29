import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-trefoil-cinquefoil-channel",
  title:
    "The trefoil $+$ cinquefoil channel in Bring's $\\Sigma_4$",
  lean: {
    ref: "qou:QOU.BringChiralCinquefoil.bring_trefoil_cinquefoil_channel_statement",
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
    "prop:x5-z5-automorphism",
    "def:hyperelliptic-quintic",
    "meqou-foundations:prop:lagrange-resolvent-transform",
    "prop:genus-maximal-descent",
    "rem:color-tube-cubic",
  ],
  cites: [
    "washington1997",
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
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4, plus new Lean): item 2 keeps the orbit argument, now proved (`order_five_acts_trivially_on_three`); item 3 keeps the Gauss sum and its sign, now proved (`quintic_gauss_sum_eq_sqrt_five`, via $\\cos(2\\pi/5) = (\\sqrt5-1)/4$). The resolvent-weight match and the uniqueness of the quadratic subfield of $\\mathbb{Q}(\\zeta_5)$ (Galois theory, not in Lean) move to `rem:bring-trefoil-cinquefoil-channel-interpretation`. lean.ref names the bundle `bring_trefoil_cinquefoil_channel_statement`.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`brings-surface/bring-trefoil-cinquefoil-channel.lean` uses " +
        "`Real.pi`, `Complex.*`. These are real-analytic constructs with " +
        "no generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
