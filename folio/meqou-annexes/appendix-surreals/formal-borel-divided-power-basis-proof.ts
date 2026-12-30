import { proof } from "../../schema/builders";

export default proof({
  label: "prf:formal-borel-divided-power-basis",
  of: "thm:formal-borel-divided-power-basis",
  title:
    "Proof of the formal Borel divided-power change-of-basis theorem",
  uses: [
    "thm:formal-borel-divided-power-basis",
    "thm:divided-power-exp-log",
    "thm:divided-power-generating-functions",
  ],
  lean: {
    ref: "qou:MathlibExt.FormalBorelDividedPower.toHurwitz_borelDiv_eq_formalBorel",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `MathlibExt/FormalBorelDividedPower.lean` and `formal-borel-divided-power-basis.lean`: Item 1 (`formalBorel`, `formalBorel_monomial`, `formalBorel_borelConv`), Item 2 (`formalBorel_geomSeries_eq_expDPScaled`, `toHurwitz_geomSeries_eq_formalBorel_factorial`, `dpDeriv_formalBorel`, `gamma1_mul_formalBorel`), Item 3 (`toHurwitz_borelDiv_eq_formalBorel`), Item 4 (`coeff_toHurwitz2_eq_mul_toHurwitz`, `toHurwitz2_altGeom_eq_ohtsuki_jet`, `toQHurwitz_geomSeries_one`, `toQHurwitz_at_one_eq_toHurwitz`, `clearedGevrey1_iff_toHurwitz_geom`).",
    },
  ],
});
