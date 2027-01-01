import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:ckm-three-plus-one-lines",
  tracking: ["qou-juqp"],
  title: "Three-plus-one lines: three face-rotation eigenlines of Bring's holomorphic differentials are the quark generations, the fourth is the coupling line",
  lean: {
    ref: "qou:QOU.StandardModel.CkmCyclicSelectionRuleTexture.ThreePlusOneLinesPremise",
  },
  uses: [
    "thm:complex-skew-cayley-full-ckm-jarlskog",
    "prop:strand-charges-are-holomorphic-differentials",
    "meqou-geometry-and-mass:prop:bring-harmonic-types",
  ],
  cites: [
    "grimus-joshipura-lavoura-tanimoto2004",
    "branco-emmanuel-costa-simoes2010",
    "fritzsch-xing2000",
  ],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "flavor",
    "conditional",
    "brings-surface",
    "generations",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Named premise, owner card 2026-12-18 18:36Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMXcU61QyDe8vsAcKaoXoAKu), verbatim option \"Name both, keep attacking\" on \"State the CKM phase as two named premises: Hodge dual coupling, three-plus-one lines?\"; docs/coordination/owner-rulings.md. Lean: zero-instance class `ThreePlusOneLinesPremise` in `QOU/StandardModel/CkmCyclicSelectionRuleTexture.lean`; `zmod5_three_plus_one_core`, `three_plus_one_coupling_iff_connects`, `three_plus_one_gives_common_texture`, `threePlusOneLinesPremise_consistent`, `three_plus_one_and_hodge_dual_give_ckm_shape`; no-go `zmod5_no_negation_stable_triple`; uniqueness `zmod5_dropped_charge_is_step`, `zmod5_unit_scaling_adj`. Axioms: propext, Classical.choice, Quot.sound. Restatement: the coupling line is a marked point among the four C5-fixed face centres (tangent character); `zmod5_units_simply_transitive`, `zmod5_doubling_orbit_full`, `zmod5_negation_does_not_mark`: the mark breaks all of N_{S5}(C5)/C5, an orientation bit alone is not enough. Open: a Bring reason that marks one face centre. Bean qou-juqp; PR #15461.",
    },
  ],
});
