import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weak-mixing-angle-what-is-missing",
  title: "What the weak mixing angle still needs",
  interprets: "prop:weak-mixing-bidoublet",
  uses: [
    "prop:weak-mixing-bidoublet",
    "prop:joint-volume-form-charges",
    "prop:strand-charges-are-holomorphic-differentials",
    "prop:strand-order-coupling-ratio",
    "prop:label-trading-one-factor",
    "prop:exchange-from-trace-action",
    "prop:kz-flat-every-n",
    "prop:drinfeld-kohno-theorem",
    "prop:dirac-power-expansion",
    "prop:hecke-sign-channel-is-fermi",
    "prop:fermi-pair-wedge",
    "prop:jimbo-braiding-commutes-with-coproducts",
    "prop:weak-charge-lengths",
    "prop:stokes-area-on-bring",
    "prop:weak-triplet-quadratic-extension",
    "prop:qou-canonical-action",
    "conj:wz-carrier-fibre-surface-mass",
    "ident:two-stage-weinberg-chiral-threshold-rg",
  ],
  cites: ["watts1997", "farkas-kra1992", "witten1989"],
  tags: ["electroweak", "weinberg-angle", "hypercharge", "unification", "open-problem"],
});
