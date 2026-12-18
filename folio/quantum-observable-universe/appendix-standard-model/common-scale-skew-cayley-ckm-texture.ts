import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:common-scale-skew-cayley-ckm-texture",
  lean: {
    ref: "qou:QOU.StandardModel.ComplexSkewCayleyJarlskog.ComplexSkewCayleyJarlskogClass",
  },
  title:
    "Common-scale two-sector complex skew-Cayley realization of the three-generation CKM flavor basis",
  uses: [
    "thm:complex-skew-cayley-full-ckm-jarlskog",
    "prop:even-strand-generation",
    "prose:sm-params-ckm",
  ],
  cites: [
    "kobayashi-maskawa1973",
    "wolfenstein1983",
    "fritzsch-xing1995",
    "fritzsch-xing2000",
    "grimus-joshipura-lavoura-tanimoto2004",
    "branco-emmanuel-costa-simoes2010",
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
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): In Lean (`QOU.StandardModel.ComplexSkewCayleyJarlskog.ComplexSkewCayleyJarlskogClass`), this `[Conditional]` bridge hypothesis is represented as a zero-instance typeclass over a strictly linearly ordered commutative ring $R$; `complex_skew_cayley_jarlskog_derived` derives exact cleared unitarity $V^\\dagger V = (D_u^2 D_d^2) I_3$, strictly positive real determinant $\\det V = (D_u^3 D_d^3, 0)$ ($\\bar\\theta_{\\mathrm{tree}} = 0$), subblock plaquette equality $J_{12}^{\\mathrm{cl}}(V) = J_{23}^{\\mathrm{cl}}(V)$, and non-vanishing CKM CP violation $J_{12}^{\\mathrm{cl}}(V) \\ne 0$ from `[ComplexSkewCayleyJarlskogClass R au ad w23 cd]`, while `complexSkewCayleyJarlskogClass_consistent_int` exhibits an explicit integer witness at $(a_u, a_d, w_{23}, c_d) = \\bigl(1, 2, (1, 0), 3\\bigr)$ with $J_{12}^{\\mathrm{cl}}(V) = 161280 \\ne 0$." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "`[Conditional]` bridge hypothesis carried by `ComplexSkewCayleyJarlskogClass` in `QOU/StandardModel/ComplexSkewCayleyJarlskog.lean` with `0` global instances, conditional implication `complex_skew_cayley_jarlskog_derived`, and concrete `ℤ` consistency witness `complexSkewCayleyJarlskogClass_consistent_int` (`(a_u, a_d, w_{23}, c_d) = (1, 2, (1, 0), 3)`, giving `jarlskogPlaquette1122 V = 161280 ≠ 0`).",
    },
  ],
});
