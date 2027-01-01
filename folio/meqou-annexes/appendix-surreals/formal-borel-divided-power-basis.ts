import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:formal-borel-divided-power-basis",
  title:
    "The formal Borel transform as a divided-power change of basis over a commutative ring",
  tags: [
    "surreals",
    "commutative-ring",
    "divided-powers",
    "borel-transform",
    "constructivist",
    "resurgence",
  ],
  lean: {
    ref: "qou:QOU.AppendixSurreals.formal_borel_divided_power_basis",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:dp-formal-borel-transform", 
    "thm:divided-power-exp-log",
    "thm:divided-power-generating-functions",
  ],
  cites: [
    "berthelot1974",
    "keigher1997",
    "ecalle1981",
    "sauzin2014",
  ],
  proofs: ["prf:formal-borel-divided-power-basis"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Bean qou-yn6b (DP-6, milestone qou-ifwe). Lean, sorry-free, standard axioms (`0` `ℝ`/`ℂ` imports): `MathlibExt/FormalBorelDividedPower.lean` (`formalBorel`, `formalBorel_monomial`, `formalBorel_borelConv`, `formalLaplace_mul`, `formalBorel_geomSeries_eq_expDPScaled`, `toHurwitz_geomSeries_eq_formalBorel_factorial`, `dpDeriv_formalBorel`, `gamma1_mul_formalBorel`, `toHurwitz_borelDiv_eq_formalBorel`, `toHurwitz2_altGeom_eq_ohtsuki_jet`, `toQHurwitz_geomSeries_one`, `toQHurwitz_at_one_eq_toHurwitz`, `clearedGevrey1_iff_toHurwitz_geom`) and sibling `formal-borel-divided-power-basis.lean` (`QOU.AppendixSurreals.formal_borel_divided_power_basis`).",
    },
  ],
});
