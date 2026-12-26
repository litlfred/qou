import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coleman-glashow-second-order-discriminators",
  title: "Two-body models leave Coleman–Glashow at zero; a three-body term or a strange-rung ladder moves it",
  lean: {
    ref: "qou:QOU.EightfoldWay.GammaGammaQuarkHookAndColemanGlashow.coleman_glashow_qCheb_second_order_zero_parameter_law",
  },
  uses: ["rem:u-spin-coleman-glashow", "prop:crossing-energy-second-order-discriminators"],
  cites: ["colemanglashow1961", "gellmann1962"],
  tags: ["eightfold-way", "baryon", "coleman-glashow", "mass-formula", "second-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers GammaGammaQuarkHookAndColemanGlashow (Coleman–Glashow part). Inputs flagged: the 27-plet shift c₂₇, the one- plus two-body constituent model, the three-body term κ₃w₁w₂w₃ and the strange-rung isospin-breaking model f(s) = α + κ_I[s+1]_q with Δ_Σ = 2f(1) are all defined models; the sign of κ₃ and the weight order are hypotheses; the module's remark that the sign matches experiment is not used. Sorry-free; CommRing, with LinearOrder and IsStrictOrderedRing for the signs." },
  ],
});
