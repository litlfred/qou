import { proposition } from "../../schema/builders";

/**
 * A constant correction to P V = N T needs a power law in the site count
 * (bean qou-raqp).
 */
export default proposition({
  label: "prop:site-count-power-law",
  title: "A constant correction to the ideal gas law needs a power law in the site count",
  proofs: ["prf:site-count-power-law"],
  lean: { ref: "qou:QOU.Information.SiteCountPowerLaw.power_law_every_item" },
  uses: ["meqou-geometry-and-mass:def:quantum-pressure"],
  tags: ["ideal-gas", "statistical-mechanics", "equation-of-state", "obstruction"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Information.SiteCountPowerLaw.power_law_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21255." },
    { kind: "status", date: "2026-12-28", body: "Owner card 2026-12-28 04:12:40Z (cmsg_01H9cBvdoT3vcjHkS7QAyTqgXUFF9wPqZZYEYVyXR5WGgK), option \"Open it, merge when checks pass\" on \"Mark the corrected gas law as a conjecture, with a proved obstruction?\". Bean qou-raqp, which stays open on the conjectured correction. Lean: QOU/Information/SiteCountPowerLaw.lean (coeff_X_mul_derivative, eq_natCast_of_coeff_ne_zero, power_law, correction_natCast, free_gas), over a commutative ring, polynomials only; axioms propext, Classical.choice, Quot.sound." },
  ],
});
