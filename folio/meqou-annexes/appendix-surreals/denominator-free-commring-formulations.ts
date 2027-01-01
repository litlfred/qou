import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:denominator-free-commring-formulations",
  title:
    "Denominator-free commutative-ring formulations: divided-power Hurwitz " +
    "cumulants, odd-Euler Picard–Fuchs operators, bar-symmetric Habiro " +
    "series, and the universal localization subring",
  tags: [
    "surreals",
    "commutative-ring",
    "divided-powers",
    "hurwitz-series",
    "habiro-ring",
    "picard-fuchs",
    "figure-eight-knot",
  ],
  lean: {
    ref: "qou:QOU.Core.DenominatorFreeCommRingFormulations.denominator_free_commring_formulations",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:thm:abel-catalan-ballot-period-bridge",
    "meqou-geometry-and-mass:thm:torsion-rescaling-24k-denominators",
  ],
  cites: [
    "habiro2008",
    "garoufalidis-zagier2023",
    "berthelot1974",
    "grothendieck1968-crystals",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Exposition block unifying MathlibExt.DividedPowerHurwitzRing and QOU.Core.DenominatorFreeCommRingFormulations (PR #10083): HurwitzSeries CommRing & toHurwitz_fourOneEvenScaled_eq_int ([1, 147, 155919, 627382323] in HurwitzSeries Z), centralBinom_picardFuchs_eq_zero, oddEulerPeriodTower_order3_picardFuchs, not_exists_oddEulerPeriodTower_int, habiroFourOneFormalSeries_coeffs_zero_to_six (1 - u + 4u^2 - 35u^3 + 543u^4 - 13162u^5 + 459507u^6 in R[[u]]), and QouUniversalInput.universal_observables_identities.",
    },
  ],
});
