import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-fibre-functor-polarisation",
  title: "Periods and positivity: the fibre functor versus the polarisation",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
    "quantum-observable-universe:thm:hasse-weil-bound",
    "rem:rh-mertens-convolution-form",
    "rem:rh-cech-patching",
  ],
  lean: {
    ref: "qou:QOU.Transcendental.Zeta.Weil.rh_iff_weilPositivity",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner question (thread \"Restate RH inside QOU in Lean\", 2026-12-04): RH and Selberg's 1/4 \"should be related via categorical duality and pairings\". Owner card \"Formalise the duality-and-positivity link between periods and RH?\" (2026-12-04 4:21 PM ET): All three. Lean: MathlibExt.PeriodPolynomialPairing, MathlibExt.JonesTLPositivity, QOU.Transcendental.Zeta.HaberlandPairing, QOU.Transcendental.Zeta.WeilPositivity, QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights. Lean-direct exit 0, sorry-free. Haberland's formula and the converse of Weil's criterion are cited classes, not proved; RH is open." },
    { kind: "status", date: "2026-12-23", body: "Haberland's formula is proved: QOU.Transcendental.Zeta.Haberland.haberland_formula, with constant 6(-2i)^(k-1) in every weight k >= 1. Consequence: eq_zero_of_periodPolynomial_eq_zero (Eichler-Shimura injectivity)." },
    { kind: "status", date: "2026-12-23", body: "The converse of Weil's criterion is proved: QOU.Transcendental.Zeta.Weil.rh_of_weilPositivity, so rh_iff_weilPositivity is unconditional. RH itself is open." },
  ],
  cites: [
    "weil1952", "bombieri2000", "connes1999-trace-formula", "connes-consani2020-weil-archimedean",
    "haberland1983", "kohnen-zagier1984", "pasol-popa2013",
    "jones1983", "wenzl1987-projections", "goodman-delaharpe-jones1989",
    "kleiman1968", "grothendieck1969-standard",
  ],
  tags: ["riemann-hypothesis", "weil-positivity", "period-polynomials", "temperley-lieb", "speculative"],
});
