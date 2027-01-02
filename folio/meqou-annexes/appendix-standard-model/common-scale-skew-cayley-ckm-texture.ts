import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:common-scale-skew-cayley-ckm-texture",
  lean: {
    ref: "qou:QOU.StandardModel.ComplexSkewCayleyJarlskog.ComplexSkewCayleyJarlskogClass",
  },
  title:
    "Common-scale two-sector complex skew-Cayley realization of the three-generation CKM flavor basis",
  uses: [
    "meqou-geometry-and-mass:thm:two-sector-skew-cayley-quartet-max",
    "prop:even-strand-generation",
    "prose:sm-params-ckm",
    "conj:ckm-hodge-dual-coupling",
    "conj:ckm-three-plus-one-lines",
  ],
  cites: [
    "kobayashi-maskawa1973",
    "wolfenstein1983",
    "fritzsch-xing1995",
    "fritzsch-xing2000",
    "grimus-joshipura-lavoura-tanimoto2004",
    "branco-emmanuel-costa-simoes2010",
    "branco-lavoura-mota1989",
    "lu-liu-ding2020-modular-texture-zeros",
    "yao-liu-ding2021-a5-double-cover",
    "ding-king-liu2019-a5-modular",
    "ludl-grimus2015-quark-texture-zeros",
  ],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "cp-violation",
    "conditional",
    "flavor",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: QOU.StandardModel.CkmCyclicSelectionRuleTexture.cyclic_spurion_bridge_gives_common_texture." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Coordinator relay of sibling S5's finding on qou-juqp (2026-12-18): Branco, Lavoura and Mota (PRD 39 (1989) 3443) show that with fewer than five generations a nearest-neighbour weak basis always exists, so $z_{13} = 0$ alone is a basis choice. Added one caveat sentence and the citation; the statement is unchanged. The content of the $\\mathbb{Z}/5$ rule is fixing the basis, with the phase and positivity. Audit docs/audits/2026-12-18-sm-conditional-ckm.md §6g.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Owner card 2026-12-18 18:36Z, verbatim option \"Name both, keep attacking\": the texture and phase are stated as two named premises, `conj:ckm-hodge-dual-coupling` (class `HodgeDualSpurionBridge`, bean qou-jyhx) and `conj:ckm-three-plus-one-lines` (class `ThreePlusOneLinesPremise`, bean qou-juqp). Together they give the texture, phase and positivity fields of `ComplexSkewCayleyJarlskogClass` (`three_plus_one_and_hodge_dual_give_ckm_shape`); the J != 0 field and the magnitudes are not derived. This conjecture stays a conjecture. PR #15461.",
    },
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): In Lean (`QOU.StandardModel.ComplexSkewCayleyJarlskog.ComplexSkewCayleyJarlskogClass`), this `[Conditional]` bridge hypothesis is represented as a zero-instance typeclass over a strictly linearly ordered commutative ring $R$; `complex_skew_cayley_jarlskog_derived` derives exact cleared unitarity $V^\\dagger V = (D_u^2 D_d^2) I_3$, strictly positive real determinant $\\det V = (D_u^3 D_d^3, 0)$ ($\\bar\\theta_{\\mathrm{tree}} = 0$), subblock plaquette equality $J_{12}^{\\mathrm{cl}}(V) = J_{23}^{\\mathrm{cl}}(V)$, and non-vanishing CKM CP violation $J_{12}^{\\mathrm{cl}}(V) \\ne 0$ from `[ComplexSkewCayleyJarlskogClass R au ad w23 cd]`, while `complexSkewCayleyJarlskogClass_consistent_int` exhibits an explicit integer witness at $(a_u, a_d, w_{23}, c_d) = \\bigl(1, 2, (1, 0), 3\\bigr)$ with $J_{12}^{\\mathrm{cl}}(V) = 161280 \\ne 0$." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "`[Conditional]` bridge hypothesis carried by `ComplexSkewCayleyJarlskogClass` in `QOU/StandardModel/ComplexSkewCayleyJarlskog.lean` with `0` global instances, conditional implication `complex_skew_cayley_jarlskog_derived`, and concrete `ℤ` consistency witness `complexSkewCayleyJarlskogClass_consistent_int` (`(a_u, a_d, w_{23}, c_d) = (1, 2, (1, 0), 3)`, giving `jarlskogPlaquette1122 V = 161280 ≠ 0`).",
    },
  ],
});
