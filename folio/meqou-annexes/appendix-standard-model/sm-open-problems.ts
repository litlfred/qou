import { prose } from "../../schema/builders";

export default prose({
  label: "prose:sm-open-problems",
  title: "Open problems",
  uses: ["meqou-foundations:conj:groupoid-hecke-realization"],
  cites: ["todorov2018", "muger2000-galois", "dgno2010", "deligne2002-categories-tensorielles", "lohitsiri-tong2020-hypercharge-flt", "bharathram-birman-brendle2026-burau4", "dobrescu-poppitz-2001"],
  tags: ["appendix", "standard-model", "open-problem", "epistemic-status"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Z_6 battery condition was written tau/3 + w/2 + Y/2 in Z (doubled Y); now tau/3 + w/2 + Y in Z with Q = T_3 + Y. Same condition." },
    { kind: "note", date: "2026-12-14", body: "Hypercharge row restated (owner card 2026-12-14 15:11Z, \"Open PR and restate the rows\"). Sources: `QOU/StandardModel/QuarkHyperchargeFromDeterminant.lean` (determinant route), `QOU/StandardModel/HyperchargeClassInstances.lean` (`witness_eq`, `not_factor_Q`, `not_of_up_quark`, `hyperchargeInputs_rat`, `hyperchargeInputs_unique`), `QOU/StandardModel/NeutralLineNotHecke.lean` (`degree_eq_zero_of_quadratic`, `neutral_line_iff_signed_idempotent`); audits `docs/audits/2026-12-14-hypercharge-class-instances.md`, `docs/audits/2026-12-14-neutral-line-in-h3q-terms.md`. The least-faithful ℤ/6 glue form of the neutral line is `HyperchargeScaleNotAnomalyFixed.neutral_iff_least`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Anomaly constraint date stamp 2026-11-27; mod-16 anomaly equivalence k \u2261 N (mod 16) proved in Lean." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: The odd-winding route of earlier versions is retired." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The vacuity of the twist battery is proved in `QOU/StandardModel/TwistBatteryVacuity.lean`." },
  ],
});
