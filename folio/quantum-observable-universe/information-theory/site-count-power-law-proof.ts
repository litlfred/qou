import { proof } from "../../schema/builders";

export default proof({
  label: "prf:site-count-power-law",
  of: "prop:site-count-power-law",
  title: "Proof that a constant correction needs a power law in the site count",
  uses: ["prop:site-count-power-law"],
  cites: [],
  lean: { ref: "qou:QOU.Information.SiteCountPowerLaw.eq_natCast_of_coeff_ne_zero" },
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Lean: QOU/Information/SiteCountPowerLaw.lean. Item 1 coeff_X_mul_derivative; item 2 eq_natCast_of_coeff_ne_zero; item 3 power_law, correction_natCast; free gas free_gas. Ring-first; axioms propext, Classical.choice, Quot.sound." },
  ],
});
