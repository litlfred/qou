import { definition } from "../../schema/builders";

export default definition({
  label: "def:bar-involution",
  defines: ["bar-involution"],
  lean: {
    ref: "qou:QOU.BraidKnot.BarInvolutionDef.BarInvolution",
    validation: "not_checked",
  },
  title:
    "Bar-involution: the Kazhdan–Lusztig ring involution $q \\leftrightarrow q^{-1}$, $\\sigma \\leftrightarrow \\sigma^{-1}$ of the Hecke algebra, and its $P_{\\mathrm{avg}}$ / $P_{\\mathrm{skew}}$ projections onto the bar-symmetric and bar-anti-symmetric parts.",
  uses: ["prop:q-integers-over-vacuum-ring"],
  cites: [
    "wenzl1988",
    "hoefsmit1974",
    "jones1985",
    "kazhdan-lusztig1979",
  ],
  tags: [
    "lean-infrastructure",
    "bar-invariance",
    "categorical-action",
    "notation",
    "classification",
  ],
});
